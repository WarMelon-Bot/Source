# Zeq2-Lite 1:1 native Android build.
#
# Everything that makes up the desktop engine is compiled from the repository
# sources: the client, server, qcommon (Shared/), the fixed-function renderer,
# the bundled codecs and the three game modules.  SDL2 supplies the Android
# entry point/audio/input EGL context, gl4es translates the desktop OpenGL
# calls made by the renderer to OpenGL ES 2.0.
cmake_minimum_required(VERSION 3.22.1)

project(Zeq2LiteAndroid C CXX)

set(ZEQ2_ROOT ${CMAKE_CURRENT_SOURCE_DIR}/../../../../..)
set(SDL2_DIR ${CMAKE_CURRENT_SOURCE_DIR}/third_party/SDL2)
set(GL4ES_DIR ${CMAKE_CURRENT_SOURCE_DIR}/third_party/gl4es)

# ARCH_STRING is used by Shared/q_platform.h to build the game module names
# (cgamearm64.so, cgamearm.so, cgamex86_64.so, ...).
if(ANDROID_ABI STREQUAL "arm64-v8a")
    set(ZEQ2_ARCH "arm64")
elseif(ANDROID_ABI STREQUAL "armeabi-v7a")
    set(ZEQ2_ARCH "arm")
elseif(ANDROID_ABI STREQUAL "x86")
    set(ZEQ2_ARCH "x86")
else()
    set(ZEQ2_ARCH "x86_64")
endif()
message(STATUS "Zeq2-Lite target ABI: ${ANDROID_ABI} (module suffix ${ZEQ2_ARCH})")

add_compile_options(-fno-strict-aliasing -Wno-implicit-function-declaration -Wno-int-conversion)
add_compile_definitions(
    ARCH_STRING="${ZEQ2_ARCH}"
    NO_VM_COMPILED
    USE_LOCAL_HEADERS
    USE_INTERNAL_JPEG
    USE_CODEC_VORBIS
    USE_CODEC_OPUS
    USE_CODEC_WAV
    OPUS_BUILD
    HAVE_LRINTF
    FLOATING_POINT
    FLOAT_APPROX
    USE_ALLOCA
)

set(ZEQ2_COMMON_DEFS
    USE_LOCAL_HEADERS
    USE_INTERNAL_JPEG
    USE_CODEC_VORBIS
    USE_CODEC_OPUS
    USE_CODEC_WAV
    OPUS_BUILD
    HAVE_LRINTF
    FLOATING_POINT
    FLOAT_APPROX
    USE_ALLOCA
)

set(ZEQ2_INCLUDES
    ${ZEQ2_ROOT}
    ${ZEQ2_ROOT}/Shared
    ${ZEQ2_ROOT}/Engine/client
    ${ZEQ2_ROOT}/Engine/server
    ${ZEQ2_ROOT}/Engine/sys
    ${ZEQ2_ROOT}/Engine/sdl
    ${ZEQ2_ROOT}/Engine/renderer
    ${ZEQ2_ROOT}/Engine/renderercommon
    ${ZEQ2_ROOT}/Engine/AL
    ${ZEQ2_ROOT}/Engine/jpeg-8c
    ${ZEQ2_ROOT}/Engine/libogg/include
    ${ZEQ2_ROOT}/Engine/libvorbis/include
    ${ZEQ2_ROOT}/Engine/opus/include
    ${ZEQ2_ROOT}/Engine/opus/celt
    ${ZEQ2_ROOT}/Engine/opus/silk
    ${ZEQ2_ROOT}/Engine/opus/silk/float
    ${ZEQ2_ROOT}/Engine/opus/src
    ${ZEQ2_ROOT}/Engine/opusfile/include
    ${SDL2_DIR}/include
)

# ---------------------------------------------------------------------------
# Third party: gl4es (desktop OpenGL 1.x -> GLES2 translation layer)
# ---------------------------------------------------------------------------
set(ANDROID ON CACHE BOOL "" FORCE)
set(NOX11 ON CACHE BOOL "" FORCE)
set(NO_GBM ON CACHE BOOL "" FORCE)
set(DEFAULT_ES 2 CACHE STRING "" FORCE)
set(STATICLIB OFF CACHE BOOL "" FORCE)
set(EGL_WRAPPER OFF CACHE BOOL "" FORCE)
set(GLX_STUBS OFF CACHE BOOL "" FORCE)
set(USE_ANDROID_LOG ON CACHE BOOL "" FORCE)
set(log-lib log)
add_subdirectory(${GL4ES_DIR} ${CMAKE_CURRENT_BINARY_DIR}/gl4es EXCLUDE_FROM_ALL)
# gl4es normally installs as libGL.so.1; Android's System.loadLibrary("GL")
# expects exactly libGL.so.
set_target_properties(GL PROPERTIES
    OUTPUT_NAME GL
    SUFFIX ".so"
    LIBRARY_OUTPUT_DIRECTORY "${CMAKE_LIBRARY_OUTPUT_DIRECTORY}")
target_link_libraries(GL GLESv2 EGL log m dl)

# ---------------------------------------------------------------------------
# Third party: SDL2 2.0.16 (matches the headers already shipped with the game)
# ---------------------------------------------------------------------------
set(SDL_SHARED ON CACHE BOOL "" FORCE)
set(SDL_STATIC OFF CACHE BOOL "" FORCE)
set(SDL_TEST OFF CACHE BOOL "" FORCE)
set(SDL_HIDAPI OFF CACHE BOOL "" FORCE)
set(SDL_X11 OFF CACHE BOOL "" FORCE)
set(SDL_WAYLAND OFF CACHE BOOL "" FORCE)
set(SDL_ALSA OFF CACHE BOOL "" FORCE)
set(SDL_PULSEAUDIO OFF CACHE BOOL "" FORCE)
set(SDL_DLOPEN OFF CACHE BOOL "" FORCE)
add_subdirectory(${SDL2_DIR} ${CMAKE_CURRENT_BINARY_DIR}/SDL2 EXCLUDE_FROM_ALL)

# ---------------------------------------------------------------------------
# Engine sources (from the desktop Makefile's Q3OBJ/Q3ROBJ/JPGOBJ lists)
# ---------------------------------------------------------------------------
set(ZEQ2_CLIENT_SOURCES
    ${ZEQ2_ROOT}/Engine/client/cl_avi.c
    ${ZEQ2_ROOT}/Engine/client/cl_cgame.c
    ${ZEQ2_ROOT}/Engine/client/cl_cin.c
    ${ZEQ2_ROOT}/Engine/client/cl_console.c
    ${ZEQ2_ROOT}/Engine/client/cl_input.c
    ${ZEQ2_ROOT}/Engine/client/cl_keys.c
    ${ZEQ2_ROOT}/Engine/client/cl_main.c
    ${ZEQ2_ROOT}/Engine/client/cl_net_chan.c
    ${ZEQ2_ROOT}/Engine/client/cl_parse.c
    ${ZEQ2_ROOT}/Engine/client/cl_scrn.c
    ${ZEQ2_ROOT}/Engine/client/cl_ui.c
    ${ZEQ2_ROOT}/Engine/client/snd_adpcm.c
    ${ZEQ2_ROOT}/Engine/client/snd_codec.c
    ${ZEQ2_ROOT}/Engine/client/snd_codec_wav.c
    ${ZEQ2_ROOT}/Engine/client/snd_codec_ogg.c
    ${ZEQ2_ROOT}/Engine/client/snd_codec_opus.c
    ${ZEQ2_ROOT}/Engine/client/snd_dma.c
    ${ZEQ2_ROOT}/Engine/client/snd_main.c
    ${ZEQ2_ROOT}/Engine/client/snd_mem.c
    ${ZEQ2_ROOT}/Engine/client/snd_mix.c
    ${ZEQ2_ROOT}/Engine/client/snd_wavelet.c
    ${ZEQ2_ROOT}/Engine/client/qal.c
    ${ZEQ2_ROOT}/Engine/client/snd_openal.c
    ${ZEQ2_ROOT}/Engine/server/sv_ccmds.c
    ${ZEQ2_ROOT}/Engine/server/sv_client.c
    ${ZEQ2_ROOT}/Engine/server/sv_game.c
    ${ZEQ2_ROOT}/Engine/server/sv_init.c
    ${ZEQ2_ROOT}/Engine/server/sv_main.c
    ${ZEQ2_ROOT}/Engine/server/sv_net_chan.c
    ${ZEQ2_ROOT}/Engine/server/sv_snapshot.c
    ${ZEQ2_ROOT}/Engine/server/sv_world.c
)

set(ZEQ2_QCOMMON_SOURCES
    ${ZEQ2_ROOT}/Shared/cm_load.c
    ${ZEQ2_ROOT}/Shared/cm_patch.c
    ${ZEQ2_ROOT}/Shared/cm_polylib.c
    ${ZEQ2_ROOT}/Shared/cm_test.c
    ${ZEQ2_ROOT}/Shared/cm_trace.c
    ${ZEQ2_ROOT}/Shared/cmd.c
    ${ZEQ2_ROOT}/Shared/common.c
    ${ZEQ2_ROOT}/Shared/cvar.c
    ${ZEQ2_ROOT}/Shared/files.c
    ${ZEQ2_ROOT}/Shared/huffman.c
    ${ZEQ2_ROOT}/Shared/ioapi.c
    ${ZEQ2_ROOT}/Shared/md4.c
    ${ZEQ2_ROOT}/Shared/md5.c
    ${ZEQ2_ROOT}/Shared/msg.c
    ${ZEQ2_ROOT}/Shared/net_chan.c
    ${ZEQ2_ROOT}/Shared/net_ip.c
    ${ZEQ2_ROOT}/Shared/puff.c
    ${ZEQ2_ROOT}/Shared/q_math.c
    ${ZEQ2_ROOT}/Shared/q_shared.c
    ${ZEQ2_ROOT}/Shared/unzip.c
    ${ZEQ2_ROOT}/Shared/vm.c
    ${ZEQ2_ROOT}/Shared/vm_interpreted.c
    ${ZEQ2_ROOT}/Shared/vm_none.c
)

set(ZEQ2_SYS_SOURCES
    ${ZEQ2_ROOT}/Engine/sys/sys_main.c
    ${ZEQ2_ROOT}/Engine/sys/sys_unix.c
    ${ZEQ2_ROOT}/Engine/sys/con_log.c
    ${ZEQ2_ROOT}/Engine/sys/con_tty.c
    ${ZEQ2_ROOT}/Engine/sys/sys_autoupdater.c
    ${ZEQ2_ROOT}/Engine/sdl/sdl_input.c
    ${ZEQ2_ROOT}/Engine/sdl/sdl_snd.c
    ${CMAKE_CURRENT_SOURCE_DIR}/android_bridge.c)

# Architecture-specific assembly implementations for float-to-int conversion
# and vector snapping (qftolsse, qvmftolsse, qsnapvectorsse).
# Include x86/x86_64 versions with SSE inline asm, and C fallbacks for ARM/ARM64.
if(ANDROID_ABI STREQUAL "x86_64")
    set(ZEQ2_ASM_SOURCES ${ZEQ2_ROOT}/Engine/asm/ftola.c ${ZEQ2_ROOT}/Engine/asm/snapvector.c)
elseif(ANDROID_ABI STREQUAL "x86")
    set(ZEQ2_ASM_SOURCES ${ZEQ2_ROOT}/Engine/asm/ftola.c ${ZEQ2_ROOT}/Engine/asm/snapvector.c)
else()
    # For ARM/ARM64, use C fallback via lrintf instead of inline asm
    set(ZEQ2_ASM_SOURCES)
    list(APPEND ZEQ2_COMMON_DEFS FORCE_LRINTF_FTOL)
endif()

if(NOT ZEQ2_ASM_SOURCES EQUAL "")
    set(ZEQ2_SYS_SOURCES ${ZEQ2_SYS_SOURCES} ${ZEQ2_ASM_SOURCES})
endif()

file(GLOB ZEQ2_RENDERER_SOURCES
    ${ZEQ2_ROOT}/Engine/renderer/*.c
    ${ZEQ2_ROOT}/Engine/renderercommon/tr_font.c
    ${ZEQ2_ROOT}/Engine/renderercommon/tr_image_bmp.c
    ${ZEQ2_ROOT}/Engine/renderercommon/tr_image_jpg.c
    ${ZEQ2_ROOT}/Engine/renderercommon/tr_image_pcx.c
    ${ZEQ2_ROOT}/Engine/renderercommon/tr_image_png.c
    ${ZEQ2_ROOT}/Engine/renderercommon/tr_image_tga.c
    ${ZEQ2_ROOT}/Engine/renderercommon/tr_noise.c
    ${ZEQ2_ROOT}/Engine/sdl/sdl_glimp.c
    ${ZEQ2_ROOT}/Engine/sdl/sdl_gamma.c)
# tr_subs.c provides standalone stubs only when the renderer is built as a
# separate dlopen() module; tr_altivec.c is PowerPC-only.
list(REMOVE_ITEM ZEQ2_RENDERER_SOURCES
    ${ZEQ2_ROOT}/Engine/renderer/tr_subs.c
    ${ZEQ2_ROOT}/Engine/renderer/tr_altivec.c)

file(GLOB ZEQ2_JPEG_SOURCES ${ZEQ2_ROOT}/Engine/jpeg-8c/*.c)

# Codecs.  The file sets mirror the Makefile's USE_INTERNAL_* options.
file(GLOB ZEQ2_OGG_SOURCES ${ZEQ2_ROOT}/Engine/libogg/src/*.c)
file(GLOB ZEQ2_VORBIS_SOURCES ${ZEQ2_ROOT}/Engine/libvorbis/lib/*.c)
# libvorbis and libopus both ship an mdct.h using the same MDCT_H guard, so
# the private vorbis include directory must only apply to vorbis sources.
set_source_files_properties(${ZEQ2_VORBIS_SOURCES} PROPERTIES
    COMPILE_FLAGS "-I${ZEQ2_ROOT}/Engine/libvorbis/lib")
file(GLOB ZEQ2_OPUS_SOURCES
    ${ZEQ2_ROOT}/Engine/opus/src/*.c
    ${ZEQ2_ROOT}/Engine/opus/celt/*.c
    ${ZEQ2_ROOT}/Engine/opus/silk/*.c
    ${ZEQ2_ROOT}/Engine/opus/silk/float/*.c)
list(REMOVE_ITEM ZEQ2_OPUS_SOURCES
    ${ZEQ2_ROOT}/Engine/opus/celt/opus_custom_demo.c)
file(GLOB ZEQ2_OPUSFILE_SOURCES ${ZEQ2_ROOT}/Engine/opusfile/src/*.c)

add_library(zeq2 SHARED
    ${ZEQ2_CLIENT_SOURCES}
    ${ZEQ2_QCOMMON_SOURCES}
    ${ZEQ2_SYS_SOURCES}
    ${ZEQ2_RENDERER_SOURCES}
    ${ZEQ2_JPEG_SOURCES}
    ${ZEQ2_OGG_SOURCES}
    ${ZEQ2_VORBIS_SOURCES}
    ${ZEQ2_OPUS_SOURCES}
    ${ZEQ2_OPUSFILE_SOURCES})

target_include_directories(zeq2 PRIVATE ${ZEQ2_INCLUDES})
target_link_libraries(zeq2 SDL2 GLESv2 EGL log m dl z)

# ---------------------------------------------------------------------------
# Game modules as native .so files (no ARM JIT / QVM required)
#
# The source lists mirror CGOBJ_, GOBJ_ and UIOBJ_ from the desktop Makefile
# exactly (including the shared bg_* files), so every gameplay feature of the
# PC build is present.
# ---------------------------------------------------------------------------
set(CGAME_SOURCES
    ${ZEQ2_ROOT}/Game/CGame/cg_main.c
    ${ZEQ2_ROOT}/Game/Game/bg_misc.c
    ${ZEQ2_ROOT}/Game/Game/bg_pmove.c
    ${ZEQ2_ROOT}/Game/Game/bg_slidemove.c
    ${ZEQ2_ROOT}/Game/Game/bg_lib.c
    ${ZEQ2_ROOT}/Game/CGame/cg_animations.c
    ${ZEQ2_ROOT}/Game/CGame/cg_animationConfig.c
    ${ZEQ2_ROOT}/Game/CGame/cg_consolecmds.c
    ${ZEQ2_ROOT}/Game/CGame/cg_draw.c
    ${ZEQ2_ROOT}/Game/CGame/cg_drawtools.c
    ${ZEQ2_ROOT}/Game/CGame/cg_effects.c
    ${ZEQ2_ROOT}/Game/CGame/cg_ents.c
    ${ZEQ2_ROOT}/Game/CGame/cg_event.c
    ${ZEQ2_ROOT}/Game/CGame/cg_info.c
    ${ZEQ2_ROOT}/Game/CGame/cg_localents.c
    ${ZEQ2_ROOT}/Game/CGame/cg_marks.c
    ${ZEQ2_ROOT}/Game/CGame/cg_players.c
    ${ZEQ2_ROOT}/Game/CGame/cg_playerstate.c
    ${ZEQ2_ROOT}/Game/CGame/cg_predict.c
    ${ZEQ2_ROOT}/Game/CGame/cg_servercmds.c
    ${ZEQ2_ROOT}/Game/CGame/cg_snapshot.c
    ${ZEQ2_ROOT}/Game/CGame/cg_view.c
    ${ZEQ2_ROOT}/Game/CGame/cg_weapons.c
    ${ZEQ2_ROOT}/Game/CGame/cg_auras.c
    ${ZEQ2_ROOT}/Game/CGame/cg_userweapons.c
    ${ZEQ2_ROOT}/Game/CGame/cg_beamtables.c
    ${ZEQ2_ROOT}/Game/CGame/cg_particlesystem.c
    ${ZEQ2_ROOT}/Game/CGame/cg_particlesystem_cache.c
    ${ZEQ2_ROOT}/Game/CGame/cg_trails.c
    ${ZEQ2_ROOT}/Game/CGame/cg_radar.c
    ${ZEQ2_ROOT}/Game/CGame/cg_weapGfxParser.c
    ${ZEQ2_ROOT}/Game/CGame/cg_weapGfxScanner.c
    ${ZEQ2_ROOT}/Game/CGame/cg_weapGfxAttributes.c
    ${ZEQ2_ROOT}/Game/CGame/cg_tiers.c
    ${ZEQ2_ROOT}/Game/CGame/cg_music.c
    ${ZEQ2_ROOT}/Game/CGame/cg_frameHist.c
    ${ZEQ2_ROOT}/Game/CGame/cg_motionblur.c
    ${ZEQ2_ROOT}/Game/CGame/cg_syscalls.c)

set(GAME_SOURCES
    ${ZEQ2_ROOT}/Game/Game/g_main.c
    ${ZEQ2_ROOT}/Game/Game/bg_misc.c
    ${ZEQ2_ROOT}/Game/Game/bg_pmove.c
    ${ZEQ2_ROOT}/Game/Game/bg_slidemove.c
    ${ZEQ2_ROOT}/Game/Game/bg_lib.c
    ${ZEQ2_ROOT}/Game/Game/g_active.c
    ${ZEQ2_ROOT}/Game/Game/g_arenas.c
    ${ZEQ2_ROOT}/Game/Game/g_client.c
    ${ZEQ2_ROOT}/Game/Game/g_cmds.c
    ${ZEQ2_ROOT}/Game/Game/g_combat.c
    ${ZEQ2_ROOT}/Game/Game/g_mem.c
    ${ZEQ2_ROOT}/Game/Game/g_misc.c
    ${ZEQ2_ROOT}/Game/Game/g_mover.c
    ${ZEQ2_ROOT}/Game/Game/g_session.c
    ${ZEQ2_ROOT}/Game/Game/g_spawn.c
    ${ZEQ2_ROOT}/Game/Game/g_svcmds.c
    ${ZEQ2_ROOT}/Game/Game/g_target.c
    ${ZEQ2_ROOT}/Game/Game/g_team.c
    ${ZEQ2_ROOT}/Game/Game/g_trigger.c
    ${ZEQ2_ROOT}/Game/Game/g_utils.c
    ${ZEQ2_ROOT}/Game/Game/g_weapon.c
    ${ZEQ2_ROOT}/Game/Game/g_usermissile.c
    ${ZEQ2_ROOT}/Game/Game/g_userweapons.c
    ${ZEQ2_ROOT}/Game/Game/g_tiers.c
    ${ZEQ2_ROOT}/Game/Game/g_radar.c
    ${ZEQ2_ROOT}/Game/Game/g_weapPhysParser.c
    ${ZEQ2_ROOT}/Game/Game/g_weapPhysScanner.c
    ${ZEQ2_ROOT}/Game/Game/g_weapPhysAttributes.c
    ${ZEQ2_ROOT}/Game/Game/g_syscalls.c)

set(UI_SOURCES
    ${ZEQ2_ROOT}/Game/UI/ui_main.c
    ${ZEQ2_ROOT}/Game/Game/bg_misc.c
    ${ZEQ2_ROOT}/Game/Game/bg_lib.c
    ${ZEQ2_ROOT}/Game/UI/ui_atoms.c
    ${ZEQ2_ROOT}/Game/UI/ui_confirm.c
    ${ZEQ2_ROOT}/Game/UI/ui_connect.c
    ${ZEQ2_ROOT}/Game/UI/ui_controls2.c
    ${ZEQ2_ROOT}/Game/UI/ui_credits.c
    ${ZEQ2_ROOT}/Game/UI/ui_gameinfo.c
    ${ZEQ2_ROOT}/Game/UI/ui_ingame.c
    ${ZEQ2_ROOT}/Game/UI/ui_menu.c
    ${ZEQ2_ROOT}/Game/UI/ui_mfield.c
    ${ZEQ2_ROOT}/Game/UI/ui_options.c
    ${ZEQ2_ROOT}/Game/UI/ui_playermodel.c
    ${ZEQ2_ROOT}/Game/UI/ui_players.c
    ${ZEQ2_ROOT}/Game/UI/ui_preferences.c
    ${ZEQ2_ROOT}/Game/UI/ui_qmenu.c
    ${ZEQ2_ROOT}/Game/UI/ui_serverinfo.c
    ${ZEQ2_ROOT}/Game/UI/ui_servers2.c
    ${ZEQ2_ROOT}/Game/UI/ui_shared.c
    ${ZEQ2_ROOT}/Game/UI/ui_startserver.c
    ${ZEQ2_ROOT}/Game/UI/ui_system.c
    ${ZEQ2_ROOT}/Game/UI/ui_camera.c
    ${ZEQ2_ROOT}/Game/UI/ui_team.c
    ${ZEQ2_ROOT}/Game/UI/ui_syscalls.c)

function(add_zeq2_module target module_name definition)
    target_include_directories(${target} PRIVATE
        ${ZEQ2_ROOT}/Game/CGame
        ${ZEQ2_ROOT}/Game/Game
        ${ZEQ2_ROOT}/Game/UI
        ${ZEQ2_ROOT}/Shared
        ${SDL2_DIR}/include)
    target_compile_definitions(${target} PRIVATE ${definition} ARCH_STRING="${ZEQ2_ARCH}")
    set_target_properties(${target} PROPERTIES
        OUTPUT_NAME "${module_name}${ZEQ2_ARCH}"
        PREFIX "lib"
        SUFFIX ".so"
        LIBRARY_OUTPUT_DIRECTORY "${CMAKE_LIBRARY_OUTPUT_DIRECTORY}")
    # Game modules resolve the engine's shared helpers (COM_Parse, Q_stricmp,
    # vector math, ...) from libzeq2.so exactly like the desktop QVM/DLL does.
    target_link_libraries(${target} zeq2 m)
endfunction()

add_library(cgame SHARED ${CGAME_SOURCES})
add_zeq2_module(cgame cgame CGAME)
add_library(qagame SHARED ${GAME_SOURCES})
add_zeq2_module(qagame game GAME)
add_library(ui SHARED ${UI_SOURCES})
add_zeq2_module(ui ui UI)
