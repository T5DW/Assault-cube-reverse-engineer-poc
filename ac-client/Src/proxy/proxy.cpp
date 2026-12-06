#define WIN32_LEAN_AND_MEAN
#include "../client.hpp"
#include "exports.inc"
#include <windows.h>

/* These addresses are published by INIT_ONCE before any trampoline jumps. */
extern "C" { FARPROC targets[EXPORT_COUNT]; }
static INIT_ONCE once = INIT_ONCE_STATIC_INIT;
static HMODULE real_opengl;

static void fatal(const char *name)
{
    OutputDebugStringA("[AC OpenGL proxy] Unable to forward export: ");
    OutputDebugStringA(name);
    OutputDebugStringA("\n");
    /* Fail explicitly instead of jumping through a null pointer. */
    ExitProcess(ERROR_PROC_NOT_FOUND);
}

static BOOL CALLBACK initialize(PINIT_ONCE unused_once, PVOID parameter, PVOID *context)
{
    WCHAR path[MAX_PATH];
    const WCHAR suffix[] = L"\\opengl32.dll";
    UINT length;
    unsigned i;
    (void)unused_once;
    (void)parameter;
    (void)context;
    length = GetSystemDirectoryW(path, MAX_PATH);
    if (!length || length + sizeof(suffix) / sizeof(suffix[0]) > MAX_PATH)
        return FALSE;
    for (i = 0; i < sizeof(suffix) / sizeof(suffix[0]); ++i)
        path[length + i] = suffix[i];
    /* Absolute system path; never recursively load the adjacent proxy. */
    real_opengl = LoadLibraryExW(path, NULL, LOAD_LIBRARY_SEARCH_SYSTEM32);
    if (!real_opengl)
        return FALSE;
    for (i = 0; i < EXPORT_COUNT; ++i)
        targets[i] = GetProcAddress(real_opengl, export_names[i]);
    OutputDebugStringA("[AC OpenGL proxy] Initialized x86 system OpenGL forwarding.\n");
    return TRUE;
}

/* Called by assembly with the original function arguments still untouched. */
extern "C" void __cdecl resolve_export(unsigned index)
{
    DWORD saved_error = GetLastError();
    if (!InitOnceExecuteOnce(&once, initialize, NULL, NULL))
        fatal("system opengl32.dll");
    if (index >= EXPORT_COUNT || !targets[index])
        fatal(index < EXPORT_COUNT ? export_names[index] : "invalid index");
    if (index == 16)
        client_tick(); /* glClear: frame-thread hotkey check */
    SetLastError(saved_error);
}

/* Schedule a worker; never wait or load libraries under the loader lock. */
extern "C" BOOL WINAPI DllMain(HINSTANCE module, DWORD reason, LPVOID reserved)
{
    (void)reserved;
    if (reason == DLL_PROCESS_ATTACH)
        client_start(module);
    return TRUE;
}
