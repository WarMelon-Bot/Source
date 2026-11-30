/*
 * Android bridge for Zeq2-Lite.
 *
 * Provides the Android filesystem defaults used by Shared/files.c, the native
 * library directory used by Shared/vm.c / Engine/sys/sys_main.c and the small
 * JNI entry points used by the on-screen touch controls.
 */

#include <jni.h>
#include <stdlib.h>
#include <string.h>
#include <stdio.h>

#include <SDL.h>
#include <SDL_system.h>

#include "../../../../../Shared/q_shared.h"
#include "../../../../../Shared/qcommon.h"

/* Default location for loose, unpacked game data. */
#define ZEQ2_LOOSE_BASEPATH "/storage/emulated/0/Download/Zeq2"

/* Provided by Engine/client/cl_keys.c and Engine/client/cl_input.c. */
int Key_GetCatcher(void);
void CL_MouseEvent(int dx, int dy, int time);

/*
 * The Java Activity passes ApplicationInfo.nativeLibraryDir here as soon as
 * the native libraries have been loaded.  It is also recoverable from
 * LD_LIBRARY_PATH, which is useful for the first native calls in Sys_Main.
 */
static char nativeLibraryDir[512] = { 0 };

const char *Sys_AndroidNativeLibraryDir(void)
{
	if (!nativeLibraryDir[0]) {
		const char *env = getenv("ZEQ2_NATIVE_LIBRARY_DIR");
		if (env && *env) {
			Q_strncpyz(nativeLibraryDir, env, sizeof(nativeLibraryDir));
		}
	}

	if (!nativeLibraryDir[0]) {
		/* Runtime's class loader normally puts /data/app/<pkg>/lib/<abi>
		 * on LD_LIBRARY_PATH. */
		const char *lp = getenv("LD_LIBRARY_PATH");
		if (lp) {
			const char *p = lp;
			while (*p) {
				const char *end = strchr(p, ':');
				size_t len = end ? (size_t)(end - p) : strlen(p);
				if (len > 4 && len < sizeof(nativeLibraryDir) - 16 &&
					strstr(p, "/lib") != NULL) {
					memcpy(nativeLibraryDir, p, len);
					nativeLibraryDir[len] = '\0';
					break;
				}
				if (!end)
					break;
				p = end + 1;
			}
		}
	}

	if (!nativeLibraryDir[0])
		return "";
	return nativeLibraryDir;
}

/* Loose files take priority; an override is honoured for power users. */
const char *Sys_AndroidLooseBasePath(void)
{
	const char *env = getenv("ZEQ2_BASEPATH");
	if (env && *env)
		return env;
	return ZEQ2_LOOSE_BASEPATH;
}

/* Writable app-private external storage for config, logs and screenshots. */
const char *Sys_AndroidHomePath(void)
{
	const char *path = SDL_AndroidGetExternalStoragePath();
	if (path && *path)
		return path;
	return Sys_AndroidLooseBasePath();
}

/* Internal storage path, exposed in logs for diagnostics. */
const char *Sys_AndroidInternalPath(void)
{
	const char *path = SDL_AndroidGetInternalStoragePath();
	return path ? path : "";
}

/*
 * Called by Zeq2Activity after SDL2 has been loaded, before SDL_main starts.
 */
JNIEXPORT void JNICALL
Java_org_libsdl_app_SDLActivity_zeq2Configure(JNIEnv *env, jclass clazz,
											 jstring nativeDir, jstring externalDir)
{
	const char *dir;
	(void)clazz;

	if (nativeDir) {
		dir = (*env)->GetStringUTFChars(env, nativeDir, NULL);
		if (dir) {
			Q_strncpyz(nativeLibraryDir, dir, sizeof(nativeLibraryDir));
			setenv("ZEQ2_NATIVE_LIBRARY_DIR", nativeLibraryDir, 1);
			(*env)->ReleaseStringUTFChars(env, nativeDir, dir);
		}
	}
	if (externalDir) {
		dir = (*env)->GetStringUTFChars(env, externalDir, NULL);
		if (dir) {
			setenv("ZEQ2_EXTERNAL_STORAGE", dir, 1);
			(*env)->ReleaseStringUTFChars(env, externalDir, dir);
		}
	}
}

/*
 * Execute a console command (e.g. "+attack\n" / "-attack\n") on the engine's
 * command buffer.  This keeps the touch overlay bound to the exact same
 * commands as the desktop keyboard bindings in Game/UI/ui_controls2.c.
 */
JNIEXPORT void JNICALL
Java_org_libsdl_app_SDLActivity_zeq2Command(JNIEnv *env, jclass clazz, jstring command)
{
	const char *chars;
	char cmd[512];
	size_t len;

	(void)clazz;
	if (!command)
		return;

	chars = (*env)->GetStringUTFChars(env, command, NULL);
	if (!chars)
		return;

	len = strlen(chars);
	if (len >= sizeof(cmd) - 2)
		len = sizeof(cmd) - 2;
	memcpy(cmd, chars, len);
	cmd[len] = '\0';
	if (len == 0 || cmd[len - 1] != '\n') {
		cmd[len] = '\n';
		cmd[len + 1] = '\0';
	}
	(*env)->ReleaseStringUTFChars(env, command, chars);

	Cbuf_ExecuteText(EXEC_APPEND, cmd);
}

/* Right-hand touch drag -> engine mouse look. */
JNIEXPORT void JNICALL
Java_org_libsdl_app_SDLActivity_zeq2Look(JNIEnv *env, jclass clazz, jint dx, jint dy)
{
	(void)env;
	(void)clazz;
	CL_MouseEvent((int)dx, (int)dy, (int)SDL_GetTicks());
}

/* The overlay hides itself while the UI has the key catcher. */
JNIEXPORT jboolean JNICALL
Java_org_libsdl_app_SDLActivity_zeq2InMenu(JNIEnv *env, jclass clazz)
{
	(void)env;
	(void)clazz;
	return (Key_GetCatcher() & KEYCATCH_UI) ? JNI_TRUE : JNI_FALSE;
}
