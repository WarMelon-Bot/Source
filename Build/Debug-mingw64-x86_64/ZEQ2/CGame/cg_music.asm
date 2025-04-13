export CG_Music_Start
code
proc CG_Music_Start 0 0
ADDRGP4 CG_Music_ParsePlaylist
CALLV
pop
LABELV $89
endproc CG_Music_Start 0 0
export CG_Music_Update
proc CG_Music_Update 40 12
ADDRLP4 8
ADDRGP4 cg+138628
ASGNP4
ADDRLP4 12
ADDRGP4 cg+138596
INDIRI4
ADDRGP4 Music+21848
INDIRI4
SUBI4
ASGNI4
ADDRLP4 0
ADDRLP4 8
INDIRP4
CNSTI4 292
ADDP4
INDIRI4
ASGNI4
ADDRLP4 0
INDIRI4
CNSTI4 16384
BANDI4
CNSTI4 0
EQI4 $95
ADDRLP4 16
CNSTI4 4
ASGNI4
ADDRGP4 $96
JUMPV
LABELV $95
ADDRLP4 16
CNSTI4 0
ASGNI4
LABELV $96
ADDRLP4 4
ADDRLP4 16
INDIRI4
ASGNI4
ADDRLP4 0
INDIRI4
CNSTI4 8192
BANDI4
CNSTI4 0
EQI4 $97
ADDRLP4 4
CNSTI4 9
ASGNI4
ADDRGP4 $99
ARGP4
ADDRLP4 20
ARGP4
CNSTI4 8
ARGI4
ADDRGP4 trap_Cvar_VariableStringBuffer
CALLV
pop
ADDRLP4 20
ARGP4
ADDRLP4 32
ADDRGP4 atoi
CALLI4
ASGNI4
ADDRLP4 32
INDIRI4
CNSTI4 0
EQI4 $102
ADDRLP4 28
CNSTI4 1
ASGNI4
ADDRGP4 $103
JUMPV
LABELV $102
ADDRLP4 28
CNSTI4 0
ASGNI4
LABELV $103
ADDRGP4 Music+21864
ADDRLP4 28
INDIRI4
ASGNI4
ADDRGP4 $98
JUMPV
LABELV $97
ADDRLP4 0
INDIRI4
CNSTI4 8388608
BANDI4
CNSTI4 0
NEI4 $104
ADDRLP4 20
CNSTF4 1053609165
ADDRLP4 8
INDIRP4
CNSTI4 704
ADDP4
INDIRI4
CVIF4 4
MULF4
ASGNF4
ADDRLP4 0
INDIRI4
CNSTI4 134217728
BANDI4
CNSTI4 0
EQI4 $107
ADDRLP4 24
CNSTI4 2
ASGNI4
ADDRGP4 $108
JUMPV
LABELV $107
ADDRLP4 24
CNSTI4 1
ASGNI4
LABELV $108
ADDRLP4 4
ADDRLP4 24
INDIRI4
ASGNI4
ADDRLP4 8
INDIRP4
CNSTI4 696
ADDP4
INDIRI4
CVIF4 4
ADDRLP4 20
INDIRF4
GEF4 $110
ADDRLP4 28
CNSTI4 3
ASGNI4
ADDRGP4 $111
JUMPV
LABELV $110
ADDRLP4 28
ADDRLP4 4
INDIRI4
ASGNI4
LABELV $111
ADDRLP4 4
ADDRLP4 28
INDIRI4
ASGNI4
ADDRLP4 32
CNSTI4 0
ASGNI4
ADDRLP4 0
INDIRI4
CNSTI4 2097152
BANDI4
ADDRLP4 32
INDIRI4
NEI4 $114
ADDRLP4 8
INDIRP4
CNSTI4 200
ADDP4
INDIRI4
ADDRLP4 32
INDIRI4
LEI4 $112
LABELV $114
ADDRLP4 8
INDIRP4
CNSTI4 696
ADDP4
INDIRI4
CVIF4 4
ADDRLP4 20
INDIRF4
GEF4 $116
ADDRLP4 36
CNSTI4 6
ASGNI4
ADDRGP4 $117
JUMPV
LABELV $116
ADDRLP4 36
CNSTI4 5
ASGNI4
LABELV $117
ADDRLP4 4
ADDRLP4 36
INDIRI4
ASGNI4
LABELV $112
LABELV $104
LABELV $98
ADDRLP4 4
INDIRI4
ARGI4
ADDRGP4 CG_Music_CheckType
CALLV
pop
ADDRGP4 cg+138596
INDIRI4
ADDRGP4 Music+21848
INDIRI4
GTI4 $118
ADDRGP4 $90
JUMPV
LABELV $118
ADDRLP4 12
INDIRI4
ADDRGP4 Music+21844
INDIRI4
GEI4 $122
ADDRLP4 20
CNSTF4 1065353216
ADDRLP4 12
INDIRI4
CVIF4 4
ADDRGP4 Music+21844
INDIRI4
CVIF4 4
DIVF4
SUBF4
ASGNF4
ADDRGP4 $127
ARGP4
ADDRLP4 20
INDIRF4
ADDRGP4 cg_music+8
INDIRF4
MULF4
ARGF4
ADDRLP4 24
ADDRGP4 va
CALLP4
ASGNP4
ADDRGP4 $126
ARGP4
ADDRLP4 24
INDIRP4
ARGP4
ADDRGP4 trap_Cvar_Set
CALLV
pop
ADDRGP4 $90
JUMPV
LABELV $122
ADDRGP4 Music+21860
CNSTI4 0
ASGNI4
ADDRGP4 Music+21864
CNSTI4 0
ASGNI4
ADDRGP4 CG_Music_NextTrack
CALLV
pop
LABELV $90
endproc CG_Music_Update 40 12
export CG_Music_CheckType
proc CG_Music_CheckType 24 8
ADDRFP4 0
ADDRFP4 0
INDIRI4
ASGNI4
ADDRGP4 Music+21840
INDIRI4
ADDRFP4 0
INDIRI4
NEI4 $132
ADDRGP4 $131
JUMPV
LABELV $132
ADDRGP4 Music+21840
ADDRFP4 0
INDIRI4
ASGNI4
ADDRFP4 0
INDIRI4
CNSTI4 1
EQI4 $138
ADDRFP4 0
INDIRI4
CNSTI4 3
NEI4 $136
LABELV $138
ADDRGP4 CG_Music_FadeNext
CALLV
pop
ADDRGP4 $137
JUMPV
LABELV $136
ADDRFP4 0
INDIRI4
CNSTI4 9
NEI4 $139
ADDRLP4 12
ADDRGP4 cg+138628
ASGNP4
ADDRLP4 4
CNSTI4 23128
ADDRLP4 12
INDIRP4
CNSTI4 136
ADDP4
INDIRI4
MULI4
ADDRGP4 cgs+40976
ADDP4
ASGNP4
ADDRLP4 16
ADDRLP4 4
INDIRP4
ASGNP4
ADDRLP4 8
CNSTI4 588
ADDRLP4 16
INDIRP4
CNSTI4 17184
ADDP4
INDIRI4
MULI4
ADDRLP4 16
INDIRP4
CNSTI4 17208
ADDP4
ADDP4
ASGNP4
ADDRLP4 8
INDIRP4
CNSTI4 15
ADDP4
INDIRI1
CVII4 1
CNSTI4 0
NEI4 $143
ADDRGP4 CG_Music_NextTrack
CALLV
pop
ADDRGP4 $140
JUMPV
LABELV $143
ADDRLP4 20
ADDRLP4 8
INDIRP4
ASGNP4
ADDRLP4 20
INDIRP4
CNSTI4 15
ADDP4
ARGP4
ADDRLP4 20
INDIRP4
CNSTI4 568
ADDP4
INDIRI4
ARGI4
ADDRGP4 CG_Music_Play
CALLV
pop
ADDRGP4 $140
JUMPV
LABELV $139
ADDRGP4 CG_Music_NextTrack
CALLV
pop
LABELV $140
LABELV $137
LABELV $131
endproc CG_Music_CheckType 24 8
export CG_Music_Play
proc CG_Music_Play 16 8
ADDRGP4 $146
ARGP4
ADDRFP4 0
INDIRP4
ARGP4
ADDRLP4 4
ADDRGP4 va
CALLP4
ASGNP4
ADDRLP4 0
ADDRLP4 4
INDIRP4
ASGNP4
ADDRFP4 4
INDIRI4
CNSTI4 300000
LEI4 $147
ADDRFP4 4
CNSTI4 300000
ASGNI4
LABELV $147
ADDRGP4 Music+21848
ADDRGP4 cg+138596
INDIRI4
ADDRFP4 4
INDIRI4
ADDI4
ADDRGP4 Music+21844
INDIRI4
SUBI4
ASGNI4
ADDRLP4 0
INDIRP4
ARGP4
ADDRLP4 0
INDIRP4
ARGP4
ADDRGP4 trap_S_StartBackgroundTrack
CALLV
pop
ADDRGP4 $127
ARGP4
ADDRGP4 cg_music+8
INDIRF4
ARGF4
ADDRLP4 12
ADDRGP4 va
CALLP4
ASGNP4
ADDRGP4 $126
ARGP4
ADDRLP4 12
INDIRP4
ARGP4
ADDRGP4 trap_Cvar_Set
CALLV
pop
LABELV $145
endproc CG_Music_Play 16 8
export CG_Music_NextTrack
proc CG_Music_NextTrack 32 8
ADDRLP4 0
ADDRGP4 Music+21840
INDIRI4
ASGNI4
ADDRLP4 8
ADDRLP4 0
INDIRI4
CNSTI4 2
LSHI4
ADDRGP4 Music+21760
ADDP4
INDIRI4
ASGNI4
ADDRLP4 4
CNSTI4 0
ASGNI4
ADDRLP4 12
CNSTI4 0
ASGNI4
ADDRGP4 Music+21860
INDIRI4
ADDRLP4 12
INDIRI4
NEI4 $160
ADDRGP4 Music+21864
INDIRI4
ADDRLP4 12
INDIRI4
EQI4 $156
LABELV $160
ADDRGP4 $153
JUMPV
LABELV $156
ADDRGP4 Music+21856
INDIRI4
CNSTI4 0
EQI4 $164
ADDRLP4 20
ADDRGP4 rand
CALLI4
ASGNI4
ADDRLP4 16
ADDRLP4 20
INDIRI4
CNSTI4 32767
BANDI4
CVIF4 4
CNSTF4 1191181824
DIVF4
ADDRLP4 8
INDIRI4
CVIF4 4
MULF4
ASGNF4
ADDRGP4 $165
JUMPV
LABELV $164
ADDRLP4 16
ADDRLP4 0
INDIRI4
CNSTI4 2
LSHI4
ADDRGP4 Music+21800
ADDP4
INDIRI4
CNSTI4 1
ADDI4
CVIF4 4
ASGNF4
LABELV $165
ADDRLP4 4
ADDRLP4 16
INDIRF4
CVFI4 4
ASGNI4
ADDRLP4 4
ADDRLP4 4
INDIRI4
ADDRLP4 8
INDIRI4
MODI4
ASGNI4
ADDRLP4 4
INDIRI4
ADDRLP4 0
INDIRI4
CNSTI4 2
LSHI4
ADDRGP4 Music+21800
ADDP4
INDIRI4
NEI4 $166
ADDRLP4 4
ADDRLP4 0
INDIRI4
CNSTI4 2
LSHI4
ADDRGP4 Music+21800
ADDP4
INDIRI4
CNSTI4 1
ADDI4
ADDRLP4 8
INDIRI4
MODI4
ASGNI4
LABELV $166
ADDRLP4 0
INDIRI4
CNSTI4 2
LSHI4
ADDRGP4 Music+21800
ADDP4
ADDRLP4 4
INDIRI4
ASGNI4
ADDRLP4 4
INDIRI4
CNSTI4 6
LSHI4
ADDRLP4 0
INDIRI4
CNSTI4 11
LSHI4
ADDRGP4 Music
ADDP4
ADDP4
ARGP4
ADDRLP4 4
INDIRI4
CNSTI4 2
LSHI4
ADDRLP4 0
INDIRI4
CNSTI4 7
LSHI4
ADDRGP4 Music+20480
ADDP4
ADDP4
INDIRI4
ARGI4
ADDRGP4 CG_Music_Play
CALLV
pop
LABELV $153
endproc CG_Music_NextTrack 32 8
export CG_Music_FadeNext
proc CG_Music_FadeNext 0 0
ADDRGP4 Music+21864
INDIRI4
CNSTI4 0
EQI4 $173
ADDRGP4 $172
JUMPV
LABELV $173
ADDRGP4 Music+21860
CNSTI4 1
ASGNI4
ADDRGP4 Music+21848
ADDRGP4 cg+138596
INDIRI4
ASGNI4
LABELV $172
endproc CG_Music_FadeNext 0 0
export CG_Music_GetMilliseconds
proc CG_Music_GetMilliseconds 24 8
ADDRLP4 4
CNSTI4 1000
ASGNI4
ADDRLP4 8
CNSTI4 60000
ASGNI4
ADDRFP4 0
INDIRP4
ARGP4
CNSTI4 58
ARGI4
ADDRLP4 12
ADDRGP4 strchr
CALLP4
ASGNP4
ADDRLP4 0
ADDRLP4 12
INDIRP4
ASGNP4
ADDRLP4 0
INDIRP4
CNSTI1 0
ASGNI1
ADDRFP4 0
INDIRP4
ARGP4
ADDRLP4 16
ADDRGP4 atoi
CALLI4
ASGNI4
ADDRLP4 0
INDIRP4
CNSTI4 1
ADDP4
ARGP4
ADDRLP4 20
ADDRGP4 atoi
CALLI4
ASGNI4
ADDRLP4 16
INDIRI4
ADDRLP4 8
INDIRI4
MULI4
ADDRLP4 20
INDIRI4
ADDRLP4 4
INDIRI4
MULI4
ADDI4
RETI4
LABELV $179
endproc CG_Music_GetMilliseconds 24 8
export CG_Music_ParsePlaylist
proc CG_Music_ParsePlaylist 32072 12
ADDRLP4 16
CNSTI4 0
ASGNI4
ADDRLP4 12
CNSTI4 0
ASGNI4
ADDRGP4 $181
ARGP4
ADDRLP4 24
ARGP4
CNSTI4 0
ARGI4
ADDRLP4 32028
ADDRGP4 trap_FS_FOpenFile
CALLI4
ASGNI4
ADDRLP4 20
ADDRLP4 32028
INDIRI4
ASGNI4
ADDRGP4 Music+21844
CNSTI4 0
ASGNI4
ADDRGP4 Music+21856
CNSTI4 0
ASGNI4
ADDRLP4 20
INDIRI4
CNSTI4 0
NEI4 $184
ADDRGP4 $180
JUMPV
LABELV $184
ADDRLP4 12
CNSTI4 0
ASGNI4
ADDRLP4 28
ARGP4
ADDRLP4 20
INDIRI4
ARGI4
ADDRLP4 24
INDIRI4
ARGI4
ADDRGP4 trap_FS_Read
CALLV
pop
ADDRLP4 20
INDIRI4
ADDRLP4 28
ADDP4
CNSTI1 0
ASGNI1
ADDRLP4 24
INDIRI4
ARGI4
ADDRGP4 trap_FS_FCloseFile
CALLV
pop
ADDRLP4 4
ADDRLP4 28
ASGNP4
ADDRGP4 $187
JUMPV
LABELV $186
ADDRLP4 4
ARGP4
ADDRLP4 32032
ADDRGP4 COM_Parse
CALLP4
ASGNP4
ADDRLP4 0
ADDRLP4 32032
INDIRP4
ASGNP4
ADDRLP4 0
INDIRP4
INDIRI1
CVII4 1
CNSTI4 0
NEI4 $189
ADDRGP4 $188
JUMPV
LABELV $189
ADDRLP4 8
ADDRLP4 0
INDIRP4
INDIRI1
ASGNI1
ADDRLP4 0
INDIRP4
ARGP4
ADDRLP4 32040
ADDRGP4 strlen
CALLU4
ASGNU4
ADDRLP4 9
ADDRLP4 32040
INDIRU4
CNSTU4 1
SUBU4
ADDRLP4 0
INDIRP4
ADDP4
INDIRI1
ASGNI1
ADDRLP4 0
INDIRP4
ARGP4
ADDRGP4 $193
ARGP4
ADDRLP4 32048
ADDRGP4 Q_stricmp
CALLI4
ASGNI4
ADDRLP4 32048
INDIRI4
CNSTI4 0
NEI4 $191
ADDRLP4 4
ARGP4
ADDRLP4 32052
ADDRGP4 COM_Parse
CALLP4
ASGNP4
ADDRLP4 0
ADDRLP4 32052
INDIRP4
ASGNP4
ADDRLP4 0
INDIRP4
INDIRI1
CVII4 1
CNSTI4 0
NEI4 $194
ADDRGP4 $188
JUMPV
LABELV $194
ADDRLP4 0
INDIRP4
ARGP4
ADDRGP4 $198
ARGP4
ADDRLP4 32056
ADDRGP4 Q_stricmp
CALLI4
ASGNI4
ADDRLP4 32056
INDIRI4
CNSTI4 0
NEI4 $192
ADDRGP4 Music+21856
CNSTI4 1
ASGNI4
ADDRGP4 $192
JUMPV
LABELV $191
ADDRLP4 0
INDIRP4
ARGP4
ADDRGP4 $202
ARGP4
ADDRLP4 32052
ADDRGP4 Q_stricmp
CALLI4
ASGNI4
ADDRLP4 32052
INDIRI4
CNSTI4 0
NEI4 $200
ADDRLP4 4
ARGP4
ADDRLP4 32056
ADDRGP4 COM_Parse
CALLP4
ASGNP4
ADDRLP4 0
ADDRLP4 32056
INDIRP4
ASGNP4
ADDRLP4 0
INDIRP4
INDIRI1
CVII4 1
CNSTI4 0
NEI4 $203
ADDRGP4 $188
JUMPV
LABELV $203
ADDRLP4 0
INDIRP4
ARGP4
ADDRLP4 32060
ADDRGP4 CG_Music_GetMilliseconds
CALLI4
ASGNI4
ADDRGP4 Music+21844
ADDRLP4 32060
INDIRI4
ASGNI4
ADDRGP4 $201
JUMPV
LABELV $200
ADDRLP4 8
INDIRI1
CVII4 1
CNSTI4 125
NEI4 $206
ADDRLP4 12
INDIRI4
CNSTI4 2
LSHI4
ADDRGP4 Music+21760
ADDP4
ADDRLP4 16
INDIRI4
ASGNI4
ADDRLP4 12
ADDRLP4 12
INDIRI4
CNSTI4 1
ADDI4
ASGNI4
ADDRLP4 16
CNSTI4 0
ASGNI4
ADDRGP4 $207
JUMPV
LABELV $206
ADDRLP4 9
INDIRI1
CVII4 1
CNSTI4 123
EQI4 $209
ADDRLP4 32056
ADDRLP4 16
INDIRI4
CNSTI4 6
LSHI4
ADDRLP4 12
INDIRI4
CNSTI4 11
LSHI4
ADDRGP4 Music
ADDP4
ADDP4
ASGNP4
ADDRLP4 0
INDIRP4
ARGP4
ADDRLP4 32060
ADDRGP4 strlen
CALLU4
ASGNU4
ADDRLP4 32056
INDIRP4
ARGP4
ADDRLP4 0
INDIRP4
ARGP4
ADDRLP4 32060
INDIRU4
CNSTU4 1
ADDU4
CVUI4 4
ARGI4
ADDRGP4 Q_strncpyz
CALLV
pop
ADDRLP4 4
ARGP4
ADDRLP4 32064
ADDRGP4 COM_Parse
CALLP4
ASGNP4
ADDRLP4 0
ADDRLP4 32064
INDIRP4
ASGNP4
ADDRLP4 0
INDIRP4
INDIRI1
CVII4 1
CNSTI4 0
NEI4 $211
ADDRGP4 $188
JUMPV
LABELV $211
ADDRLP4 0
INDIRP4
ARGP4
ADDRLP4 32068
ADDRGP4 CG_Music_GetMilliseconds
CALLI4
ASGNI4
ADDRLP4 16
INDIRI4
CNSTI4 2
LSHI4
ADDRLP4 12
INDIRI4
CNSTI4 7
LSHI4
ADDRGP4 Music+20480
ADDP4
ADDP4
ADDRLP4 32068
INDIRI4
ASGNI4
ADDRLP4 16
ADDRLP4 16
INDIRI4
CNSTI4 1
ADDI4
ASGNI4
LABELV $209
LABELV $207
LABELV $201
LABELV $192
LABELV $187
ADDRGP4 $186
JUMPV
LABELV $188
LABELV $180
endproc CG_Music_ParsePlaylist 32072 12
bss
export Music
align 4
LABELV Music
skip 21868
import CG_MotionBlur
import CG_FrameHist_WasWeaponNr
import CG_FrameHist_IsWeaponNr
import CG_FrameHist_WasWeaponState
import CG_FrameHist_IsWeaponState
import CG_FrameHist_HadAura
import CG_FrameHist_HasAura
import CG_FrameHist_SetAura
import CG_FrameHist_WasInPVS
import CG_FrameHist_IsInPVS
import CG_FrameHist_SetPVS
import CG_FrameHist_NextFrame
import CG_FrameHist_Init
import PSys_SpawnCachedSystem
import CG_AddParticleSystems
import CG_InitParticleSystems
import CG_RegisterClientModelnameWithTiers
import CG_weapGfx_Parse
import CG_UpdateRadarBlips
import CG_DrawRadar
import CG_InitRadarBlips
import CG_Trail
import CG_ResetTrail
import CG_InitTrails
import CG_BeamTableUpdate
import CG_AddBeamTables
import CG_InitBeamTables
import CG_CopyClientAura
import CG_AddAuraToScene
import CG_RegisterClientAura
import CG_AuraEnd
import CG_AuraStart
import trap_GetEntityToken
import trap_getCameraInfo
import trap_startCamera
import trap_loadCamera
import trap_SnapVector
import trap_CIN_SetExtents
import trap_CIN_DrawCinematic
import trap_CIN_RunCinematic
import trap_CIN_StopCinematic
import trap_CIN_PlayCinematic
import trap_Key_GetKey
import trap_Key_SetCatcher
import trap_Key_GetCatcher
import trap_Key_IsDown
import trap_R_RegisterFont
import trap_MemoryRemaining
import testPrintFloat
import testPrintInt
import trap_SetUserCmdValue
import trap_GetUserCmd
import trap_GetCurrentCmdNumber
import trap_GetServerCommand
import trap_GetSnapshot
import trap_GetCurrentSnapshotNumber
import trap_GetGameState
import trap_GetGlconfig
import trap_R_RemapShader
import trap_R_LerpTag
import trap_R_ModelBounds
import trap_R_DrawStretchPic
import trap_R_SetColor
import trap_R_RenderScene
import trap_R_LightForPoint
import trap_R_AddLightToScene
import trap_R_AddFogToScene
import trap_R_AddPolysToScene
import trap_R_AddPolyToScene
import trap_R_AddRefEntityToScene
import trap_R_ClearScene
import trap_R_RegisterShaderNoMip
import trap_R_RegisterShader
import trap_R_RegisterSkin
import trap_R_RegisterModel
import trap_R_LoadWorldMap
import trap_S_StopBackgroundTrack
import trap_S_StartBackgroundTrack
import trap_S_RegisterSound
import trap_S_Respatialize
import trap_S_UpdateEntityPosition
import trap_S_AddRealLoopingSound
import trap_S_AddLoopingSound
import trap_S_ClearLoopingSounds
import trap_S_StartLocalSound
import trap_S_StopLoopingSound
import trap_S_StartSound
import trap_CM_MarkFragments
import trap_CM_TransformedBoxTrace
import trap_CM_BoxTrace
import trap_CM_TransformedPointContents
import trap_CM_PointContents
import trap_CM_TempBoxModel
import trap_CM_InlineModel
import trap_CM_NumInlineModels
import trap_CM_LoadMap
import trap_UpdateScreen
import trap_SendClientCommand
import trap_AddCommand
import trap_SendConsoleCommand
import trap_FS_GetFileList
import trap_FS_FCloseFile
import trap_FS_Write
import trap_FS_Read
import trap_FS_FOpenFile
import trap_Args
import trap_Argv
import trap_Argc
import trap_Cvar_VariableStringBuffer
import trap_Cvar_VariableValue
import trap_Cvar_Set
import trap_Cvar_Update
import trap_Cvar_Register
import trap_Milliseconds
import trap_Error
import trap_Print
import CG_CheckChangedPredictableEvents
import CG_TransitionPlayerState
import CG_Respawn
import CG_PlayBufferedVoiceChats
import CG_VoiceChatLocal
import CG_ShaderStateChanged
import CG_LoadVoiceChats
import CG_SetConfigValues
import CG_ParseServerinfo
import CG_ExecuteNewServerCommands
import CG_InitConsoleCommands
import CG_ConsoleCommand
import CG_DrawOldTourneyScoreboard
import CG_DrawOldScoreboard
import CG_DrawInformation
import CG_LoadingClient
import CG_LoadingString
import CG_ProcessSnapshots
import CG_CreateStraightBeamFade
import CG_MakeUserExplosion
import CG_Bleed
import CG_PowerStruggleEffect
import CG_PowerMeleeEffect
import CG_SpeedMeleeEffect
import CG_BigLightningEffect
import CG_LightningEffect
import CG_WaterSplash
import CG_DirtPush
import CG_WaterRipple
import CG_BubbleTrail
import CG_PlayerDirtPush
import CG_PlayerSplash
import CG_WaterBubble
import CG_AuraSpike
import CG_Aura_DrawInnerSpike
import CG_AddLocalEntities
import CG_AllocLocalEntity
import CG_InitLocalEntities
import CG_ImpactMark
import CG_AddMarks
import CG_InitMarkPolys
import CG_UserRailTrail
import CG_UserMissileHitPlayer
import CG_UserMissileHitWall
import CG_DrawWeaponSelect
import CG_AddPlayerWeapon
import CG_AddViewWeapon
import CG_GrappleTrail
import CG_RailTrail
import CG_Bullet
import CG_MissileHitPlayer
import CG_MissileHitWall
import CG_FireWeapon
import CG_RegisterItemVisuals
import CG_RegisterWeapon
import CG_Weapon_f
import CG_PrevWeapon_f
import CG_NextWeapon_f
import CG_Tier_f
import CG_PrevTier_f
import CG_NextTier_f
import CG_GetTagOrientation
import CG_GetTagPosition
import CG_PositionRotatedEntityOnTag
import CG_PositionEntityOnTag
import CG_AdjustPositionForMover
import CG_Beam
import CG_AddPacketEntities
import CG_SetEntitySoundPosition
import CG_DrawBoundingBox
import CG_PainEvent
import CG_EntityEvent
import CG_PlaceString
import CG_CheckEvents
import CG_LoadDeferredPlayers
import CG_PredictPlayerState
import CG_SmoothTrace
import CG_Trace
import CG_PointContents
import CG_BuildSolidList
import CG_SpawnLightSpeedGhost
import CG_GetTagOrientationFromPlayerEntityLegsModel
import CG_GetTagOrientationFromPlayerEntityTorsoModel
import CG_GetTagOrientationFromPlayerEntityHeadModel
import CG_GetTagOrientationFromPlayerEntityCameraModel
import CG_GetTagOrientationFromPlayerEntity
import CG_CustomSound
import CG_NewClientInfo
import CG_AddRefEntityWithPowerups
import CG_ResetPlayerEntity
import CG_Player
import CG_ParseAnimationFile
import CG_PlayerAnimation
import CG_ClearLerpFrame
import CG_RunLerpFrame
import CG_SetLerpFrameAnimation
import CG_StatusHandle
import CG_OtherTeamHasFlag
import CG_YourTeamHasFlag
import CG_GameTypeString
import CG_CheckOrderPending
import CG_Text_PaintChar
import CG_Draw3DModel
import CG_GetKillerText
import CG_GetGameStatusText
import CG_GetTeamColor
import CG_InitTeamChat
import CG_SetPrintString
import CG_ShowResponseHead
import CG_RunMenuScript
import CG_OwnerDrawVisible
import CG_GetValue
import CG_SelectNextPlayer
import CG_SelectPrevPlayer
import CG_Text_Height
import CG_Text_Width
import CG_Text_Paint
import CG_OwnerDraw
import CG_DrawTeamBackground
import CG_DrawFlagModel
import CG_DrawActive
import CG_DrawHead
import CG_CenterPrint
import CG_DrawScoreboard
import CG_DrawScreenEffects
import CG_DrawChat
import teamChat2
import teamChat1
import systemChat
import drawTeamOverlayModificationCount
import numSortedTeamPlayers
import sortedTeamPlayers
import CG_DrawTopBottom
import CG_DrawSides
import CG_DrawRect
import UI_DrawProportionalString
import CG_GetColorForHealth
import CG_ColorForHealth
import CG_TileClear
import CG_TeamColor
import CG_FadeColor
import CG_DrawStrlen
import CG_DrawMediumStringColor
import CG_DrawSmallStringColor
import CG_DrawSmallStringCustom
import CG_DrawSmallStringHalfHeight
import CG_DrawSmallString
import CG_DrawBigStringColor
import CG_DrawBigString
import CG_DrawStringExt
import CG_DrawLineRGBA
import CG_DrawString
import CG_DrawPic
import CG_FillRect
import CG_AdjustFrom640
import CG_AdjustEarthquakes
import CG_AddEarthquake
import CG_DrawActiveFrame
import CG_WorldCoordToScreenCoordVec
import CG_WorldCoordToScreenCoordFloat
import CG_Camera
import CG_AddBufferedSound
import CG_ZoomUp_f
import CG_ZoomDown_f
import CG_BuildSpectatorString
import CG_GetSelectedScore
import CG_SetScoreSelection
import CG_RankRunFrame
import CG_EventHandling
import CG_MouseEvent
import CG_KeyEvent
import CG_LoadMenus
import CG_LastAttacker
import CG_CrosshairPlayer
import CG_UpdateCvars
import CG_Error
import CG_Printf
import CG_Argv
import CG_ConfigString
import cg_playerOrigins
import cg_drawBBox
import cg_particlesMaximum
import cg_particlesStop
import cg_particlesQuality
import cg_particlesType
import cg_playTransformTrackToEnd
import cg_music
import cg_trailSegments
import cg_beamControl
import cg_thirdPersonCamera
import cg_soundAttenuation
import r_beamDetail
import cg_verboseParse
import cg_tailDetail
import cg_lockonDistance
import cg_trueLightning
import cg_bigFont
import cg_smallFont
import pmove_msec
import pmove_fixed
import cg_cameraMode
import cg_smoothClients
import cg_scorePlum
import cg_timescale
import cg_timescaleFadeSpeed
import cg_timescaleFadeEnd
import cg_cameraOrbitDelay
import cg_cameraOrbit
import cg_enableBreath
import cg_enableDust
import cg_synchronousClients
import cg_blood
import cg_paused
import cg_buildScript
import cg_noVoiceText
import cg_noVoiceChats
import cg_teamChatsOnly
import cg_drawFriend
import cg_stats
import cg_teamOverlayUserinfo
import cg_drawTeamOverlay
import cg_deferPlayers
import cg_forceModel
import cg_teamChatHeight
import cg_teamChatTime
import cg_thirdPerson
import cg_thirdPersonMeleeTargetDamp
import cg_thirdPersonMeleeCameraDamp
import cg_thirdPersonTargetDamp
import cg_thirdPersonCameraDamp
import cg_thirdPersonSlide
import cg_thirdPersonHeight
import cg_thirdPersonAngle
import cg_thirdPersonRange
import cg_lockedSlide
import cg_lockedHeight
import cg_lockedAngle
import cg_lockedRange
import cg_tracerLength
import cg_tracerWidth
import cg_tracerChance
import cg_footsteps
import cg_showmiss
import cg_noPlayerAnims
import cg_nopredict
import cg_errorDecay
import cg_debugEvents
import cg_debugPosition
import cg_debugAnim
import cg_animSpeed
import cg_swingSpeed
import cg_bobroll
import cg_bobpitch
import cg_bobup
import cg_runroll
import cg_runpitch
import cg_centertime
import cg_railTrailTime
import cg_addMarks
import cg_chatTime
import cg_brassTime
import cg_crosshairY
import cg_crosshairX
import cg_crosshairHealth
import cg_crosshairBars
import cg_crosshairMargin
import cg_crosshairSize
import cg_drawCrosshairNames
import cg_drawCrosshair
import cg_drawIcons
import cg_advancedFlight
import cg_draw3dIcons
import cg_drawSnapshot
import cg_drawFrameTime
import cg_drawFPS
import cg_drawTimer
import cg_drawStatus
import cg_draw2D
import cg_scriptedCamera
import cg_scripted2D
import cg_gibs
import cg_shadows
import cg_viewsize
import cg_fov
import cg_zoomFov
import cg_displayObituary
import cg_ignore
import cg_markPolys
import cg_items
import cg_weapons
import cg_entities
import cg
import cgs
import parseTier
import CG_CopyUserWeaponGraphics
import CG_FindUserWeaponGraphics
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
LABELV $202
byte 1 102
byte 1 97
byte 1 100
byte 1 101
byte 1 0
align 1
LABELV $198
byte 1 114
byte 1 97
byte 1 110
byte 1 100
byte 1 111
byte 1 109
byte 1 0
align 1
LABELV $193
byte 1 116
byte 1 121
byte 1 112
byte 1 101
byte 1 0
align 1
LABELV $181
byte 1 109
byte 1 117
byte 1 115
byte 1 105
byte 1 99
byte 1 47
byte 1 112
byte 1 108
byte 1 97
byte 1 121
byte 1 108
byte 1 105
byte 1 115
byte 1 116
byte 1 46
byte 1 99
byte 1 102
byte 1 103
byte 1 0
align 1
LABELV $146
byte 1 109
byte 1 117
byte 1 115
byte 1 105
byte 1 99
byte 1 47
byte 1 37
byte 1 115
byte 1 0
align 1
LABELV $127
byte 1 37
byte 1 102
byte 1 0
align 1
LABELV $126
byte 1 115
byte 1 95
byte 1 109
byte 1 117
byte 1 115
byte 1 105
byte 1 99
byte 1 118
byte 1 111
byte 1 108
byte 1 117
byte 1 109
byte 1 101
byte 1 0
align 1
LABELV $99
byte 1 99
byte 1 103
byte 1 95
byte 1 112
byte 1 108
byte 1 97
byte 1 121
byte 1 84
byte 1 114
byte 1 97
byte 1 110
byte 1 115
byte 1 102
byte 1 111
byte 1 114
byte 1 109
byte 1 84
byte 1 114
byte 1 97
byte 1 99
byte 1 107
byte 1 84
byte 1 111
byte 1 69
byte 1 110
byte 1 100
byte 1 0
