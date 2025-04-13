code
proc Options_Event 4 0
ADDRFP4 4
INDIRI4
CNSTI4 3
EQI4 $76
ADDRGP4 $75
JUMPV
LABELV $76
ADDRLP4 0
ADDRFP4 0
INDIRP4
CNSTI4 8
ADDP4
INDIRI4
ASGNI4
ADDRLP4 0
INDIRI4
CNSTI4 14
EQI4 $81
ADDRGP4 $78
JUMPV
LABELV $81
ADDRGP4 UI_PopMenu
CALLV
pop
LABELV $78
LABELV $79
LABELV $75
endproc Options_Event 4 0
export SystemConfig_Cache
proc SystemConfig_Cache 0 4
ADDRGP4 $83
ARGP4
ADDRGP4 trap_R_RegisterShaderNoMip
CALLI4
pop
ADDRGP4 $84
ARGP4
ADDRGP4 trap_R_RegisterShaderNoMip
CALLI4
pop
ADDRGP4 $85
ARGP4
ADDRGP4 trap_R_RegisterShaderNoMip
CALLI4
pop
ADDRGP4 $86
ARGP4
ADDRGP4 trap_R_RegisterShaderNoMip
CALLI4
pop
LABELV $82
endproc SystemConfig_Cache 0 4
export Options_MenuInit
proc Options_MenuInit 3088 12
ADDRGP4 s_options
ARGP4
CNSTI4 0
ARGI4
CNSTU4 1040
ARGU4
ADDRGP4 memset
CALLP4
pop
ADDRGP4 SystemConfig_Cache
CALLV
pop
ADDRGP4 s_options+404
CNSTI4 1
ASGNI4
ADDRLP4 4
ARGP4
ADDRGP4 trap_GetClientState
CALLV
pop
ADDRLP4 4
INDIRI4
CNSTI4 4
LTI4 $89
ADDRGP4 s_options+408
CNSTI4 0
ASGNI4
ADDRGP4 $90
JUMPV
LABELV $89
ADDRGP4 s_options+408
CNSTI4 1
ASGNI4
LABELV $90
ADDRGP4 s_options+416
CNSTI4 10
ASGNI4
ADDRGP4 s_options+416+44
CNSTU4 8
ASGNU4
ADDRGP4 s_options+416+12
CNSTI4 320
ASGNI4
ADDRGP4 s_options+416+16
CNSTI4 16
ASGNI4
ADDRGP4 s_options+416+60
ADDRGP4 $102
ASGNP4
ADDRGP4 s_options+416+68
ADDRGP4 color_white
ASGNP4
ADDRGP4 s_options+416+64
CNSTI4 2049
ASGNI4
ADDRGP4 s_options+488
CNSTI4 6
ASGNI4
ADDRGP4 s_options+488+4
ADDRGP4 $83
ASGNP4
ADDRGP4 s_options+488+44
CNSTU4 16384
ASGNU4
ADDRGP4 s_options+488+12
CNSTI4 8
ASGNI4
ADDRGP4 s_options+488+16
CNSTI4 76
ASGNI4
ADDRGP4 s_options+488+76
CNSTI4 256
ASGNI4
ADDRGP4 s_options+488+80
CNSTI4 334
ASGNI4
ADDRGP4 s_options+576
CNSTI4 6
ASGNI4
ADDRGP4 s_options+576+4
ADDRGP4 $84
ASGNP4
ADDRGP4 s_options+576+44
CNSTU4 16384
ASGNU4
ADDRGP4 s_options+576+12
CNSTI4 376
ASGNI4
ADDRGP4 s_options+576+16
CNSTI4 76
ASGNI4
ADDRGP4 s_options+576+76
CNSTI4 256
ASGNI4
ADDRGP4 s_options+576+80
CNSTI4 334
ASGNI4
ADDRLP4 0
CNSTI4 168
ASGNI4
ADDRGP4 s_options+664
CNSTI4 9
ASGNI4
ADDRGP4 s_options+664+44
CNSTU4 264
ASGNU4
ADDRGP4 s_options+664+48
ADDRGP4 Options_Event
ASGNP4
ADDRGP4 s_options+664+8
CNSTI4 10
ASGNI4
ADDRGP4 s_options+664+12
CNSTI4 320
ASGNI4
ADDRGP4 s_options+664+16
ADDRLP4 0
INDIRI4
ASGNI4
ADDRGP4 s_options+664+60
ADDRGP4 $146
ASGNP4
ADDRGP4 s_options+664+68
ADDRGP4 color_white
ASGNP4
ADDRGP4 s_options+664+64
CNSTI4 2049
ASGNI4
ADDRLP4 0
ADDRLP4 0
INDIRI4
CNSTI4 34
ADDI4
ASGNI4
ADDRGP4 s_options+736
CNSTI4 9
ASGNI4
ADDRGP4 s_options+736+44
CNSTU4 264
ASGNU4
ADDRGP4 s_options+736+48
ADDRGP4 Options_Event
ASGNP4
ADDRGP4 s_options+736+8
CNSTI4 11
ASGNI4
ADDRGP4 s_options+736+12
CNSTI4 320
ASGNI4
ADDRGP4 s_options+736+16
ADDRLP4 0
INDIRI4
ASGNI4
ADDRGP4 s_options+736+60
ADDRGP4 $164
ASGNP4
ADDRGP4 s_options+736+68
ADDRGP4 color_white
ASGNP4
ADDRGP4 s_options+736+64
CNSTI4 2049
ASGNI4
ADDRLP4 0
ADDRLP4 0
INDIRI4
CNSTI4 34
ADDI4
ASGNI4
ADDRGP4 s_options+808
CNSTI4 9
ASGNI4
ADDRGP4 s_options+808+44
CNSTU4 264
ASGNU4
ADDRGP4 s_options+808+48
ADDRGP4 Options_Event
ASGNP4
ADDRGP4 s_options+808+8
CNSTI4 12
ASGNI4
ADDRGP4 s_options+808+12
CNSTI4 320
ASGNI4
ADDRGP4 s_options+808+16
ADDRLP4 0
INDIRI4
ASGNI4
ADDRGP4 s_options+808+60
ADDRGP4 $182
ASGNP4
ADDRGP4 s_options+808+68
ADDRGP4 color_white
ASGNP4
ADDRGP4 s_options+808+64
CNSTI4 2049
ASGNI4
ADDRLP4 0
ADDRLP4 0
INDIRI4
CNSTI4 34
ADDI4
ASGNI4
ADDRGP4 s_options+880
CNSTI4 9
ASGNI4
ADDRGP4 s_options+880+44
CNSTU4 264
ASGNU4
ADDRGP4 s_options+880+48
ADDRGP4 Options_Event
ASGNP4
ADDRGP4 s_options+880+8
CNSTI4 13
ASGNI4
ADDRGP4 s_options+880+12
CNSTI4 320
ASGNI4
ADDRGP4 s_options+880+16
ADDRLP4 0
INDIRI4
ASGNI4
ADDRGP4 s_options+880+60
ADDRGP4 $200
ASGNP4
ADDRGP4 s_options+880+68
ADDRGP4 color_white
ASGNP4
ADDRGP4 s_options+880+64
CNSTI4 2049
ASGNI4
ADDRGP4 s_options+952
CNSTI4 6
ASGNI4
ADDRGP4 s_options+952+4
ADDRGP4 $85
ASGNP4
ADDRGP4 s_options+952+44
CNSTU4 260
ASGNU4
ADDRGP4 s_options+952+48
ADDRGP4 Options_Event
ASGNP4
ADDRGP4 s_options+952+8
CNSTI4 14
ASGNI4
ADDRGP4 s_options+952+12
CNSTI4 0
ASGNI4
ADDRGP4 s_options+952+16
CNSTI4 416
ASGNI4
ADDRGP4 s_options+952+76
CNSTI4 128
ASGNI4
ADDRGP4 s_options+952+80
CNSTI4 64
ASGNI4
ADDRGP4 s_options+952+60
ADDRGP4 $86
ASGNP4
ADDRGP4 s_options
ARGP4
ADDRGP4 s_options+664
ARGP4
ADDRGP4 Menu_AddItem
CALLV
pop
ADDRGP4 s_options
ARGP4
ADDRGP4 s_options+736
ARGP4
ADDRGP4 Menu_AddItem
CALLV
pop
ADDRGP4 s_options
ARGP4
ADDRGP4 s_options+808
ARGP4
ADDRGP4 Menu_AddItem
CALLV
pop
ADDRGP4 s_options
ARGP4
ADDRGP4 s_options+880
ARGP4
ADDRGP4 Menu_AddItem
CALLV
pop
ADDRGP4 s_options
ARGP4
ADDRGP4 s_options+952
ARGP4
ADDRGP4 Menu_AddItem
CALLV
pop
LABELV $87
endproc Options_MenuInit 3088 12
export UI_SystemConfigMenu
proc UI_SystemConfigMenu 0 4
ADDRGP4 uis+20
CNSTI4 0
ASGNI4
ADDRGP4 Options_MenuInit
CALLV
pop
ADDRGP4 s_options
ARGP4
ADDRGP4 UI_PushMenu
CALLV
pop
LABELV $229
endproc UI_SystemConfigMenu 0 4
bss
align 4
LABELV s_options
skip 1040
import UI_InitGameinfo
import UI_GetNumArenas
import UI_GetSpecialArenaInfo
import UI_GetArenaInfoByMap
import UI_GetArenaInfoByNumber
import UI_TeamOrdersMenu_Cache
import UI_TeamOrdersMenu_f
import UI_TeamOrdersMenu
import trap_MemoryRemaining
import trap_LAN_GetPingInfo
import trap_LAN_GetPing
import trap_LAN_ClearPing
import trap_LAN_ServerStatus
import trap_LAN_GetPingQueueCount
import trap_LAN_GetServerInfo
import trap_LAN_GetServerAddressString
import trap_LAN_GetServerCount
import trap_GetConfigString
import trap_GetGlconfig
import trap_GetClientState
import trap_GetClipboardData
import trap_Key_SetCatcher
import trap_Key_GetCatcher
import trap_Key_ClearStates
import trap_Key_SetOverstrikeMode
import trap_Key_GetOverstrikeMode
import trap_Key_IsDown
import trap_Key_SetBinding
import trap_Key_GetBindingBuf
import trap_Key_KeynumToStringBuf
import trap_S_RegisterSound
import trap_S_StartLocalSound
import trap_CM_LerpTag
import trap_UpdateScreen
import trap_R_DrawStretchPic
import trap_R_SetColor
import trap_R_RenderScene
import trap_R_AddLightToScene
import trap_R_AddPolyToScene
import trap_R_AddRefEntityToScene
import trap_R_ClearScene
import trap_R_RegisterShaderNoMip
import trap_R_RegisterSkin
import trap_R_RegisterModel
import trap_FS_Seek
import trap_FS_GetFileList
import trap_FS_FCloseFile
import trap_FS_Write
import trap_FS_Read
import trap_FS_FOpenFile
import trap_Cmd_ExecuteText
import trap_Argv
import trap_Argc
import trap_Cvar_InfoStringBuffer
import trap_Cvar_Create
import trap_Cvar_Reset
import trap_Cvar_SetValue
import trap_Cvar_VariableStringBuffer
import trap_Cvar_VariableValue
import trap_Cvar_Set
import trap_Cvar_Update
import trap_Cvar_Register
import trap_Milliseconds
import trap_Error
import trap_Print
import uis
import m_entersound
import UI_StartDemoLoop
import UI_DrawBackPic
import UI_MenuLogo
import UI_MenuScene
import UI_Cvar_VariableString
import UI_Argv
import UI_ForceMenuOff
import UI_PopMenu
import UI_PushMenu
import UI_SetActiveMenu
import UI_IsFullscreen
import UI_DrawTextBox
import UI_AdjustFrom640
import UI_CursorInRect
import UI_DrawChar
import UI_DrawString
import UI_DrawStrlen
import UI_ProportionalStringWidth
import UI_DrawProportionalString_AutoWrapped
import UI_DrawProportionalString
import UI_ProportionalSizeScale
import UI_DrawBannerString
import UI_LerpColor
import UI_SetColor
import UI_UpdateScreen
import UI_DrawRect
import UI_FillRect
import UI_DrawHandlePic
import UI_DrawNamedPic
import UI_ClampCvar
import UI_ConsoleCommand
import UI_Refresh
import UI_MouseEvent
import UI_KeyEvent
import UI_Shutdown
import UI_Init
import UI_RegisterClientModelname
import UI_PlayerInfo_SetInfo
import UI_PlayerInfo_SetModel
import UI_DrawPlayer
import SystemSettings_Cache
import UI_SystemSettingsMenu
import ServerInfo_Cache
import UI_ServerInfoMenu
import StartServer_Cache
import UI_StartServerMenu
import ArenaServers_Cache
import UI_ArenaServersMenu
import SpecifyServer_Cache
import UI_SpecifyServerMenu
import SpecifyLeague_Cache
import UI_SpecifyLeagueMenu
import Preferences_Cache
import UI_PreferencesMenu
import PlayerSettings_Cache
import UI_PlayerSettingsMenu
import PlayerModel_Cache
import UI_PlayerModelMenu
import Controls_Cache
import UI_ControlsMenu
import Camera_Cache
import UI_CameraMenu
import UI_DrawConnectScreen
import TeamMain_Cache
import UI_TeamMainMenu
import UI_SetupMenu
import UI_SetupMenu_Cache
import UI_Message
import UI_ConfirmMenu_Style
import UI_ConfirmMenu
import ConfirmMenu_Cache
import UI_InGameMenu
import InGame_Cache
import UI_MusicMenu_Cache
import UI_MusicMenu
import UI_CreditMenu
import UI_UpdateCvars
import UI_RegisterCvars
import UI_MainMenu
import MainMenu_Cache
import MenuField_Key
import MenuField_Draw
import MenuField_Init
import MField_Draw
import MField_CharEvent
import MField_KeyDownEvent
import MField_Clear
import trap_S_StartBackgroundTrack
import trap_S_StopBackgroundTrack
import ui_medalSounds
import ui_medalPicNames
import ui_medalNames
import text_color_highlight
import text_color_normal
import text_color_disabled
import listbar_color
import list_color
import name_color
import color_dim
import color_silver
import color_red
import color_orange
import color_white
import color_blue
import color_yellow
import color_black
import menu_dim_color
import menu_black_color
import menu_red_color
import menu_highlight_color
import menu_dark_color
import menu_grayed_color
import menu_text_color
import menu_exit_sound
import menu_null_sound
import menu_buzz_sound
import menu_out_sound
import menu_move_sound
import menu_in_sound
import ScrollList_Key
import ScrollList_Draw
import Bitmap_Draw
import Bitmap_Init
import Menu_DefaultKey
import Menu_SetCursorToItem
import Menu_SetCursor
import Menu_ActivateItem
import Menu_ItemAtCursor
import Menu_Draw
import Menu_Side
import Menu_Frame
import Menu_Common
import Menu_AdjustCursor
import Menu_AddItem
import Menu_Focus
import Menu_Cache
import s_mastermusicvolume
import ui_server16
import ui_server15
import ui_server14
import ui_server13
import ui_server12
import ui_server11
import ui_server10
import ui_server9
import ui_server8
import ui_server7
import ui_server6
import ui_server5
import ui_server4
import ui_server3
import ui_server2
import ui_server1
import ui_marks
import ui_drawCrosshairNames
import ui_drawCrosshair
import ui_brassTime
import ui_browserShowEmpty
import ui_browserShowFull
import ui_browserSortKey
import ui_browserGameType
import ui_browserMaster
import ui_arenasFile
import ui_ffa_breakLimitRate
import ui_ffa_powerlevelMaximum
import ui_ffa_powerlevel
import ui_ffa_timelimit
import ui_ffa_fraglimit
import BG_IntMergeBits
import BG_IntHiBits
import BG_IntLoBits
import BG_PlayerStateToEntityState
import BG_TouchJumpPad
import BG_AddPredictableEventToPlayerstate
import BG_EvaluateWeaponChargeLevel
import BG_EvaluateTrajectoryDelta
import BG_EvaluateTrajectory
import Pmove
import PM_UpdateViewAngles
import Com_Printf
import Com_Error
import Info_NextPair
import Info_Validate
import Info_SetValueForKey_Big
import Info_SetValueForKey
import Info_RemoveKey_Big
import Info_RemoveKey
import Info_ValueForKey
import Com_TruncateLongString
import va
import Q_CountChar
import Q_CleanStr
import Q_PrintStrlen
import Q_strcat
import Q_strncpyz
import Q_stristr
import Q_strupr
import Q_strlwr
import Q_stricmpn
import Q_strncmp
import Q_stricmp
import Q_isintegral
import Q_isanumber
import Q_isalpha
import Q_isupper
import Q_islower
import Q_isprint
import Com_RandomBytes
import Com_SkipCharset
import Com_SkipTokens
import Com_sprintf
import Com_HexStrToInt
import Parse3DMatrix
import Parse2DMatrix
import Parse1DMatrix
import SkipRestOfLine
import SkipBracedSection
import COM_MatchToken
import COM_ParseWarning
import COM_ParseError
import COM_Compress
import COM_ParseExt
import COM_Parse
import COM_GetCurrentParseLine
import COM_BeginParseSession
import COM_DefaultExtension
import COM_CompareExtension
import COM_StripExtension
import COM_GetExtension
import COM_SkipPath
import Com_Clamp
import hack_asin
import hack_acos
import Q_Sign
import DistancePointToLine
import ProjectPointOnLine
import VectorPieceWiseMultiply
import VectorPllComponent
import Q_hypot
import Distance_2D
import Q_angle2D
import PointsSameSide_2D
import DotProduct_2D
import Det_2D
import DistancePointLine
import QuatToAngles
import QuatMul
import QuatToVector
import QuatToAxis
import AnglesToQuat
import PerpendicularVector
import AngleVectors
import MatrixMultiply
import MakeNormalVectors
import RotateAroundDirection
import RotatePointAroundVector
import ProjectPointOnPlane
import PlaneFromPoints
import AngleDelta
import AngleNormalize180
import AngleNormalize360
import AnglesSubtract
import AngleSubtract
import LerpAngle
import AngleMod
import BoundsIntersectPoint
import BoundsIntersectSphere
import BoundsIntersect
import BoxOnPlaneSide
import SetPlaneSignbits
import AxisCopy
import AxisClear
import AnglesToAxis
import vectoangles
import Q_crandom
import Q_random
import Q_rand
import Q_acos
import Q_log2
import VectorRotate
import VectorNormalize2
import VectorNormalize
import CrossProduct
import VectorInverse
import VectorNormalizeFast
import DistanceSquared
import Distance
import VectorLengthSquared
import VectorLength
import VectorCompare
import AddPointToBounds
import ClearBounds
import RadiusFromBounds
import NormalizeColor
import ColorBytes4
import ColorBytes3
import _VectorMA
import _Vector4Scale
import _VectorScale
import _VectorCopy
import _VectorAdd
import _VectorSubtract
import _DotProduct
import ByteToDir
import DirToByte
import ClampShort
import ClampChar
import Q_rsqrt
import Q_fabs
import Q_isnan
import axisDefault
import vec3_origin
import g_color_table
import Q_IsColorString
import colorDkGrey
import colorMdGrey
import colorLtGrey
import colorWhite
import colorCyan
import colorMagenta
import colorYellow
import colorBlue
import colorGreen
import colorRed
import colorBlack
import bytedirs
import Hunk_AllocDebug
import FloatSwap
import LongSwap
import ShortSwap
import CopyLongSwap
import CopyShortSwap
import acos
import fabs
import abs
import tan
import atan2
import cos
import sin
import sqrt
import floor
import ceil
import memcpy
import memset
import memmove
import sscanf
import Q_vsnprintf
import strtol
import _atoi
import atoi
import strtod
import _atof
import atof
import toupper
import tolower
import strncpy
import strstr
import strrchr
import strchr
import strcmp
import strcpy
import strcat
import strlen
import rand
import srand
import qsort
lit
align 1
LABELV $200
byte 1 78
byte 1 69
byte 1 84
byte 1 87
byte 1 79
byte 1 82
byte 1 75
byte 1 0
align 1
LABELV $182
byte 1 83
byte 1 79
byte 1 85
byte 1 78
byte 1 68
byte 1 0
align 1
LABELV $164
byte 1 68
byte 1 73
byte 1 83
byte 1 80
byte 1 76
byte 1 65
byte 1 89
byte 1 0
align 1
LABELV $146
byte 1 71
byte 1 82
byte 1 65
byte 1 80
byte 1 72
byte 1 73
byte 1 67
byte 1 83
byte 1 0
align 1
LABELV $102
byte 1 83
byte 1 89
byte 1 83
byte 1 84
byte 1 69
byte 1 77
byte 1 32
byte 1 83
byte 1 69
byte 1 84
byte 1 85
byte 1 80
byte 1 0
align 1
LABELV $86
byte 1 105
byte 1 110
byte 1 116
byte 1 101
byte 1 114
byte 1 102
byte 1 97
byte 1 99
byte 1 101
byte 1 47
byte 1 97
byte 1 114
byte 1 116
byte 1 47
byte 1 98
byte 1 97
byte 1 99
byte 1 107
byte 1 95
byte 1 49
byte 1 0
align 1
LABELV $85
byte 1 105
byte 1 110
byte 1 116
byte 1 101
byte 1 114
byte 1 102
byte 1 97
byte 1 99
byte 1 101
byte 1 47
byte 1 97
byte 1 114
byte 1 116
byte 1 47
byte 1 98
byte 1 97
byte 1 99
byte 1 107
byte 1 95
byte 1 48
byte 1 0
align 1
LABELV $84
byte 1 105
byte 1 110
byte 1 116
byte 1 101
byte 1 114
byte 1 102
byte 1 97
byte 1 99
byte 1 101
byte 1 47
byte 1 97
byte 1 114
byte 1 116
byte 1 47
byte 1 102
byte 1 114
byte 1 97
byte 1 109
byte 1 101
byte 1 49
byte 1 95
byte 1 114
byte 1 0
align 1
LABELV $83
byte 1 105
byte 1 110
byte 1 116
byte 1 101
byte 1 114
byte 1 102
byte 1 97
byte 1 99
byte 1 101
byte 1 47
byte 1 97
byte 1 114
byte 1 116
byte 1 47
byte 1 102
byte 1 114
byte 1 97
byte 1 109
byte 1 101
byte 1 50
byte 1 95
byte 1 108
byte 1 0
