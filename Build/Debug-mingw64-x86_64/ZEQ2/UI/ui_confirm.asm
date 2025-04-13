code
proc ConfirmMenu_Event 4 4
ADDRFP4 4
INDIRI4
CNSTI4 3
EQI4 $76
ADDRGP4 $75
JUMPV
LABELV $76
ADDRGP4 UI_PopMenu
CALLV
pop
ADDRFP4 0
INDIRP4
CNSTI4 8
ADDP4
INDIRI4
CNSTI4 10
NEI4 $78
ADDRLP4 0
CNSTI4 0
ASGNI4
ADDRGP4 $79
JUMPV
LABELV $78
ADDRLP4 0
CNSTI4 1
ASGNI4
LABELV $79
ADDRGP4 s_confirm+572
INDIRP4
CVPU4 4
CNSTU4 0
EQU4 $80
ADDRLP4 0
INDIRI4
ARGI4
ADDRGP4 s_confirm+572
INDIRP4
CALLV
pop
LABELV $80
LABELV $75
endproc ConfirmMenu_Event 4 4
proc ConfirmMenu_Key 32 8
ADDRFP4 0
ADDRFP4 0
INDIRI4
ASGNI4
ADDRLP4 4
CNSTI4 110
ASGNI4
ADDRFP4 0
INDIRI4
ADDRLP4 4
INDIRI4
EQI4 $88
ADDRFP4 0
INDIRI4
ADDRLP4 4
INDIRI4
GTI4 $93
LABELV $92
ADDRLP4 12
CNSTI4 78
ASGNI4
ADDRFP4 0
INDIRI4
ADDRLP4 12
INDIRI4
EQI4 $88
ADDRFP4 0
INDIRI4
ADDRLP4 12
INDIRI4
LTI4 $85
LABELV $94
ADDRFP4 0
INDIRI4
CNSTI4 89
EQI4 $90
ADDRGP4 $85
JUMPV
LABELV $93
ADDRFP4 0
INDIRI4
CNSTI4 134
EQI4 $87
ADDRLP4 20
CNSTI4 135
ASGNI4
ADDRFP4 0
INDIRI4
ADDRLP4 20
INDIRI4
EQI4 $87
ADDRFP4 0
INDIRI4
ADDRLP4 20
INDIRI4
GTI4 $96
LABELV $95
ADDRFP4 0
INDIRI4
CNSTI4 121
EQI4 $90
ADDRGP4 $85
JUMPV
LABELV $96
ADDRFP4 0
INDIRI4
CNSTI4 163
EQI4 $87
ADDRFP4 0
INDIRI4
CNSTI4 165
EQI4 $87
ADDRGP4 $85
JUMPV
LABELV $87
ADDRFP4 0
CNSTI4 9
ASGNI4
ADDRGP4 $86
JUMPV
LABELV $88
ADDRGP4 s_confirm+416
ARGP4
CNSTI4 3
ARGI4
ADDRGP4 ConfirmMenu_Event
CALLV
pop
ADDRGP4 $86
JUMPV
LABELV $90
ADDRGP4 s_confirm+488
ARGP4
CNSTI4 3
ARGI4
ADDRGP4 ConfirmMenu_Event
CALLV
pop
LABELV $85
LABELV $86
ADDRGP4 s_confirm
ARGP4
ADDRFP4 0
INDIRI4
ARGI4
ADDRLP4 28
ADDRGP4 Menu_DefaultKey
CALLI4
ASGNI4
ADDRLP4 28
INDIRI4
RETI4
LABELV $84
endproc ConfirmMenu_Key 32 8
proc MessageMenu_Draw 8 20
CNSTF4 1124990976
ARGF4
CNSTF4 1122762752
ARGF4
CNSTF4 1135837184
ARGF4
CNSTF4 1132462080
ARGF4
ADDRGP4 $98
ARGP4
ADDRGP4 UI_DrawNamedPic
CALLV
pop
ADDRLP4 4
CNSTI4 188
ASGNI4
ADDRLP4 0
CNSTI4 0
ASGNI4
ADDRGP4 $102
JUMPV
LABELV $99
CNSTI4 320
ARGI4
ADDRLP4 4
INDIRI4
ARGI4
ADDRLP4 0
INDIRI4
CNSTI4 2
LSHI4
ADDRGP4 s_confirm+580
INDIRP4
ADDP4
INDIRP4
ARGP4
ADDRGP4 s_confirm+576
INDIRI4
ARGI4
ADDRGP4 color_red
ARGP4
ADDRGP4 UI_DrawProportionalString
CALLV
pop
ADDRLP4 4
ADDRLP4 4
INDIRI4
CNSTI4 18
ADDI4
ASGNI4
LABELV $100
ADDRLP4 0
ADDRLP4 0
INDIRI4
CNSTI4 1
ADDI4
ASGNI4
LABELV $102
ADDRLP4 0
INDIRI4
CNSTI4 2
LSHI4
ADDRGP4 s_confirm+580
INDIRP4
ADDP4
INDIRP4
CVPU4 4
CNSTU4 0
NEU4 $99
ADDRGP4 s_confirm
ARGP4
ADDRGP4 Menu_Draw
CALLV
pop
ADDRGP4 s_confirm+568
INDIRP4
CVPU4 4
CNSTU4 0
EQU4 $106
ADDRGP4 s_confirm+568
INDIRP4
CALLV
pop
LABELV $106
LABELV $97
endproc MessageMenu_Draw 8 20
proc ConfirmMenu_Draw 0 20
ADDRGP4 uis+20
CNSTI4 0
ASGNI4
CNSTF4 1124990976
ARGF4
CNSTF4 1122762752
ARGF4
CNSTF4 1135837184
ARGF4
CNSTF4 1132462080
ARGF4
ADDRGP4 $98
ARGP4
ADDRGP4 UI_DrawNamedPic
CALLV
pop
CNSTI4 320
ARGI4
CNSTI4 204
ARGI4
ADDRGP4 s_confirm+564
INDIRP4
ARGP4
CNSTI4 10241
ARGI4
ADDRGP4 color_white
ARGP4
ADDRGP4 UI_DrawProportionalString
CALLV
pop
ADDRGP4 s_confirm+560
INDIRI4
ARGI4
CNSTI4 265
ARGI4
ADDRGP4 $114
ARGP4
CNSTI4 10240
ARGI4
ADDRGP4 color_white
ARGP4
ADDRGP4 UI_DrawProportionalString
CALLV
pop
ADDRGP4 s_confirm
ARGP4
ADDRGP4 Menu_Draw
CALLV
pop
ADDRGP4 s_confirm+568
INDIRP4
CVPU4 4
CNSTU4 0
EQU4 $115
ADDRGP4 s_confirm+568
INDIRP4
CALLV
pop
LABELV $115
LABELV $110
endproc ConfirmMenu_Draw 0 20
export ConfirmMenu_Cache
proc ConfirmMenu_Cache 0 4
ADDRGP4 $98
ARGP4
ADDRGP4 trap_R_RegisterShaderNoMip
CALLI4
pop
LABELV $119
endproc ConfirmMenu_Cache 0 4
export UI_ConfirmMenu_Style
proc UI_ConfirmMenu_Style 3124 12
ADDRGP4 uis+20
CNSTI4 0
ASGNI4
ADDRGP4 s_confirm
ARGP4
CNSTI4 0
ARGI4
CNSTU4 584
ARGU4
ADDRGP4 memset
CALLP4
pop
ADDRGP4 ConfirmMenu_Cache
CALLV
pop
ADDRGP4 $122
ARGP4
ADDRLP4 3108
ADDRGP4 UI_ProportionalStringWidth
CALLI4
ASGNI4
ADDRLP4 3092
ADDRLP4 3108
INDIRI4
ASGNI4
ADDRGP4 $123
ARGP4
ADDRLP4 3112
ADDRGP4 UI_ProportionalStringWidth
CALLI4
ASGNI4
ADDRLP4 3096
ADDRLP4 3112
INDIRI4
CNSTI4 3
ADDI4
ASGNI4
ADDRGP4 $114
ARGP4
ADDRLP4 3116
ADDRGP4 UI_ProportionalStringWidth
CALLI4
ASGNI4
ADDRLP4 3100
ADDRLP4 3116
INDIRI4
CNSTI4 3
ADDI4
ASGNI4
ADDRLP4 0
CNSTI4 320
ADDRLP4 3092
INDIRI4
CNSTI4 2
DIVI4
SUBI4
ASGNI4
ADDRLP4 4
ADDRLP4 0
INDIRI4
ADDRLP4 3096
INDIRI4
ADDI4
ASGNI4
ADDRLP4 3104
ADDRLP4 4
INDIRI4
ADDRLP4 3100
INDIRI4
ADDI4
ASGNI4
ADDRGP4 s_confirm+560
ADDRLP4 4
INDIRI4
ASGNI4
ADDRGP4 s_confirm+564
ADDRFP4 0
INDIRP4
ASGNP4
ADDRGP4 s_confirm+568
ADDRFP4 8
INDIRP4
ASGNP4
ADDRGP4 s_confirm+572
ADDRFP4 12
INDIRP4
ASGNP4
ADDRGP4 s_confirm+576
ADDRFP4 4
INDIRI4
ASGNI4
ADDRGP4 s_confirm+396
ADDRGP4 ConfirmMenu_Draw
ASGNP4
ADDRGP4 s_confirm+400
ADDRGP4 ConfirmMenu_Key
ASGNP4
ADDRGP4 s_confirm+404
CNSTI4 1
ASGNI4
ADDRLP4 8
ARGP4
ADDRGP4 trap_GetClientState
CALLV
pop
ADDRLP4 8
INDIRI4
CNSTI4 4
LTI4 $132
ADDRGP4 s_confirm+408
CNSTI4 0
ASGNI4
ADDRGP4 $133
JUMPV
LABELV $132
ADDRGP4 s_confirm+408
CNSTI4 1
ASGNI4
LABELV $133
ADDRGP4 s_confirm+488
CNSTI4 9
ASGNI4
ADDRGP4 s_confirm+488+44
CNSTU4 260
ASGNU4
ADDRGP4 s_confirm+488+48
ADDRGP4 ConfirmMenu_Event
ASGNP4
ADDRGP4 s_confirm+488+8
CNSTI4 11
ASGNI4
ADDRGP4 s_confirm+488+12
ADDRLP4 0
INDIRI4
ASGNI4
ADDRGP4 s_confirm+488+16
CNSTI4 264
ASGNI4
ADDRGP4 s_confirm+488+60
ADDRGP4 $123
ASGNP4
ADDRGP4 s_confirm+488+68
ADDRGP4 color_white
ASGNP4
ADDRGP4 s_confirm+488+64
CNSTI4 2048
ASGNI4
ADDRGP4 s_confirm+416
CNSTI4 9
ASGNI4
ADDRGP4 s_confirm+416+44
CNSTU4 260
ASGNU4
ADDRGP4 s_confirm+416+48
ADDRGP4 ConfirmMenu_Event
ASGNP4
ADDRGP4 s_confirm+416+8
CNSTI4 10
ASGNI4
ADDRGP4 s_confirm+416+12
ADDRLP4 3104
INDIRI4
ASGNI4
ADDRGP4 s_confirm+416+16
CNSTI4 264
ASGNI4
ADDRGP4 s_confirm+416+60
ADDRGP4 $166
ASGNP4
ADDRGP4 s_confirm+416+68
ADDRGP4 color_white
ASGNP4
ADDRGP4 s_confirm+416+64
CNSTI4 2048
ASGNI4
ADDRGP4 s_confirm
ARGP4
ADDRGP4 s_confirm+488
ARGP4
ADDRGP4 Menu_AddItem
CALLV
pop
ADDRGP4 s_confirm
ARGP4
ADDRGP4 s_confirm+416
ARGP4
ADDRGP4 Menu_AddItem
CALLV
pop
ADDRGP4 s_confirm
ARGP4
ADDRGP4 UI_PushMenu
CALLV
pop
ADDRGP4 s_confirm
ARGP4
ADDRGP4 s_confirm+416
ARGP4
ADDRGP4 Menu_SetCursorToItem
CALLV
pop
LABELV $120
endproc UI_ConfirmMenu_Style 3124 12
export UI_ConfirmMenu
proc UI_ConfirmMenu 0 16
ADDRFP4 0
INDIRP4
ARGP4
CNSTI4 8193
ARGI4
ADDRFP4 4
INDIRP4
ARGP4
ADDRFP4 8
INDIRP4
ARGP4
ADDRGP4 UI_ConfirmMenu_Style
CALLV
pop
LABELV $174
endproc UI_ConfirmMenu 0 16
export UI_Message
proc UI_Message 3096 12
ADDRGP4 s_confirm
ARGP4
CNSTI4 0
ARGI4
CNSTU4 584
ARGU4
ADDRGP4 memset
CALLP4
pop
ADDRGP4 ConfirmMenu_Cache
CALLV
pop
ADDRGP4 $176
ARGP4
ADDRLP4 3092
ADDRGP4 UI_ProportionalStringWidth
CALLI4
ASGNI4
ADDRLP4 3084
ADDRLP4 3092
INDIRI4
ASGNI4
ADDRLP4 3088
CNSTI4 320
ADDRLP4 3084
INDIRI4
CNSTI4 2
DIVI4
SUBI4
ASGNI4
ADDRGP4 s_confirm+580
ADDRFP4 0
INDIRP4
ASGNP4
ADDRGP4 s_confirm+576
CNSTI4 8209
ASGNI4
ADDRGP4 s_confirm+396
ADDRGP4 MessageMenu_Draw
ASGNP4
ADDRGP4 s_confirm+400
ADDRGP4 ConfirmMenu_Key
ASGNP4
ADDRGP4 s_confirm+404
CNSTI4 1
ASGNI4
ADDRLP4 0
ARGP4
ADDRGP4 trap_GetClientState
CALLV
pop
ADDRLP4 0
INDIRI4
CNSTI4 4
LTI4 $182
ADDRGP4 s_confirm+408
CNSTI4 0
ASGNI4
ADDRGP4 $183
JUMPV
LABELV $182
ADDRGP4 s_confirm+408
CNSTI4 1
ASGNI4
LABELV $183
ADDRGP4 s_confirm+488
CNSTI4 9
ASGNI4
ADDRGP4 s_confirm+488+44
CNSTU4 260
ASGNU4
ADDRGP4 s_confirm+488+48
ADDRGP4 ConfirmMenu_Event
ASGNP4
ADDRGP4 s_confirm+488+8
CNSTI4 11
ASGNI4
ADDRGP4 s_confirm+488+12
ADDRLP4 3088
INDIRI4
ASGNI4
ADDRGP4 s_confirm+488+16
CNSTI4 280
ASGNI4
ADDRGP4 s_confirm+488+60
ADDRGP4 $176
ASGNP4
ADDRGP4 s_confirm+488+68
ADDRGP4 color_red
ASGNP4
ADDRGP4 s_confirm+488+64
CNSTI4 0
ASGNI4
ADDRGP4 s_confirm
ARGP4
ADDRGP4 s_confirm+488
ARGP4
ADDRGP4 Menu_AddItem
CALLV
pop
ADDRGP4 s_confirm
ARGP4
ADDRGP4 UI_PushMenu
CALLV
pop
ADDRGP4 s_confirm
ARGP4
ADDRGP4 s_confirm+488
ARGP4
ADDRGP4 Menu_SetCursorToItem
CALLV
pop
LABELV $175
endproc UI_Message 3096 12
bss
align 4
LABELV s_confirm
skip 584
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
LABELV $176
byte 1 79
byte 1 75
byte 1 0
align 1
LABELV $166
byte 1 78
byte 1 79
byte 1 0
align 1
LABELV $123
byte 1 89
byte 1 69
byte 1 83
byte 1 0
align 1
LABELV $122
byte 1 89
byte 1 69
byte 1 83
byte 1 47
byte 1 78
byte 1 79
byte 1 0
align 1
LABELV $114
byte 1 47
byte 1 0
align 1
LABELV $98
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
byte 1 99
byte 1 117
byte 1 116
byte 1 95
byte 1 102
byte 1 114
byte 1 97
byte 1 109
byte 1 101
byte 1 0
