#define WIN32_LEAN_AND_MEAN
#include "client.hpp"
#include "../Src/Game/game.hpp"
#include "config/settings.hpp"
#include "hooks/patches.hpp"
#include "utils/utilhook.hpp"
#include <cstdarg>
#include <cstdint>
#include <cstdio>
#include <cstring>
static HINSTANCE self_module;
static LONG ready, tick_lock, config_version = 1, apply_request, print_request;
static SRWLOCK config_lock = SRWLOCK_INIT;
static Settings config;
static CRITICAL_SECTION output_lock;
static WCHAR config_path[MAX_PATH], log_path[MAX_PATH];
static HANDLE console_out, console_in;
static int supported;
static FILETIME config_stamp;
static DWORD config_size;
static char input_line[256];
static unsigned input_used;
static int input_discard;
static const auto &off = game::offsets;
static bool read_ptr(std::uintptr_t address, std::uintptr_t *value)
{
    return utils::read_pointer(address, *value);
}
void client_log(const char *format, ...)
{
    char body[768], line[820];
    va_list args;
    DWORD written;
    HANDLE file;
    va_start(args, format);
    vsnprintf(body, sizeof(body), format, args);
    va_end(args);
    snprintf(line, sizeof(line), "[AC-CLIENT] %s\r\n", body);
    EnterCriticalSection(&output_lock);
    if (console_out && console_out != INVALID_HANDLE_VALUE)
        WriteFile(console_out, line, (DWORD)strlen(line), &written, NULL);
    OutputDebugStringA(line);
    file = log_path[0] ? CreateFileW(log_path, FILE_APPEND_DATA, FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_ALWAYS,
                                     FILE_ATTRIBUTE_NORMAL, NULL)
                       : INVALID_HANDLE_VALUE;
    if (file != INVALID_HANDLE_VALUE)
    {
        WriteFile(file, line, (DWORD)strlen(line), &written, NULL);
        CloseHandle(file);
    }
    LeaveCriticalSection(&output_lock);
}
static void get_config(Settings *s, LONG *version)
{
    AcquireSRWLockShared(&config_lock);
    *s = config;
    if (version)
        *version = config_version;
    ReleaseSRWLockShared(&config_lock);
}
static void publish_config(const Settings *s)
{
    AcquireSRWLockExclusive(&config_lock);
    config = *s;
    ++config_version;
    ReleaseSRWLockExclusive(&config_lock);
}
static int stamp(FILETIME *time, DWORD *size)
{
    WIN32_FILE_ATTRIBUTE_DATA a;
    if (!GetFileAttributesExW(config_path, GetFileExInfoStandard, &a))
        return 0;
    *time = a.ftLastWriteTime;
    *size = a.nFileSizeLow;
    return 1;
}
static int save_config(const Settings *s)
{
    char text[4096];
    WCHAR temporary[MAX_PATH];
    HANDLE file;
    DWORD written;
    size_t length;
    if (!settings_format(s, text, sizeof(text)))
        return 0;
    if (lstrlenW(config_path) + 5 >= MAX_PATH)
        return 0;
    lstrcpyW(temporary, config_path);
    lstrcatW(temporary, L".tmp");
    file = CreateFileW(temporary, GENERIC_WRITE, 0, NULL, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, NULL);
    if (file == INVALID_HANDLE_VALUE)
        return 0;
    length = strlen(text);
    if (!WriteFile(file, text, (DWORD)length, &written, NULL) || written != length)
    {
        CloseHandle(file);
        DeleteFileW(temporary);
        return 0;
    }
    FlushFileBuffers(file);
    CloseHandle(file);
    if (!MoveFileExW(temporary, config_path, MOVEFILE_REPLACE_EXISTING | MOVEFILE_WRITE_THROUGH))
    {
        DeleteFileW(temporary);
        return 0;
    }
    stamp(&config_stamp, &config_size);
    return 1;
}
static int reload_config(int announce)
{
    char text[8193], error[256];
    DWORD n;
    HANDLE file;
    Settings next;
    FILETIME before, after;
    DWORD size_before, size_after;
    if (!stamp(&before, &size_before))
        return 0;
    file = CreateFileW(config_path, GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE, NULL,
                       OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, NULL);
    if (file == INVALID_HANDLE_VALUE)
        return 0;
    if (!ReadFile(file, text, 8192, &n, NULL) || n >= 8192)
    {
        CloseHandle(file);
        client_log("Config rejected: unreadable or larger than 8 KiB.");
        return 0;
    }
    CloseHandle(file);
    text[n] = 0;
    if (!stamp(&after, &size_after) || CompareFileTime(&before, &after) || size_before != size_after)
        return 0;
    config_stamp = after;
    config_size = size_after;
    if (!n || !settings_read(&next, text, error, sizeof(error)))
    {
        client_log("Config rejected; retained previous settings: %s", n ? error : "empty file");
        return 0;
    }
    publish_config(&next);
    if (announce)
        client_log("Config reloaded automatically.");
    return 1;
}
static void help(void)
{
    client_log("Commands: help | status | addresses | apply | reload | reset | stop");
    client_log("ammo 100 | reserve 200 | health 250 | armour 100 | damage 80 | recoil 0");
    client_log("spread 0 | attack_delay 100 | reload_time 500 | automatic true/false/default");
    client_log("no_recoil true/false | freeze_ammo true/false | freeze_health true/false");
    client_log("can_switch true/false/default | busy true/false/default | enabled true/false");
    client_log("Numeric default/-1 disables an override. F6 or apply reapplies player counts.");
}
static void command(char *line)
{
    char key[64], value[128], extra[8], error[256];
    int parts;
    Settings next;
    parts = sscanf(line, "%63s %127s %7s", key, value, extra);
    if (parts < 1)
        return;
    if (parts == 1)
    {
        if (!strcmp(key, "help"))
        {
            help();
            return;
        }
        if (!strcmp(key, "status"))
        {
            InterlockedExchange(&print_request, 1);
            return;
        }
        if (!strcmp(key, "addresses"))
        {
            InterlockedExchange(&print_request, 2);
            return;
        }
        if (!strcmp(key, "apply"))
        {
            InterlockedExchange(&apply_request, 1);
            client_log("Apply queued for the next rendered frame.");
            return;
        }
        if (!strcmp(key, "reload"))
        {
            if (!reload_config(1))
                client_log("Reload failed; previous settings retained.");
            return;
        }
        if (!strcmp(key, "reset"))
        {
            settings_defaults(&next);
            next.ammo = -1;
            goto commit;
        }
        if (!strcmp(key, "stop"))
        {
            get_config(&next, NULL);
            next.enabled = 0;
            goto commit;
        }
    }
    if (parts != 2)
    {
        client_log("Use help, or <setting> <value>.");
        return;
    }
    get_config(&next, NULL);
    if (!settings_assign(&next, key, value, error, sizeof(error)))
    {
        client_log("%s", error);
        return;
    }
commit:
    publish_config(&next);
    if (save_config(&next))
        client_log("Saved %s%s%s; apply queued.", key, parts == 2 ? " = " : "", parts == 2 ? value : "");
    else
        client_log("Applied in memory, but could not save ac-config.ini (check folder permissions).");
}
static BOOL WINAPI console_control(DWORD event)
{
    return event == CTRL_C_EVENT || event == CTRL_BREAK_EVENT;
}
static void open_console(void)
{
    DWORD mode;
    if (!GetConsoleWindow())
        AllocConsole();
    SetConsoleTitleW(L"AC-CLIENT | AssaultCube x86");
    console_out =
        CreateFileW(L"CONOUT$", GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_EXISTING, 0, NULL);
    console_in = CreateFileW(L"CONIN$", GENERIC_READ | GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, NULL,
                             OPEN_EXISTING, 0, NULL);
    if (GetConsoleMode(console_in, &mode))
        SetConsoleMode(console_in, (mode | ENABLE_PROCESSED_INPUT) &
                                       ~(ENABLE_LINE_INPUT | ENABLE_ECHO_INPUT | ENABLE_QUICK_EDIT_MODE));
    SetConsoleCtrlHandler(console_control, TRUE);
    if (GetConsoleWindow())
    {
        HMENU menu = GetSystemMenu(GetConsoleWindow(), FALSE);
        if (menu)
            DeleteMenu(menu, SC_CLOSE, MF_BYCOMMAND);
    }
}
static void poll_console(void)
{
    INPUT_RECORD events[32];
    DWORD available = 0, count = 0, i, written;
    if (!PeekConsoleInputW(console_in, events, 32, &available) || !available)
        return;
    if (!ReadConsoleInputW(console_in, events, available, &count))
        return;
    for (i = 0; i < count; ++i)
    {
        KEY_EVENT_RECORD *key = &events[i].Event.KeyEvent;
        char c;
        if (events[i].EventType != KEY_EVENT || !key->bKeyDown)
            continue;
        c = key->uChar.AsciiChar;
        if (c == '\r')
        {
            WriteFile(console_out, "\r\n", 2, &written, NULL);
            input_line[input_used] = 0;
            if (input_discard)
                client_log("Command too long; discarded.");
            else
                command(input_line);
            input_used = 0;
            input_discard = 0;
        }
        else if (c == '\b')
        {
            if (input_used)
            {
                --input_used;
                WriteFile(console_out, "\b \b", 3, &written, NULL);
            }
        }
        else if (c >= 32 && c < 127)
        {
            if (input_used + 1 < sizeof(input_line))
                input_line[input_used++] = c;
            else
                input_discard = 1;
            WriteFile(console_out, &c, 1, &written, NULL);
        }
    }
}
static void static_addresses()
{
    game::log_addresses();
}
static DWORD WINAPI console_thread(void *unused)
{
    HMODULE pin = NULL;
    DWORD len, i, last_check = 0;
    WCHAR directory[MAX_PATH];
    Settings initial;
    (void)unused;
    GetModuleHandleExW(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS, (LPCWSTR)(uintptr_t)&console_thread, &pin);
    InitializeCriticalSection(&output_lock);
    open_console();
    len = GetModuleFileNameW(self_module, directory, MAX_PATH);
    if (len && len < MAX_PATH)
    {
        for (i = len; i && directory[i - 1] != L'\\' && directory[i - 1] != L'/'; --i)
        {
        }
        directory[i] = 0;
        if (i + 40 < MAX_PATH)
        {
            lstrcatW(directory, L".ac-mod");
            CreateDirectoryW(directory, NULL);
            lstrcpyW(config_path, directory);
            lstrcatW(config_path, L"\\ac-config.ini");
            lstrcpyW(log_path, directory);
            lstrcatW(log_path, L"\\AC-CLIENT.log");
        }
    }
    supported = config_path[0] && game::initialize();
    settings_defaults(&initial);
    publish_config(&initial);
    if (config_path[0])
    {
        if (GetFileAttributesW(config_path) == INVALID_FILE_ATTRIBUTES)
        {
            if (!save_config(&initial))
                client_log("Could not create config; defaults active.");
        }
        else
            reload_config(0);
    }
    client_log("Console started. Type help. Config: .ac-mod/ac-config.ini beside the DLL.");
    static_addresses();
    help();
    InterlockedExchange(&ready, 1);
    for (;;)
    {
        DWORD now = GetTickCount();
        poll_console();
        if (now - last_check >= 250)
        {
            FILETIME time;
            DWORD size;
            last_check = now;
            if (config_path[0] && stamp(&time, &size) && (CompareFileTime(&time, &config_stamp) || size != config_size))
                reload_config(1);
        }
        Sleep(20);
    }
    return 0;
}
void client_start(HINSTANCE module)
{
    HANDLE thread;
    self_module = module;
    thread = CreateThread(NULL, 0, console_thread, NULL, 0, NULL);
    if (thread)
        CloseHandle(thread);
}
static void print_state(uintptr_t player, uintptr_t weapon, int type, int addresses)
{
    Settings s;
    unsigned i;
    int number;
    uintptr_t address, info;
    get_config(&s, NULL);
    if (addresses)
        static_addresses();
    for (i = 0; i < setting_count; ++i)
        client_log("%s = %d", setting_defs[i].command, *(int *)((char *)&s + setting_defs[i].offset));
    if (!player || !weapon)
    {
        client_log("No live local player/weapon. Start a local match; queued settings apply when available.");
        return;
    }
    client_log("Address 0x%08lX local player; weapon %d at 0x%08lX", (unsigned long)player, type,
               (unsigned long)weapon);
    if (utils::read_memory(player + off.health, &number, 4))
        client_log("Address 0x%08lX health = %d", (unsigned long)(player + off.health), number);
    if (utils::read_memory(player + off.armour, &number, 4))
        client_log("Address 0x%08lX armour = %d", (unsigned long)(player + off.armour), number);
    if (read_ptr(weapon + off.magazine, &address) && utils::read_memory(address, &number, 4))
        client_log("Address 0x%08lX magazine = %d", (unsigned long)address, number);
    if (read_ptr(weapon + off.reserve, &address) && utils::read_memory(address, &number, 4))
        client_log("Address 0x%08lX reserve = %d", (unsigned long)address, number);
    if (read_ptr(weapon + off.definition, &info))
    {
        client_log("Address 0x%08lX damage (int16)", (unsigned long)(info + off.damage));
        client_log("Address 0x%08lX spread (int16)", (unsigned long)(info + off.spread));
        client_log("Address 0x%08lX recoil (int16)", (unsigned long)(info + off.recoil));
        client_log("Address 0x%08lX automatic-fire flag (bool)", (unsigned long)(info + off.automatic));
    }
}
void client_tick(void)
{
    static DWORD last_tick;
    static LONG seen_version;
    static uintptr_t last_player, last_weapon;
    static int last_key;
    Settings s;
    LONG version, request;
    uintptr_t player = 0, weapon = 0, ammo = 0, reserve = 0, confirm_player = 0, confirm_weapon = 0;
    int type = 0, live, down, apply;
    DWORD foreground = 0, now = GetTickCount();
    if (!InterlockedCompareExchange(&ready, 0, 0) || now - last_tick < 30 ||
        InterlockedCompareExchange(&tick_lock, 1, 0))
        return;
    last_tick = now;
    get_config(&s, &version);
    GetWindowThreadProcessId(GetForegroundWindow(), &foreground);
    down = foreground == GetCurrentProcessId() && (GetAsyncKeyState(VK_F6) & 0x8000) != 0;
    apply = InterlockedExchange(&apply_request, 0);
    apply = apply || (down && !last_key);
    last_key = down;
    if (!supported)
    {
        request = InterlockedExchange(&print_request, 0);
        if (request)
            print_state(0, 0, 0, 1);
        goto done;
    }
    patches::configure(&s, version != seen_version);
    live = game::current_player(&player, &weapon, &type);
    request = InterlockedExchange(&print_request, 0);
    if (request)
        print_state(live ? player : 0, live ? weapon : 0, type, request == 2);
    if (!live)
    {
        last_player = last_weapon = 0;
        if (apply)
            client_log("Apply waiting for a live local player.");
        goto done;
    }
    apply = apply || version != seen_version || player != last_player || weapon != last_weapon;
    if (s.enabled)
    {
        patches::update_hook(weapon, type, &s);
        /* Resolve and recheck the current object chain immediately before writes. */
        if (!read_ptr(game::addresses.player_pointer, &confirm_player) || confirm_player != player ||
            !read_ptr(player + off.current_weapon, &confirm_weapon) || confirm_weapon != weapon)
            goto done;
        if ((apply || s.freeze_ammo) && read_ptr(weapon + off.magazine, &ammo))
            patches::write_count("ammo", ammo, s.ammo, apply);
        if (apply && read_ptr(weapon + off.reserve, &reserve))
            patches::write_count("reserve", reserve, s.reserve, 1);
        if (apply || s.freeze_health)
            patches::write_count("health", player + off.health, s.health, apply);
        if (apply)
            patches::write_count("armour", player + off.armour, s.armour, 1);
    }
    last_player = player;
    last_weapon = weapon;
done:
    seen_version = version;
    InterlockedExchange(&tick_lock, 0);
}
