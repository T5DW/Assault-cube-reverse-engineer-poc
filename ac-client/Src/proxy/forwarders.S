.text
.extern _targets
.extern _resolve_export

.p2align 4
.globl _proxy_GlmfBeginGlsBlock
_proxy_GlmfBeginGlsBlock:
    pushfl
    pushal
    pushl $0
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+0

.p2align 4
.globl _proxy_GlmfCloseMetaFile
_proxy_GlmfCloseMetaFile:
    pushfl
    pushal
    pushl $1
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+4

.p2align 4
.globl _proxy_GlmfEndGlsBlock
_proxy_GlmfEndGlsBlock:
    pushfl
    pushal
    pushl $2
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+8

.p2align 4
.globl _proxy_GlmfEndPlayback
_proxy_GlmfEndPlayback:
    pushfl
    pushal
    pushl $3
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+12

.p2align 4
.globl _proxy_GlmfInitPlayback
_proxy_GlmfInitPlayback:
    pushfl
    pushal
    pushl $4
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+16

.p2align 4
.globl _proxy_GlmfPlayGlsRecord
_proxy_GlmfPlayGlsRecord:
    pushfl
    pushal
    pushl $5
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+20

.p2align 4
.globl _proxy_glAccum
_proxy_glAccum:
    pushfl
    pushal
    pushl $6
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+24

.p2align 4
.globl _proxy_glAlphaFunc
_proxy_glAlphaFunc:
    pushfl
    pushal
    pushl $7
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+28

.p2align 4
.globl _proxy_glAreTexturesResident
_proxy_glAreTexturesResident:
    pushfl
    pushal
    pushl $8
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+32

.p2align 4
.globl _proxy_glArrayElement
_proxy_glArrayElement:
    pushfl
    pushal
    pushl $9
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+36

.p2align 4
.globl _proxy_glBegin
_proxy_glBegin:
    pushfl
    pushal
    pushl $10
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+40

.p2align 4
.globl _proxy_glBindTexture
_proxy_glBindTexture:
    pushfl
    pushal
    pushl $11
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+44

.p2align 4
.globl _proxy_glBitmap
_proxy_glBitmap:
    pushfl
    pushal
    pushl $12
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+48

.p2align 4
.globl _proxy_glBlendFunc
_proxy_glBlendFunc:
    pushfl
    pushal
    pushl $13
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+52

.p2align 4
.globl _proxy_glCallList
_proxy_glCallList:
    pushfl
    pushal
    pushl $14
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+56

.p2align 4
.globl _proxy_glCallLists
_proxy_glCallLists:
    pushfl
    pushal
    pushl $15
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+60

.p2align 4
.globl _proxy_glClear
_proxy_glClear:
    pushfl
    pushal
    pushl $16
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+64

.p2align 4
.globl _proxy_glClearAccum
_proxy_glClearAccum:
    pushfl
    pushal
    pushl $17
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+68

.p2align 4
.globl _proxy_glClearColor
_proxy_glClearColor:
    pushfl
    pushal
    pushl $18
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+72

.p2align 4
.globl _proxy_glClearDepth
_proxy_glClearDepth:
    pushfl
    pushal
    pushl $19
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+76

.p2align 4
.globl _proxy_glClearIndex
_proxy_glClearIndex:
    pushfl
    pushal
    pushl $20
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+80

.p2align 4
.globl _proxy_glClearStencil
_proxy_glClearStencil:
    pushfl
    pushal
    pushl $21
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+84

.p2align 4
.globl _proxy_glClipPlane
_proxy_glClipPlane:
    pushfl
    pushal
    pushl $22
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+88

.p2align 4
.globl _proxy_glColor3b
_proxy_glColor3b:
    pushfl
    pushal
    pushl $23
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+92

.p2align 4
.globl _proxy_glColor3bv
_proxy_glColor3bv:
    pushfl
    pushal
    pushl $24
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+96

.p2align 4
.globl _proxy_glColor3d
_proxy_glColor3d:
    pushfl
    pushal
    pushl $25
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+100

.p2align 4
.globl _proxy_glColor3dv
_proxy_glColor3dv:
    pushfl
    pushal
    pushl $26
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+104

.p2align 4
.globl _proxy_glColor3f
_proxy_glColor3f:
    pushfl
    pushal
    pushl $27
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+108

.p2align 4
.globl _proxy_glColor3fv
_proxy_glColor3fv:
    pushfl
    pushal
    pushl $28
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+112

.p2align 4
.globl _proxy_glColor3i
_proxy_glColor3i:
    pushfl
    pushal
    pushl $29
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+116

.p2align 4
.globl _proxy_glColor3iv
_proxy_glColor3iv:
    pushfl
    pushal
    pushl $30
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+120

.p2align 4
.globl _proxy_glColor3s
_proxy_glColor3s:
    pushfl
    pushal
    pushl $31
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+124

.p2align 4
.globl _proxy_glColor3sv
_proxy_glColor3sv:
    pushfl
    pushal
    pushl $32
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+128

.p2align 4
.globl _proxy_glColor3ub
_proxy_glColor3ub:
    pushfl
    pushal
    pushl $33
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+132

.p2align 4
.globl _proxy_glColor3ubv
_proxy_glColor3ubv:
    pushfl
    pushal
    pushl $34
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+136

.p2align 4
.globl _proxy_glColor3ui
_proxy_glColor3ui:
    pushfl
    pushal
    pushl $35
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+140

.p2align 4
.globl _proxy_glColor3uiv
_proxy_glColor3uiv:
    pushfl
    pushal
    pushl $36
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+144

.p2align 4
.globl _proxy_glColor3us
_proxy_glColor3us:
    pushfl
    pushal
    pushl $37
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+148

.p2align 4
.globl _proxy_glColor3usv
_proxy_glColor3usv:
    pushfl
    pushal
    pushl $38
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+152

.p2align 4
.globl _proxy_glColor4b
_proxy_glColor4b:
    pushfl
    pushal
    pushl $39
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+156

.p2align 4
.globl _proxy_glColor4bv
_proxy_glColor4bv:
    pushfl
    pushal
    pushl $40
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+160

.p2align 4
.globl _proxy_glColor4d
_proxy_glColor4d:
    pushfl
    pushal
    pushl $41
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+164

.p2align 4
.globl _proxy_glColor4dv
_proxy_glColor4dv:
    pushfl
    pushal
    pushl $42
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+168

.p2align 4
.globl _proxy_glColor4f
_proxy_glColor4f:
    pushfl
    pushal
    pushl $43
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+172

.p2align 4
.globl _proxy_glColor4fv
_proxy_glColor4fv:
    pushfl
    pushal
    pushl $44
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+176

.p2align 4
.globl _proxy_glColor4i
_proxy_glColor4i:
    pushfl
    pushal
    pushl $45
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+180

.p2align 4
.globl _proxy_glColor4iv
_proxy_glColor4iv:
    pushfl
    pushal
    pushl $46
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+184

.p2align 4
.globl _proxy_glColor4s
_proxy_glColor4s:
    pushfl
    pushal
    pushl $47
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+188

.p2align 4
.globl _proxy_glColor4sv
_proxy_glColor4sv:
    pushfl
    pushal
    pushl $48
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+192

.p2align 4
.globl _proxy_glColor4ub
_proxy_glColor4ub:
    pushfl
    pushal
    pushl $49
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+196

.p2align 4
.globl _proxy_glColor4ubv
_proxy_glColor4ubv:
    pushfl
    pushal
    pushl $50
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+200

.p2align 4
.globl _proxy_glColor4ui
_proxy_glColor4ui:
    pushfl
    pushal
    pushl $51
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+204

.p2align 4
.globl _proxy_glColor4uiv
_proxy_glColor4uiv:
    pushfl
    pushal
    pushl $52
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+208

.p2align 4
.globl _proxy_glColor4us
_proxy_glColor4us:
    pushfl
    pushal
    pushl $53
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+212

.p2align 4
.globl _proxy_glColor4usv
_proxy_glColor4usv:
    pushfl
    pushal
    pushl $54
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+216

.p2align 4
.globl _proxy_glColorMask
_proxy_glColorMask:
    pushfl
    pushal
    pushl $55
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+220

.p2align 4
.globl _proxy_glColorMaterial
_proxy_glColorMaterial:
    pushfl
    pushal
    pushl $56
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+224

.p2align 4
.globl _proxy_glColorPointer
_proxy_glColorPointer:
    pushfl
    pushal
    pushl $57
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+228

.p2align 4
.globl _proxy_glCopyPixels
_proxy_glCopyPixels:
    pushfl
    pushal
    pushl $58
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+232

.p2align 4
.globl _proxy_glCopyTexImage1D
_proxy_glCopyTexImage1D:
    pushfl
    pushal
    pushl $59
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+236

.p2align 4
.globl _proxy_glCopyTexImage2D
_proxy_glCopyTexImage2D:
    pushfl
    pushal
    pushl $60
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+240

.p2align 4
.globl _proxy_glCopyTexSubImage1D
_proxy_glCopyTexSubImage1D:
    pushfl
    pushal
    pushl $61
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+244

.p2align 4
.globl _proxy_glCopyTexSubImage2D
_proxy_glCopyTexSubImage2D:
    pushfl
    pushal
    pushl $62
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+248

.p2align 4
.globl _proxy_glCullFace
_proxy_glCullFace:
    pushfl
    pushal
    pushl $63
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+252

.p2align 4
.globl _proxy_glDebugEntry
_proxy_glDebugEntry:
    pushfl
    pushal
    pushl $64
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+256

.p2align 4
.globl _proxy_glDeleteLists
_proxy_glDeleteLists:
    pushfl
    pushal
    pushl $65
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+260

.p2align 4
.globl _proxy_glDeleteTextures
_proxy_glDeleteTextures:
    pushfl
    pushal
    pushl $66
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+264

.p2align 4
.globl _proxy_glDepthFunc
_proxy_glDepthFunc:
    pushfl
    pushal
    pushl $67
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+268

.p2align 4
.globl _proxy_glDepthMask
_proxy_glDepthMask:
    pushfl
    pushal
    pushl $68
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+272

.p2align 4
.globl _proxy_glDepthRange
_proxy_glDepthRange:
    pushfl
    pushal
    pushl $69
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+276

.p2align 4
.globl _proxy_glDisable
_proxy_glDisable:
    pushfl
    pushal
    pushl $70
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+280

.p2align 4
.globl _proxy_glDisableClientState
_proxy_glDisableClientState:
    pushfl
    pushal
    pushl $71
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+284

.p2align 4
.globl _proxy_glDrawArrays
_proxy_glDrawArrays:
    pushfl
    pushal
    pushl $72
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+288

.p2align 4
.globl _proxy_glDrawBuffer
_proxy_glDrawBuffer:
    pushfl
    pushal
    pushl $73
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+292

.p2align 4
.globl _proxy_glDrawElements
_proxy_glDrawElements:
    pushfl
    pushal
    pushl $74
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+296

.p2align 4
.globl _proxy_glDrawPixels
_proxy_glDrawPixels:
    pushfl
    pushal
    pushl $75
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+300

.p2align 4
.globl _proxy_glEdgeFlag
_proxy_glEdgeFlag:
    pushfl
    pushal
    pushl $76
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+304

.p2align 4
.globl _proxy_glEdgeFlagPointer
_proxy_glEdgeFlagPointer:
    pushfl
    pushal
    pushl $77
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+308

.p2align 4
.globl _proxy_glEdgeFlagv
_proxy_glEdgeFlagv:
    pushfl
    pushal
    pushl $78
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+312

.p2align 4
.globl _proxy_glEnable
_proxy_glEnable:
    pushfl
    pushal
    pushl $79
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+316

.p2align 4
.globl _proxy_glEnableClientState
_proxy_glEnableClientState:
    pushfl
    pushal
    pushl $80
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+320

.p2align 4
.globl _proxy_glEnd
_proxy_glEnd:
    pushfl
    pushal
    pushl $81
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+324

.p2align 4
.globl _proxy_glEndList
_proxy_glEndList:
    pushfl
    pushal
    pushl $82
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+328

.p2align 4
.globl _proxy_glEvalCoord1d
_proxy_glEvalCoord1d:
    pushfl
    pushal
    pushl $83
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+332

.p2align 4
.globl _proxy_glEvalCoord1dv
_proxy_glEvalCoord1dv:
    pushfl
    pushal
    pushl $84
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+336

.p2align 4
.globl _proxy_glEvalCoord1f
_proxy_glEvalCoord1f:
    pushfl
    pushal
    pushl $85
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+340

.p2align 4
.globl _proxy_glEvalCoord1fv
_proxy_glEvalCoord1fv:
    pushfl
    pushal
    pushl $86
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+344

.p2align 4
.globl _proxy_glEvalCoord2d
_proxy_glEvalCoord2d:
    pushfl
    pushal
    pushl $87
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+348

.p2align 4
.globl _proxy_glEvalCoord2dv
_proxy_glEvalCoord2dv:
    pushfl
    pushal
    pushl $88
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+352

.p2align 4
.globl _proxy_glEvalCoord2f
_proxy_glEvalCoord2f:
    pushfl
    pushal
    pushl $89
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+356

.p2align 4
.globl _proxy_glEvalCoord2fv
_proxy_glEvalCoord2fv:
    pushfl
    pushal
    pushl $90
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+360

.p2align 4
.globl _proxy_glEvalMesh1
_proxy_glEvalMesh1:
    pushfl
    pushal
    pushl $91
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+364

.p2align 4
.globl _proxy_glEvalMesh2
_proxy_glEvalMesh2:
    pushfl
    pushal
    pushl $92
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+368

.p2align 4
.globl _proxy_glEvalPoint1
_proxy_glEvalPoint1:
    pushfl
    pushal
    pushl $93
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+372

.p2align 4
.globl _proxy_glEvalPoint2
_proxy_glEvalPoint2:
    pushfl
    pushal
    pushl $94
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+376

.p2align 4
.globl _proxy_glFeedbackBuffer
_proxy_glFeedbackBuffer:
    pushfl
    pushal
    pushl $95
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+380

.p2align 4
.globl _proxy_glFinish
_proxy_glFinish:
    pushfl
    pushal
    pushl $96
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+384

.p2align 4
.globl _proxy_glFlush
_proxy_glFlush:
    pushfl
    pushal
    pushl $97
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+388

.p2align 4
.globl _proxy_glFogf
_proxy_glFogf:
    pushfl
    pushal
    pushl $98
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+392

.p2align 4
.globl _proxy_glFogfv
_proxy_glFogfv:
    pushfl
    pushal
    pushl $99
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+396

.p2align 4
.globl _proxy_glFogi
_proxy_glFogi:
    pushfl
    pushal
    pushl $100
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+400

.p2align 4
.globl _proxy_glFogiv
_proxy_glFogiv:
    pushfl
    pushal
    pushl $101
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+404

.p2align 4
.globl _proxy_glFrontFace
_proxy_glFrontFace:
    pushfl
    pushal
    pushl $102
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+408

.p2align 4
.globl _proxy_glFrustum
_proxy_glFrustum:
    pushfl
    pushal
    pushl $103
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+412

.p2align 4
.globl _proxy_glGenLists
_proxy_glGenLists:
    pushfl
    pushal
    pushl $104
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+416

.p2align 4
.globl _proxy_glGenTextures
_proxy_glGenTextures:
    pushfl
    pushal
    pushl $105
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+420

.p2align 4
.globl _proxy_glGetBooleanv
_proxy_glGetBooleanv:
    pushfl
    pushal
    pushl $106
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+424

.p2align 4
.globl _proxy_glGetClipPlane
_proxy_glGetClipPlane:
    pushfl
    pushal
    pushl $107
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+428

.p2align 4
.globl _proxy_glGetDoublev
_proxy_glGetDoublev:
    pushfl
    pushal
    pushl $108
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+432

.p2align 4
.globl _proxy_glGetError
_proxy_glGetError:
    pushfl
    pushal
    pushl $109
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+436

.p2align 4
.globl _proxy_glGetFloatv
_proxy_glGetFloatv:
    pushfl
    pushal
    pushl $110
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+440

.p2align 4
.globl _proxy_glGetIntegerv
_proxy_glGetIntegerv:
    pushfl
    pushal
    pushl $111
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+444

.p2align 4
.globl _proxy_glGetLightfv
_proxy_glGetLightfv:
    pushfl
    pushal
    pushl $112
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+448

.p2align 4
.globl _proxy_glGetLightiv
_proxy_glGetLightiv:
    pushfl
    pushal
    pushl $113
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+452

.p2align 4
.globl _proxy_glGetMapdv
_proxy_glGetMapdv:
    pushfl
    pushal
    pushl $114
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+456

.p2align 4
.globl _proxy_glGetMapfv
_proxy_glGetMapfv:
    pushfl
    pushal
    pushl $115
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+460

.p2align 4
.globl _proxy_glGetMapiv
_proxy_glGetMapiv:
    pushfl
    pushal
    pushl $116
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+464

.p2align 4
.globl _proxy_glGetMaterialfv
_proxy_glGetMaterialfv:
    pushfl
    pushal
    pushl $117
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+468

.p2align 4
.globl _proxy_glGetMaterialiv
_proxy_glGetMaterialiv:
    pushfl
    pushal
    pushl $118
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+472

.p2align 4
.globl _proxy_glGetPixelMapfv
_proxy_glGetPixelMapfv:
    pushfl
    pushal
    pushl $119
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+476

.p2align 4
.globl _proxy_glGetPixelMapuiv
_proxy_glGetPixelMapuiv:
    pushfl
    pushal
    pushl $120
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+480

.p2align 4
.globl _proxy_glGetPixelMapusv
_proxy_glGetPixelMapusv:
    pushfl
    pushal
    pushl $121
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+484

.p2align 4
.globl _proxy_glGetPointerv
_proxy_glGetPointerv:
    pushfl
    pushal
    pushl $122
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+488

.p2align 4
.globl _proxy_glGetPolygonStipple
_proxy_glGetPolygonStipple:
    pushfl
    pushal
    pushl $123
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+492

.p2align 4
.globl _proxy_glGetString
_proxy_glGetString:
    pushfl
    pushal
    pushl $124
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+496

.p2align 4
.globl _proxy_glGetTexEnvfv
_proxy_glGetTexEnvfv:
    pushfl
    pushal
    pushl $125
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+500

.p2align 4
.globl _proxy_glGetTexEnviv
_proxy_glGetTexEnviv:
    pushfl
    pushal
    pushl $126
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+504

.p2align 4
.globl _proxy_glGetTexGendv
_proxy_glGetTexGendv:
    pushfl
    pushal
    pushl $127
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+508

.p2align 4
.globl _proxy_glGetTexGenfv
_proxy_glGetTexGenfv:
    pushfl
    pushal
    pushl $128
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+512

.p2align 4
.globl _proxy_glGetTexGeniv
_proxy_glGetTexGeniv:
    pushfl
    pushal
    pushl $129
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+516

.p2align 4
.globl _proxy_glGetTexImage
_proxy_glGetTexImage:
    pushfl
    pushal
    pushl $130
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+520

.p2align 4
.globl _proxy_glGetTexLevelParameterfv
_proxy_glGetTexLevelParameterfv:
    pushfl
    pushal
    pushl $131
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+524

.p2align 4
.globl _proxy_glGetTexLevelParameteriv
_proxy_glGetTexLevelParameteriv:
    pushfl
    pushal
    pushl $132
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+528

.p2align 4
.globl _proxy_glGetTexParameterfv
_proxy_glGetTexParameterfv:
    pushfl
    pushal
    pushl $133
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+532

.p2align 4
.globl _proxy_glGetTexParameteriv
_proxy_glGetTexParameteriv:
    pushfl
    pushal
    pushl $134
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+536

.p2align 4
.globl _proxy_glHint
_proxy_glHint:
    pushfl
    pushal
    pushl $135
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+540

.p2align 4
.globl _proxy_glIndexMask
_proxy_glIndexMask:
    pushfl
    pushal
    pushl $136
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+544

.p2align 4
.globl _proxy_glIndexPointer
_proxy_glIndexPointer:
    pushfl
    pushal
    pushl $137
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+548

.p2align 4
.globl _proxy_glIndexd
_proxy_glIndexd:
    pushfl
    pushal
    pushl $138
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+552

.p2align 4
.globl _proxy_glIndexdv
_proxy_glIndexdv:
    pushfl
    pushal
    pushl $139
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+556

.p2align 4
.globl _proxy_glIndexf
_proxy_glIndexf:
    pushfl
    pushal
    pushl $140
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+560

.p2align 4
.globl _proxy_glIndexfv
_proxy_glIndexfv:
    pushfl
    pushal
    pushl $141
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+564

.p2align 4
.globl _proxy_glIndexi
_proxy_glIndexi:
    pushfl
    pushal
    pushl $142
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+568

.p2align 4
.globl _proxy_glIndexiv
_proxy_glIndexiv:
    pushfl
    pushal
    pushl $143
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+572

.p2align 4
.globl _proxy_glIndexs
_proxy_glIndexs:
    pushfl
    pushal
    pushl $144
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+576

.p2align 4
.globl _proxy_glIndexsv
_proxy_glIndexsv:
    pushfl
    pushal
    pushl $145
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+580

.p2align 4
.globl _proxy_glIndexub
_proxy_glIndexub:
    pushfl
    pushal
    pushl $146
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+584

.p2align 4
.globl _proxy_glIndexubv
_proxy_glIndexubv:
    pushfl
    pushal
    pushl $147
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+588

.p2align 4
.globl _proxy_glInitNames
_proxy_glInitNames:
    pushfl
    pushal
    pushl $148
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+592

.p2align 4
.globl _proxy_glInterleavedArrays
_proxy_glInterleavedArrays:
    pushfl
    pushal
    pushl $149
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+596

.p2align 4
.globl _proxy_glIsEnabled
_proxy_glIsEnabled:
    pushfl
    pushal
    pushl $150
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+600

.p2align 4
.globl _proxy_glIsList
_proxy_glIsList:
    pushfl
    pushal
    pushl $151
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+604

.p2align 4
.globl _proxy_glIsTexture
_proxy_glIsTexture:
    pushfl
    pushal
    pushl $152
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+608

.p2align 4
.globl _proxy_glLightModelf
_proxy_glLightModelf:
    pushfl
    pushal
    pushl $153
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+612

.p2align 4
.globl _proxy_glLightModelfv
_proxy_glLightModelfv:
    pushfl
    pushal
    pushl $154
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+616

.p2align 4
.globl _proxy_glLightModeli
_proxy_glLightModeli:
    pushfl
    pushal
    pushl $155
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+620

.p2align 4
.globl _proxy_glLightModeliv
_proxy_glLightModeliv:
    pushfl
    pushal
    pushl $156
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+624

.p2align 4
.globl _proxy_glLightf
_proxy_glLightf:
    pushfl
    pushal
    pushl $157
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+628

.p2align 4
.globl _proxy_glLightfv
_proxy_glLightfv:
    pushfl
    pushal
    pushl $158
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+632

.p2align 4
.globl _proxy_glLighti
_proxy_glLighti:
    pushfl
    pushal
    pushl $159
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+636

.p2align 4
.globl _proxy_glLightiv
_proxy_glLightiv:
    pushfl
    pushal
    pushl $160
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+640

.p2align 4
.globl _proxy_glLineStipple
_proxy_glLineStipple:
    pushfl
    pushal
    pushl $161
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+644

.p2align 4
.globl _proxy_glLineWidth
_proxy_glLineWidth:
    pushfl
    pushal
    pushl $162
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+648

.p2align 4
.globl _proxy_glListBase
_proxy_glListBase:
    pushfl
    pushal
    pushl $163
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+652

.p2align 4
.globl _proxy_glLoadIdentity
_proxy_glLoadIdentity:
    pushfl
    pushal
    pushl $164
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+656

.p2align 4
.globl _proxy_glLoadMatrixd
_proxy_glLoadMatrixd:
    pushfl
    pushal
    pushl $165
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+660

.p2align 4
.globl _proxy_glLoadMatrixf
_proxy_glLoadMatrixf:
    pushfl
    pushal
    pushl $166
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+664

.p2align 4
.globl _proxy_glLoadName
_proxy_glLoadName:
    pushfl
    pushal
    pushl $167
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+668

.p2align 4
.globl _proxy_glLogicOp
_proxy_glLogicOp:
    pushfl
    pushal
    pushl $168
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+672

.p2align 4
.globl _proxy_glMap1d
_proxy_glMap1d:
    pushfl
    pushal
    pushl $169
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+676

.p2align 4
.globl _proxy_glMap1f
_proxy_glMap1f:
    pushfl
    pushal
    pushl $170
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+680

.p2align 4
.globl _proxy_glMap2d
_proxy_glMap2d:
    pushfl
    pushal
    pushl $171
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+684

.p2align 4
.globl _proxy_glMap2f
_proxy_glMap2f:
    pushfl
    pushal
    pushl $172
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+688

.p2align 4
.globl _proxy_glMapGrid1d
_proxy_glMapGrid1d:
    pushfl
    pushal
    pushl $173
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+692

.p2align 4
.globl _proxy_glMapGrid1f
_proxy_glMapGrid1f:
    pushfl
    pushal
    pushl $174
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+696

.p2align 4
.globl _proxy_glMapGrid2d
_proxy_glMapGrid2d:
    pushfl
    pushal
    pushl $175
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+700

.p2align 4
.globl _proxy_glMapGrid2f
_proxy_glMapGrid2f:
    pushfl
    pushal
    pushl $176
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+704

.p2align 4
.globl _proxy_glMaterialf
_proxy_glMaterialf:
    pushfl
    pushal
    pushl $177
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+708

.p2align 4
.globl _proxy_glMaterialfv
_proxy_glMaterialfv:
    pushfl
    pushal
    pushl $178
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+712

.p2align 4
.globl _proxy_glMateriali
_proxy_glMateriali:
    pushfl
    pushal
    pushl $179
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+716

.p2align 4
.globl _proxy_glMaterialiv
_proxy_glMaterialiv:
    pushfl
    pushal
    pushl $180
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+720

.p2align 4
.globl _proxy_glMatrixMode
_proxy_glMatrixMode:
    pushfl
    pushal
    pushl $181
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+724

.p2align 4
.globl _proxy_glMultMatrixd
_proxy_glMultMatrixd:
    pushfl
    pushal
    pushl $182
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+728

.p2align 4
.globl _proxy_glMultMatrixf
_proxy_glMultMatrixf:
    pushfl
    pushal
    pushl $183
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+732

.p2align 4
.globl _proxy_glNewList
_proxy_glNewList:
    pushfl
    pushal
    pushl $184
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+736

.p2align 4
.globl _proxy_glNormal3b
_proxy_glNormal3b:
    pushfl
    pushal
    pushl $185
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+740

.p2align 4
.globl _proxy_glNormal3bv
_proxy_glNormal3bv:
    pushfl
    pushal
    pushl $186
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+744

.p2align 4
.globl _proxy_glNormal3d
_proxy_glNormal3d:
    pushfl
    pushal
    pushl $187
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+748

.p2align 4
.globl _proxy_glNormal3dv
_proxy_glNormal3dv:
    pushfl
    pushal
    pushl $188
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+752

.p2align 4
.globl _proxy_glNormal3f
_proxy_glNormal3f:
    pushfl
    pushal
    pushl $189
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+756

.p2align 4
.globl _proxy_glNormal3fv
_proxy_glNormal3fv:
    pushfl
    pushal
    pushl $190
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+760

.p2align 4
.globl _proxy_glNormal3i
_proxy_glNormal3i:
    pushfl
    pushal
    pushl $191
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+764

.p2align 4
.globl _proxy_glNormal3iv
_proxy_glNormal3iv:
    pushfl
    pushal
    pushl $192
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+768

.p2align 4
.globl _proxy_glNormal3s
_proxy_glNormal3s:
    pushfl
    pushal
    pushl $193
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+772

.p2align 4
.globl _proxy_glNormal3sv
_proxy_glNormal3sv:
    pushfl
    pushal
    pushl $194
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+776

.p2align 4
.globl _proxy_glNormalPointer
_proxy_glNormalPointer:
    pushfl
    pushal
    pushl $195
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+780

.p2align 4
.globl _proxy_glOrtho
_proxy_glOrtho:
    pushfl
    pushal
    pushl $196
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+784

.p2align 4
.globl _proxy_glPassThrough
_proxy_glPassThrough:
    pushfl
    pushal
    pushl $197
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+788

.p2align 4
.globl _proxy_glPixelMapfv
_proxy_glPixelMapfv:
    pushfl
    pushal
    pushl $198
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+792

.p2align 4
.globl _proxy_glPixelMapuiv
_proxy_glPixelMapuiv:
    pushfl
    pushal
    pushl $199
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+796

.p2align 4
.globl _proxy_glPixelMapusv
_proxy_glPixelMapusv:
    pushfl
    pushal
    pushl $200
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+800

.p2align 4
.globl _proxy_glPixelStoref
_proxy_glPixelStoref:
    pushfl
    pushal
    pushl $201
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+804

.p2align 4
.globl _proxy_glPixelStorei
_proxy_glPixelStorei:
    pushfl
    pushal
    pushl $202
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+808

.p2align 4
.globl _proxy_glPixelTransferf
_proxy_glPixelTransferf:
    pushfl
    pushal
    pushl $203
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+812

.p2align 4
.globl _proxy_glPixelTransferi
_proxy_glPixelTransferi:
    pushfl
    pushal
    pushl $204
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+816

.p2align 4
.globl _proxy_glPixelZoom
_proxy_glPixelZoom:
    pushfl
    pushal
    pushl $205
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+820

.p2align 4
.globl _proxy_glPointSize
_proxy_glPointSize:
    pushfl
    pushal
    pushl $206
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+824

.p2align 4
.globl _proxy_glPolygonMode
_proxy_glPolygonMode:
    pushfl
    pushal
    pushl $207
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+828

.p2align 4
.globl _proxy_glPolygonOffset
_proxy_glPolygonOffset:
    pushfl
    pushal
    pushl $208
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+832

.p2align 4
.globl _proxy_glPolygonStipple
_proxy_glPolygonStipple:
    pushfl
    pushal
    pushl $209
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+836

.p2align 4
.globl _proxy_glPopAttrib
_proxy_glPopAttrib:
    pushfl
    pushal
    pushl $210
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+840

.p2align 4
.globl _proxy_glPopClientAttrib
_proxy_glPopClientAttrib:
    pushfl
    pushal
    pushl $211
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+844

.p2align 4
.globl _proxy_glPopMatrix
_proxy_glPopMatrix:
    pushfl
    pushal
    pushl $212
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+848

.p2align 4
.globl _proxy_glPopName
_proxy_glPopName:
    pushfl
    pushal
    pushl $213
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+852

.p2align 4
.globl _proxy_glPrioritizeTextures
_proxy_glPrioritizeTextures:
    pushfl
    pushal
    pushl $214
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+856

.p2align 4
.globl _proxy_glPushAttrib
_proxy_glPushAttrib:
    pushfl
    pushal
    pushl $215
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+860

.p2align 4
.globl _proxy_glPushClientAttrib
_proxy_glPushClientAttrib:
    pushfl
    pushal
    pushl $216
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+864

.p2align 4
.globl _proxy_glPushMatrix
_proxy_glPushMatrix:
    pushfl
    pushal
    pushl $217
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+868

.p2align 4
.globl _proxy_glPushName
_proxy_glPushName:
    pushfl
    pushal
    pushl $218
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+872

.p2align 4
.globl _proxy_glRasterPos2d
_proxy_glRasterPos2d:
    pushfl
    pushal
    pushl $219
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+876

.p2align 4
.globl _proxy_glRasterPos2dv
_proxy_glRasterPos2dv:
    pushfl
    pushal
    pushl $220
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+880

.p2align 4
.globl _proxy_glRasterPos2f
_proxy_glRasterPos2f:
    pushfl
    pushal
    pushl $221
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+884

.p2align 4
.globl _proxy_glRasterPos2fv
_proxy_glRasterPos2fv:
    pushfl
    pushal
    pushl $222
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+888

.p2align 4
.globl _proxy_glRasterPos2i
_proxy_glRasterPos2i:
    pushfl
    pushal
    pushl $223
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+892

.p2align 4
.globl _proxy_glRasterPos2iv
_proxy_glRasterPos2iv:
    pushfl
    pushal
    pushl $224
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+896

.p2align 4
.globl _proxy_glRasterPos2s
_proxy_glRasterPos2s:
    pushfl
    pushal
    pushl $225
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+900

.p2align 4
.globl _proxy_glRasterPos2sv
_proxy_glRasterPos2sv:
    pushfl
    pushal
    pushl $226
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+904

.p2align 4
.globl _proxy_glRasterPos3d
_proxy_glRasterPos3d:
    pushfl
    pushal
    pushl $227
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+908

.p2align 4
.globl _proxy_glRasterPos3dv
_proxy_glRasterPos3dv:
    pushfl
    pushal
    pushl $228
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+912

.p2align 4
.globl _proxy_glRasterPos3f
_proxy_glRasterPos3f:
    pushfl
    pushal
    pushl $229
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+916

.p2align 4
.globl _proxy_glRasterPos3fv
_proxy_glRasterPos3fv:
    pushfl
    pushal
    pushl $230
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+920

.p2align 4
.globl _proxy_glRasterPos3i
_proxy_glRasterPos3i:
    pushfl
    pushal
    pushl $231
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+924

.p2align 4
.globl _proxy_glRasterPos3iv
_proxy_glRasterPos3iv:
    pushfl
    pushal
    pushl $232
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+928

.p2align 4
.globl _proxy_glRasterPos3s
_proxy_glRasterPos3s:
    pushfl
    pushal
    pushl $233
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+932

.p2align 4
.globl _proxy_glRasterPos3sv
_proxy_glRasterPos3sv:
    pushfl
    pushal
    pushl $234
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+936

.p2align 4
.globl _proxy_glRasterPos4d
_proxy_glRasterPos4d:
    pushfl
    pushal
    pushl $235
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+940

.p2align 4
.globl _proxy_glRasterPos4dv
_proxy_glRasterPos4dv:
    pushfl
    pushal
    pushl $236
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+944

.p2align 4
.globl _proxy_glRasterPos4f
_proxy_glRasterPos4f:
    pushfl
    pushal
    pushl $237
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+948

.p2align 4
.globl _proxy_glRasterPos4fv
_proxy_glRasterPos4fv:
    pushfl
    pushal
    pushl $238
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+952

.p2align 4
.globl _proxy_glRasterPos4i
_proxy_glRasterPos4i:
    pushfl
    pushal
    pushl $239
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+956

.p2align 4
.globl _proxy_glRasterPos4iv
_proxy_glRasterPos4iv:
    pushfl
    pushal
    pushl $240
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+960

.p2align 4
.globl _proxy_glRasterPos4s
_proxy_glRasterPos4s:
    pushfl
    pushal
    pushl $241
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+964

.p2align 4
.globl _proxy_glRasterPos4sv
_proxy_glRasterPos4sv:
    pushfl
    pushal
    pushl $242
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+968

.p2align 4
.globl _proxy_glReadBuffer
_proxy_glReadBuffer:
    pushfl
    pushal
    pushl $243
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+972

.p2align 4
.globl _proxy_glReadPixels
_proxy_glReadPixels:
    pushfl
    pushal
    pushl $244
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+976

.p2align 4
.globl _proxy_glRectd
_proxy_glRectd:
    pushfl
    pushal
    pushl $245
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+980

.p2align 4
.globl _proxy_glRectdv
_proxy_glRectdv:
    pushfl
    pushal
    pushl $246
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+984

.p2align 4
.globl _proxy_glRectf
_proxy_glRectf:
    pushfl
    pushal
    pushl $247
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+988

.p2align 4
.globl _proxy_glRectfv
_proxy_glRectfv:
    pushfl
    pushal
    pushl $248
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+992

.p2align 4
.globl _proxy_glRecti
_proxy_glRecti:
    pushfl
    pushal
    pushl $249
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+996

.p2align 4
.globl _proxy_glRectiv
_proxy_glRectiv:
    pushfl
    pushal
    pushl $250
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1000

.p2align 4
.globl _proxy_glRects
_proxy_glRects:
    pushfl
    pushal
    pushl $251
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1004

.p2align 4
.globl _proxy_glRectsv
_proxy_glRectsv:
    pushfl
    pushal
    pushl $252
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1008

.p2align 4
.globl _proxy_glRenderMode
_proxy_glRenderMode:
    pushfl
    pushal
    pushl $253
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1012

.p2align 4
.globl _proxy_glRotated
_proxy_glRotated:
    pushfl
    pushal
    pushl $254
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1016

.p2align 4
.globl _proxy_glRotatef
_proxy_glRotatef:
    pushfl
    pushal
    pushl $255
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1020

.p2align 4
.globl _proxy_glScaled
_proxy_glScaled:
    pushfl
    pushal
    pushl $256
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1024

.p2align 4
.globl _proxy_glScalef
_proxy_glScalef:
    pushfl
    pushal
    pushl $257
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1028

.p2align 4
.globl _proxy_glScissor
_proxy_glScissor:
    pushfl
    pushal
    pushl $258
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1032

.p2align 4
.globl _proxy_glSelectBuffer
_proxy_glSelectBuffer:
    pushfl
    pushal
    pushl $259
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1036

.p2align 4
.globl _proxy_glShadeModel
_proxy_glShadeModel:
    pushfl
    pushal
    pushl $260
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1040

.p2align 4
.globl _proxy_glStencilFunc
_proxy_glStencilFunc:
    pushfl
    pushal
    pushl $261
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1044

.p2align 4
.globl _proxy_glStencilMask
_proxy_glStencilMask:
    pushfl
    pushal
    pushl $262
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1048

.p2align 4
.globl _proxy_glStencilOp
_proxy_glStencilOp:
    pushfl
    pushal
    pushl $263
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1052

.p2align 4
.globl _proxy_glTexCoord1d
_proxy_glTexCoord1d:
    pushfl
    pushal
    pushl $264
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1056

.p2align 4
.globl _proxy_glTexCoord1dv
_proxy_glTexCoord1dv:
    pushfl
    pushal
    pushl $265
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1060

.p2align 4
.globl _proxy_glTexCoord1f
_proxy_glTexCoord1f:
    pushfl
    pushal
    pushl $266
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1064

.p2align 4
.globl _proxy_glTexCoord1fv
_proxy_glTexCoord1fv:
    pushfl
    pushal
    pushl $267
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1068

.p2align 4
.globl _proxy_glTexCoord1i
_proxy_glTexCoord1i:
    pushfl
    pushal
    pushl $268
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1072

.p2align 4
.globl _proxy_glTexCoord1iv
_proxy_glTexCoord1iv:
    pushfl
    pushal
    pushl $269
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1076

.p2align 4
.globl _proxy_glTexCoord1s
_proxy_glTexCoord1s:
    pushfl
    pushal
    pushl $270
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1080

.p2align 4
.globl _proxy_glTexCoord1sv
_proxy_glTexCoord1sv:
    pushfl
    pushal
    pushl $271
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1084

.p2align 4
.globl _proxy_glTexCoord2d
_proxy_glTexCoord2d:
    pushfl
    pushal
    pushl $272
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1088

.p2align 4
.globl _proxy_glTexCoord2dv
_proxy_glTexCoord2dv:
    pushfl
    pushal
    pushl $273
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1092

.p2align 4
.globl _proxy_glTexCoord2f
_proxy_glTexCoord2f:
    pushfl
    pushal
    pushl $274
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1096

.p2align 4
.globl _proxy_glTexCoord2fv
_proxy_glTexCoord2fv:
    pushfl
    pushal
    pushl $275
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1100

.p2align 4
.globl _proxy_glTexCoord2i
_proxy_glTexCoord2i:
    pushfl
    pushal
    pushl $276
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1104

.p2align 4
.globl _proxy_glTexCoord2iv
_proxy_glTexCoord2iv:
    pushfl
    pushal
    pushl $277
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1108

.p2align 4
.globl _proxy_glTexCoord2s
_proxy_glTexCoord2s:
    pushfl
    pushal
    pushl $278
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1112

.p2align 4
.globl _proxy_glTexCoord2sv
_proxy_glTexCoord2sv:
    pushfl
    pushal
    pushl $279
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1116

.p2align 4
.globl _proxy_glTexCoord3d
_proxy_glTexCoord3d:
    pushfl
    pushal
    pushl $280
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1120

.p2align 4
.globl _proxy_glTexCoord3dv
_proxy_glTexCoord3dv:
    pushfl
    pushal
    pushl $281
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1124

.p2align 4
.globl _proxy_glTexCoord3f
_proxy_glTexCoord3f:
    pushfl
    pushal
    pushl $282
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1128

.p2align 4
.globl _proxy_glTexCoord3fv
_proxy_glTexCoord3fv:
    pushfl
    pushal
    pushl $283
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1132

.p2align 4
.globl _proxy_glTexCoord3i
_proxy_glTexCoord3i:
    pushfl
    pushal
    pushl $284
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1136

.p2align 4
.globl _proxy_glTexCoord3iv
_proxy_glTexCoord3iv:
    pushfl
    pushal
    pushl $285
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1140

.p2align 4
.globl _proxy_glTexCoord3s
_proxy_glTexCoord3s:
    pushfl
    pushal
    pushl $286
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1144

.p2align 4
.globl _proxy_glTexCoord3sv
_proxy_glTexCoord3sv:
    pushfl
    pushal
    pushl $287
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1148

.p2align 4
.globl _proxy_glTexCoord4d
_proxy_glTexCoord4d:
    pushfl
    pushal
    pushl $288
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1152

.p2align 4
.globl _proxy_glTexCoord4dv
_proxy_glTexCoord4dv:
    pushfl
    pushal
    pushl $289
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1156

.p2align 4
.globl _proxy_glTexCoord4f
_proxy_glTexCoord4f:
    pushfl
    pushal
    pushl $290
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1160

.p2align 4
.globl _proxy_glTexCoord4fv
_proxy_glTexCoord4fv:
    pushfl
    pushal
    pushl $291
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1164

.p2align 4
.globl _proxy_glTexCoord4i
_proxy_glTexCoord4i:
    pushfl
    pushal
    pushl $292
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1168

.p2align 4
.globl _proxy_glTexCoord4iv
_proxy_glTexCoord4iv:
    pushfl
    pushal
    pushl $293
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1172

.p2align 4
.globl _proxy_glTexCoord4s
_proxy_glTexCoord4s:
    pushfl
    pushal
    pushl $294
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1176

.p2align 4
.globl _proxy_glTexCoord4sv
_proxy_glTexCoord4sv:
    pushfl
    pushal
    pushl $295
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1180

.p2align 4
.globl _proxy_glTexCoordPointer
_proxy_glTexCoordPointer:
    pushfl
    pushal
    pushl $296
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1184

.p2align 4
.globl _proxy_glTexEnvf
_proxy_glTexEnvf:
    pushfl
    pushal
    pushl $297
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1188

.p2align 4
.globl _proxy_glTexEnvfv
_proxy_glTexEnvfv:
    pushfl
    pushal
    pushl $298
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1192

.p2align 4
.globl _proxy_glTexEnvi
_proxy_glTexEnvi:
    pushfl
    pushal
    pushl $299
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1196

.p2align 4
.globl _proxy_glTexEnviv
_proxy_glTexEnviv:
    pushfl
    pushal
    pushl $300
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1200

.p2align 4
.globl _proxy_glTexGend
_proxy_glTexGend:
    pushfl
    pushal
    pushl $301
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1204

.p2align 4
.globl _proxy_glTexGendv
_proxy_glTexGendv:
    pushfl
    pushal
    pushl $302
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1208

.p2align 4
.globl _proxy_glTexGenf
_proxy_glTexGenf:
    pushfl
    pushal
    pushl $303
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1212

.p2align 4
.globl _proxy_glTexGenfv
_proxy_glTexGenfv:
    pushfl
    pushal
    pushl $304
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1216

.p2align 4
.globl _proxy_glTexGeni
_proxy_glTexGeni:
    pushfl
    pushal
    pushl $305
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1220

.p2align 4
.globl _proxy_glTexGeniv
_proxy_glTexGeniv:
    pushfl
    pushal
    pushl $306
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1224

.p2align 4
.globl _proxy_glTexImage1D
_proxy_glTexImage1D:
    pushfl
    pushal
    pushl $307
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1228

.p2align 4
.globl _proxy_glTexImage2D
_proxy_glTexImage2D:
    pushfl
    pushal
    pushl $308
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1232

.p2align 4
.globl _proxy_glTexParameterf
_proxy_glTexParameterf:
    pushfl
    pushal
    pushl $309
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1236

.p2align 4
.globl _proxy_glTexParameterfv
_proxy_glTexParameterfv:
    pushfl
    pushal
    pushl $310
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1240

.p2align 4
.globl _proxy_glTexParameteri
_proxy_glTexParameteri:
    pushfl
    pushal
    pushl $311
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1244

.p2align 4
.globl _proxy_glTexParameteriv
_proxy_glTexParameteriv:
    pushfl
    pushal
    pushl $312
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1248

.p2align 4
.globl _proxy_glTexSubImage1D
_proxy_glTexSubImage1D:
    pushfl
    pushal
    pushl $313
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1252

.p2align 4
.globl _proxy_glTexSubImage2D
_proxy_glTexSubImage2D:
    pushfl
    pushal
    pushl $314
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1256

.p2align 4
.globl _proxy_glTranslated
_proxy_glTranslated:
    pushfl
    pushal
    pushl $315
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1260

.p2align 4
.globl _proxy_glTranslatef
_proxy_glTranslatef:
    pushfl
    pushal
    pushl $316
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1264

.p2align 4
.globl _proxy_glVertex2d
_proxy_glVertex2d:
    pushfl
    pushal
    pushl $317
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1268

.p2align 4
.globl _proxy_glVertex2dv
_proxy_glVertex2dv:
    pushfl
    pushal
    pushl $318
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1272

.p2align 4
.globl _proxy_glVertex2f
_proxy_glVertex2f:
    pushfl
    pushal
    pushl $319
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1276

.p2align 4
.globl _proxy_glVertex2fv
_proxy_glVertex2fv:
    pushfl
    pushal
    pushl $320
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1280

.p2align 4
.globl _proxy_glVertex2i
_proxy_glVertex2i:
    pushfl
    pushal
    pushl $321
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1284

.p2align 4
.globl _proxy_glVertex2iv
_proxy_glVertex2iv:
    pushfl
    pushal
    pushl $322
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1288

.p2align 4
.globl _proxy_glVertex2s
_proxy_glVertex2s:
    pushfl
    pushal
    pushl $323
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1292

.p2align 4
.globl _proxy_glVertex2sv
_proxy_glVertex2sv:
    pushfl
    pushal
    pushl $324
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1296

.p2align 4
.globl _proxy_glVertex3d
_proxy_glVertex3d:
    pushfl
    pushal
    pushl $325
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1300

.p2align 4
.globl _proxy_glVertex3dv
_proxy_glVertex3dv:
    pushfl
    pushal
    pushl $326
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1304

.p2align 4
.globl _proxy_glVertex3f
_proxy_glVertex3f:
    pushfl
    pushal
    pushl $327
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1308

.p2align 4
.globl _proxy_glVertex3fv
_proxy_glVertex3fv:
    pushfl
    pushal
    pushl $328
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1312

.p2align 4
.globl _proxy_glVertex3i
_proxy_glVertex3i:
    pushfl
    pushal
    pushl $329
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1316

.p2align 4
.globl _proxy_glVertex3iv
_proxy_glVertex3iv:
    pushfl
    pushal
    pushl $330
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1320

.p2align 4
.globl _proxy_glVertex3s
_proxy_glVertex3s:
    pushfl
    pushal
    pushl $331
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1324

.p2align 4
.globl _proxy_glVertex3sv
_proxy_glVertex3sv:
    pushfl
    pushal
    pushl $332
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1328

.p2align 4
.globl _proxy_glVertex4d
_proxy_glVertex4d:
    pushfl
    pushal
    pushl $333
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1332

.p2align 4
.globl _proxy_glVertex4dv
_proxy_glVertex4dv:
    pushfl
    pushal
    pushl $334
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1336

.p2align 4
.globl _proxy_glVertex4f
_proxy_glVertex4f:
    pushfl
    pushal
    pushl $335
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1340

.p2align 4
.globl _proxy_glVertex4fv
_proxy_glVertex4fv:
    pushfl
    pushal
    pushl $336
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1344

.p2align 4
.globl _proxy_glVertex4i
_proxy_glVertex4i:
    pushfl
    pushal
    pushl $337
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1348

.p2align 4
.globl _proxy_glVertex4iv
_proxy_glVertex4iv:
    pushfl
    pushal
    pushl $338
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1352

.p2align 4
.globl _proxy_glVertex4s
_proxy_glVertex4s:
    pushfl
    pushal
    pushl $339
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1356

.p2align 4
.globl _proxy_glVertex4sv
_proxy_glVertex4sv:
    pushfl
    pushal
    pushl $340
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1360

.p2align 4
.globl _proxy_glVertexPointer
_proxy_glVertexPointer:
    pushfl
    pushal
    pushl $341
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1364

.p2align 4
.globl _proxy_glViewport
_proxy_glViewport:
    pushfl
    pushal
    pushl $342
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1368

.p2align 4
.globl _proxy_wglChoosePixelFormat
_proxy_wglChoosePixelFormat:
    pushfl
    pushal
    pushl $343
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1372

.p2align 4
.globl _proxy_wglCopyContext
_proxy_wglCopyContext:
    pushfl
    pushal
    pushl $344
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1376

.p2align 4
.globl _proxy_wglCreateContext
_proxy_wglCreateContext:
    pushfl
    pushal
    pushl $345
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1380

.p2align 4
.globl _proxy_wglCreateLayerContext
_proxy_wglCreateLayerContext:
    pushfl
    pushal
    pushl $346
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1384

.p2align 4
.globl _proxy_wglDeleteContext
_proxy_wglDeleteContext:
    pushfl
    pushal
    pushl $347
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1388

.p2align 4
.globl _proxy_wglDescribeLayerPlane
_proxy_wglDescribeLayerPlane:
    pushfl
    pushal
    pushl $348
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1392

.p2align 4
.globl _proxy_wglDescribePixelFormat
_proxy_wglDescribePixelFormat:
    pushfl
    pushal
    pushl $349
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1396

.p2align 4
.globl _proxy_wglGetCurrentContext
_proxy_wglGetCurrentContext:
    pushfl
    pushal
    pushl $350
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1400

.p2align 4
.globl _proxy_wglGetCurrentDC
_proxy_wglGetCurrentDC:
    pushfl
    pushal
    pushl $351
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1404

.p2align 4
.globl _proxy_wglGetDefaultProcAddress
_proxy_wglGetDefaultProcAddress:
    pushfl
    pushal
    pushl $352
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1408

.p2align 4
.globl _proxy_wglGetLayerPaletteEntries
_proxy_wglGetLayerPaletteEntries:
    pushfl
    pushal
    pushl $353
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1412

.p2align 4
.globl _proxy_wglGetPixelFormat
_proxy_wglGetPixelFormat:
    pushfl
    pushal
    pushl $354
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1416

.p2align 4
.globl _proxy_wglGetProcAddress
_proxy_wglGetProcAddress:
    pushfl
    pushal
    pushl $355
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1420

.p2align 4
.globl _proxy_wglMakeCurrent
_proxy_wglMakeCurrent:
    pushfl
    pushal
    pushl $356
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1424

.p2align 4
.globl _proxy_wglRealizeLayerPalette
_proxy_wglRealizeLayerPalette:
    pushfl
    pushal
    pushl $357
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1428

.p2align 4
.globl _proxy_wglSetLayerPaletteEntries
_proxy_wglSetLayerPaletteEntries:
    pushfl
    pushal
    pushl $358
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1432

.p2align 4
.globl _proxy_wglSetPixelFormat
_proxy_wglSetPixelFormat:
    pushfl
    pushal
    pushl $359
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1436

.p2align 4
.globl _proxy_wglShareLists
_proxy_wglShareLists:
    pushfl
    pushal
    pushl $360
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1440

.p2align 4
.globl _proxy_wglSwapBuffers
_proxy_wglSwapBuffers:
    pushfl
    pushal
    pushl $361
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1444

.p2align 4
.globl _proxy_wglSwapLayerBuffers
_proxy_wglSwapLayerBuffers:
    pushfl
    pushal
    pushl $362
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1448

.p2align 4
.globl _proxy_wglSwapMultipleBuffers
_proxy_wglSwapMultipleBuffers:
    pushfl
    pushal
    pushl $363
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1452

.p2align 4
.globl _proxy_wglUseFontBitmapsA
_proxy_wglUseFontBitmapsA:
    pushfl
    pushal
    pushl $364
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1456

.p2align 4
.globl _proxy_wglUseFontBitmapsW
_proxy_wglUseFontBitmapsW:
    pushfl
    pushal
    pushl $365
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1460

.p2align 4
.globl _proxy_wglUseFontOutlinesA
_proxy_wglUseFontOutlinesA:
    pushfl
    pushal
    pushl $366
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1464

.p2align 4
.globl _proxy_wglUseFontOutlinesW
_proxy_wglUseFontOutlinesW:
    pushfl
    pushal
    pushl $367
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+1468
