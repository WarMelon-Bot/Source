export CG_InitTrails
code
proc CG_InitTrails 0 12
ADDRGP4 cg_trails
ARGP4
CNSTI4 0
ARGI4
CNSTU4 1232896
ARGU4
ADDRGP4 memset
CALLP4
pop
LABELV $88
endproc CG_InitTrails 0 12
export CG_ResetTrail
proc CG_ResetTrail 4 0
ADDRFP4 0
ADDRFP4 0
INDIRI4
ASGNI4
ADDRFP4 4
ADDRFP4 4
INDIRP4
ASGNP4
ADDRLP4 0
CNSTI4 0
ASGNI4
LABELV $90
CNSTI4 12
ADDRLP4 0
INDIRI4
MULI4
CNSTI4 1204
ADDRFP4 0
INDIRI4
MULI4
ADDRGP4 cg_trails
ADDP4
ADDP4
ADDRFP4 4
INDIRP4
INDIRB
ASGNB 12
LABELV $91
ADDRLP4 0
ADDRLP4 0
INDIRI4
CNSTI4 1
ADDI4
ASGNI4
ADDRLP4 0
INDIRI4
CNSTI4 100
LTI4 $90
CNSTI4 1204
ADDRFP4 0
INDIRI4
MULI4
ADDRGP4 cg_trails+1200
ADDP4
CNSTI4 0
ASGNI4
LABELV $89
endproc CG_ResetTrail 4 0
export CG_Trail
proc CG_Trail 348 12
ADDRFP4 0
ADDRFP4 0
INDIRI4
ASGNI4
ADDRFP4 12
ADDRFP4 12
INDIRI4
ASGNI4
ADDRFP4 16
ADDRFP4 16
INDIRF4
ASGNF4
ADDRFP4 20
ADDRFP4 20
INDIRI4
ASGNI4
ADDRFP4 24
ADDRFP4 24
INDIRP4
ASGNP4
ADDRFP4 20
INDIRI4
CNSTI4 0
NEI4 $96
ADDRGP4 $95
JUMPV
LABELV $96
ADDRFP4 0
INDIRI4
CNSTI4 0
LTI4 $100
ADDRFP4 0
INDIRI4
CNSTI4 1024
LTI4 $98
LABELV $100
ADDRGP4 $95
JUMPV
LABELV $98
ADDRFP4 8
INDIRI4
CNSTI4 0
EQI4 $101
ADDRLP4 104
CNSTI4 1204
ADDRFP4 0
INDIRI4
MULI4
ADDRGP4 cg_trails+1200
ADDP4
ASGNP4
ADDRLP4 104
INDIRP4
ADDRLP4 104
INDIRP4
INDIRI4
CNSTI4 1
SUBI4
ASGNI4
ADDRGP4 $102
JUMPV
LABELV $101
CNSTI4 1204
ADDRFP4 0
INDIRI4
MULI4
ADDRGP4 cg_trails+1200
ADDP4
INDIRI4
CNSTI4 100
GEI4 $104
ADDRLP4 104
CNSTI4 1204
ADDRFP4 0
INDIRI4
MULI4
ADDRGP4 cg_trails+1200
ADDP4
ASGNP4
ADDRLP4 104
INDIRP4
ADDRLP4 104
INDIRP4
INDIRI4
CNSTI4 1
ADDI4
ASGNI4
LABELV $104
LABELV $102
ADDRLP4 96
CNSTI4 1204
ADDRFP4 0
INDIRI4
MULI4
ADDRGP4 cg_trails+1200
ADDP4
INDIRI4
CNSTI4 1
SUBI4
ASGNI4
ADDRGP4 $111
JUMPV
LABELV $108
ADDRLP4 104
CNSTI4 12
ASGNI4
ADDRLP4 108
ADDRLP4 104
INDIRI4
ADDRLP4 96
INDIRI4
MULI4
ASGNI4
ADDRLP4 112
CNSTI4 1204
ADDRFP4 0
INDIRI4
MULI4
ADDRGP4 cg_trails
ADDP4
ASGNP4
ADDRLP4 108
INDIRI4
ADDRLP4 112
INDIRP4
ADDP4
ADDRLP4 108
INDIRI4
ADDRLP4 104
INDIRI4
SUBI4
ADDRLP4 112
INDIRP4
ADDP4
INDIRB
ASGNB 12
LABELV $109
ADDRLP4 96
ADDRLP4 96
INDIRI4
CNSTI4 1
SUBI4
ASGNI4
LABELV $111
ADDRLP4 96
INDIRI4
CNSTI4 0
GTI4 $108
CNSTI4 1204
ADDRFP4 0
INDIRI4
MULI4
ADDRGP4 cg_trails
ADDP4
ADDRFP4 4
INDIRP4
INDIRB
ASGNB 12
ADDRLP4 96
CNSTI4 0
ASGNI4
ADDRGP4 $116
JUMPV
LABELV $113
ADDRFP4 12
INDIRI4
CNSTI4 100
LEI4 $118
ADDRFP4 12
CNSTI4 100
ASGNI4
LABELV $118
ADDRLP4 96
INDIRI4
ADDRFP4 12
INDIRI4
LEI4 $120
ADDRGP4 $95
JUMPV
LABELV $120
ADDRLP4 188
CNSTI4 12
ASGNI4
ADDRLP4 192
ADDRLP4 188
INDIRI4
ADDRLP4 96
INDIRI4
MULI4
ASGNI4
ADDRLP4 196
CNSTI4 1204
ADDRFP4 0
INDIRI4
MULI4
ADDRGP4 cg_trails
ADDP4
ASGNP4
ADDRLP4 116
ADDRLP4 192
INDIRI4
ADDRLP4 196
INDIRP4
ADDP4
INDIRB
ASGNB 12
ADDRLP4 128
ADDRLP4 192
INDIRI4
ADDRLP4 188
INDIRI4
ADDI4
ADDRLP4 196
INDIRP4
ADDP4
INDIRB
ASGNB 12
ADDRLP4 140
ADDRLP4 128
INDIRF4
ADDRLP4 116
INDIRF4
SUBF4
ASGNF4
ADDRLP4 140+4
ADDRLP4 128+4
INDIRF4
ADDRLP4 116+4
INDIRF4
SUBF4
ASGNF4
ADDRLP4 140+8
ADDRLP4 128+8
INDIRF4
ADDRLP4 116+8
INDIRF4
SUBF4
ASGNF4
ADDRLP4 140
ARGP4
ADDRGP4 VectorNormalize
CALLF4
pop
ADDRLP4 152
ADDRGP4 cg+142012+24
INDIRF4
ADDRLP4 116
INDIRF4
SUBF4
ASGNF4
ADDRLP4 152+4
ADDRGP4 cg+142012+24+4
INDIRF4
ADDRLP4 116+4
INDIRF4
SUBF4
ASGNF4
ADDRLP4 152+8
ADDRGP4 cg+142012+24+8
INDIRF4
ADDRLP4 116+8
INDIRF4
SUBF4
ASGNF4
ADDRLP4 152
ARGP4
ADDRLP4 140
ARGP4
ADDRLP4 104
ARGP4
ADDRGP4 CrossProduct
CALLV
pop
ADDRLP4 104
ARGP4
ADDRGP4 VectorNormalize
CALLF4
pop
ADDRLP4 0
ADDRLP4 128
INDIRF4
ADDRLP4 104
INDIRF4
ADDRFP4 16
INDIRF4
MULF4
ADDF4
ASGNF4
ADDRLP4 0+4
ADDRLP4 128+4
INDIRF4
ADDRLP4 104+4
INDIRF4
ADDRFP4 16
INDIRF4
MULF4
ADDF4
ASGNF4
ADDRLP4 0+8
ADDRLP4 128+8
INDIRF4
ADDRLP4 104+8
INDIRF4
ADDRFP4 16
INDIRF4
MULF4
ADDF4
ASGNF4
ADDRLP4 0+12
CNSTF4 0
ASGNF4
ADDRLP4 0+12+4
CNSTF4 1065353216
ASGNF4
ADDRLP4 208
CNSTF4 1132396544
ADDRFP4 24
INDIRP4
INDIRF4
MULF4
ASGNF4
ADDRLP4 212
CNSTF4 1325400064
ASGNF4
ADDRLP4 208
INDIRF4
ADDRLP4 212
INDIRF4
LTF4 $151
ADDRLP4 204
ADDRLP4 208
INDIRF4
ADDRLP4 212
INDIRF4
SUBF4
CVFI4 4
CVIU4 4
CNSTU4 2147483648
ADDU4
ASGNU4
ADDRGP4 $152
JUMPV
LABELV $151
ADDRLP4 204
ADDRLP4 208
INDIRF4
CVFI4 4
CVIU4 4
ASGNU4
LABELV $152
ADDRLP4 0+20
ADDRLP4 204
INDIRU4
CVUU1 4
ASGNU1
ADDRLP4 220
CNSTF4 1132396544
ADDRFP4 24
INDIRP4
CNSTI4 4
ADDP4
INDIRF4
MULF4
ASGNF4
ADDRLP4 224
CNSTF4 1325400064
ASGNF4
ADDRLP4 220
INDIRF4
ADDRLP4 224
INDIRF4
LTF4 $156
ADDRLP4 216
ADDRLP4 220
INDIRF4
ADDRLP4 224
INDIRF4
SUBF4
CVFI4 4
CVIU4 4
CNSTU4 2147483648
ADDU4
ASGNU4
ADDRGP4 $157
JUMPV
LABELV $156
ADDRLP4 216
ADDRLP4 220
INDIRF4
CVFI4 4
CVIU4 4
ASGNU4
LABELV $157
ADDRLP4 0+20+1
ADDRLP4 216
INDIRU4
CVUU1 4
ASGNU1
ADDRLP4 232
CNSTF4 1132396544
ADDRFP4 24
INDIRP4
CNSTI4 8
ADDP4
INDIRF4
MULF4
ASGNF4
ADDRLP4 236
CNSTF4 1325400064
ASGNF4
ADDRLP4 232
INDIRF4
ADDRLP4 236
INDIRF4
LTF4 $161
ADDRLP4 228
ADDRLP4 232
INDIRF4
ADDRLP4 236
INDIRF4
SUBF4
CVFI4 4
CVIU4 4
CNSTU4 2147483648
ADDU4
ASGNU4
ADDRGP4 $162
JUMPV
LABELV $161
ADDRLP4 228
ADDRLP4 232
INDIRF4
CVFI4 4
CVIU4 4
ASGNU4
LABELV $162
ADDRLP4 0+20+2
ADDRLP4 228
INDIRU4
CVUU1 4
ASGNU1
ADDRLP4 0+20+3
CNSTU1 255
ASGNU1
ADDRLP4 0+24
ADDRLP4 128
INDIRF4
ADDRLP4 104
INDIRF4
ADDRFP4 16
INDIRF4
NEGF4
MULF4
ADDF4
ASGNF4
ADDRLP4 0+24+4
ADDRLP4 128+4
INDIRF4
ADDRLP4 104+4
INDIRF4
ADDRFP4 16
INDIRF4
NEGF4
MULF4
ADDF4
ASGNF4
ADDRLP4 0+24+8
ADDRLP4 128+8
INDIRF4
ADDRLP4 104+8
INDIRF4
ADDRFP4 16
INDIRF4
NEGF4
MULF4
ADDF4
ASGNF4
ADDRLP4 0+24+12
CNSTF4 1065353216
ASGNF4
ADDRLP4 0+24+12+4
CNSTF4 0
ASGNF4
ADDRLP4 244
CNSTF4 1132396544
ADDRFP4 24
INDIRP4
INDIRF4
MULF4
ASGNF4
ADDRLP4 248
CNSTF4 1325400064
ASGNF4
ADDRLP4 244
INDIRF4
ADDRLP4 248
INDIRF4
LTF4 $182
ADDRLP4 240
ADDRLP4 244
INDIRF4
ADDRLP4 248
INDIRF4
SUBF4
CVFI4 4
CVIU4 4
CNSTU4 2147483648
ADDU4
ASGNU4
ADDRGP4 $183
JUMPV
LABELV $182
ADDRLP4 240
ADDRLP4 244
INDIRF4
CVFI4 4
CVIU4 4
ASGNU4
LABELV $183
ADDRLP4 0+24+20
ADDRLP4 240
INDIRU4
CVUU1 4
ASGNU1
ADDRLP4 256
CNSTF4 1132396544
ADDRFP4 24
INDIRP4
CNSTI4 4
ADDP4
INDIRF4
MULF4
ASGNF4
ADDRLP4 260
CNSTF4 1325400064
ASGNF4
ADDRLP4 256
INDIRF4
ADDRLP4 260
INDIRF4
LTF4 $188
ADDRLP4 252
ADDRLP4 256
INDIRF4
ADDRLP4 260
INDIRF4
SUBF4
CVFI4 4
CVIU4 4
CNSTU4 2147483648
ADDU4
ASGNU4
ADDRGP4 $189
JUMPV
LABELV $188
ADDRLP4 252
ADDRLP4 256
INDIRF4
CVFI4 4
CVIU4 4
ASGNU4
LABELV $189
ADDRLP4 0+24+20+1
ADDRLP4 252
INDIRU4
CVUU1 4
ASGNU1
ADDRLP4 268
CNSTF4 1132396544
ADDRFP4 24
INDIRP4
CNSTI4 8
ADDP4
INDIRF4
MULF4
ASGNF4
ADDRLP4 272
CNSTF4 1325400064
ASGNF4
ADDRLP4 268
INDIRF4
ADDRLP4 272
INDIRF4
LTF4 $194
ADDRLP4 264
ADDRLP4 268
INDIRF4
ADDRLP4 272
INDIRF4
SUBF4
CVFI4 4
CVIU4 4
CNSTU4 2147483648
ADDU4
ASGNU4
ADDRGP4 $195
JUMPV
LABELV $194
ADDRLP4 264
ADDRLP4 268
INDIRF4
CVFI4 4
CVIU4 4
ASGNU4
LABELV $195
ADDRLP4 0+24+20+2
ADDRLP4 264
INDIRU4
CVUU1 4
ASGNU1
ADDRLP4 0+24+20+3
CNSTU1 255
ASGNU1
ADDRLP4 0+48
ADDRLP4 116
INDIRF4
ADDRLP4 104
INDIRF4
ADDRFP4 16
INDIRF4
NEGF4
MULF4
ADDF4
ASGNF4
ADDRLP4 0+48+4
ADDRLP4 116+4
INDIRF4
ADDRLP4 104+4
INDIRF4
ADDRFP4 16
INDIRF4
NEGF4
MULF4
ADDF4
ASGNF4
ADDRLP4 0+48+8
ADDRLP4 116+8
INDIRF4
ADDRLP4 104+8
INDIRF4
ADDRFP4 16
INDIRF4
NEGF4
MULF4
ADDF4
ASGNF4
ADDRLP4 0+48+12
CNSTF4 1065353216
ASGNF4
ADDRLP4 0+48+12+4
CNSTF4 0
ASGNF4
ADDRLP4 280
CNSTF4 1132396544
ADDRFP4 24
INDIRP4
INDIRF4
MULF4
ASGNF4
ADDRLP4 284
CNSTF4 1325400064
ASGNF4
ADDRLP4 280
INDIRF4
ADDRLP4 284
INDIRF4
LTF4 $216
ADDRLP4 276
ADDRLP4 280
INDIRF4
ADDRLP4 284
INDIRF4
SUBF4
CVFI4 4
CVIU4 4
CNSTU4 2147483648
ADDU4
ASGNU4
ADDRGP4 $217
JUMPV
LABELV $216
ADDRLP4 276
ADDRLP4 280
INDIRF4
CVFI4 4
CVIU4 4
ASGNU4
LABELV $217
ADDRLP4 0+48+20
ADDRLP4 276
INDIRU4
CVUU1 4
ASGNU1
ADDRLP4 292
CNSTF4 1132396544
ADDRFP4 24
INDIRP4
CNSTI4 4
ADDP4
INDIRF4
MULF4
ASGNF4
ADDRLP4 296
CNSTF4 1325400064
ASGNF4
ADDRLP4 292
INDIRF4
ADDRLP4 296
INDIRF4
LTF4 $222
ADDRLP4 288
ADDRLP4 292
INDIRF4
ADDRLP4 296
INDIRF4
SUBF4
CVFI4 4
CVIU4 4
CNSTU4 2147483648
ADDU4
ASGNU4
ADDRGP4 $223
JUMPV
LABELV $222
ADDRLP4 288
ADDRLP4 292
INDIRF4
CVFI4 4
CVIU4 4
ASGNU4
LABELV $223
ADDRLP4 0+48+20+1
ADDRLP4 288
INDIRU4
CVUU1 4
ASGNU1
ADDRLP4 304
CNSTF4 1132396544
ADDRFP4 24
INDIRP4
CNSTI4 8
ADDP4
INDIRF4
MULF4
ASGNF4
ADDRLP4 308
CNSTF4 1325400064
ASGNF4
ADDRLP4 304
INDIRF4
ADDRLP4 308
INDIRF4
LTF4 $228
ADDRLP4 300
ADDRLP4 304
INDIRF4
ADDRLP4 308
INDIRF4
SUBF4
CVFI4 4
CVIU4 4
CNSTU4 2147483648
ADDU4
ASGNU4
ADDRGP4 $229
JUMPV
LABELV $228
ADDRLP4 300
ADDRLP4 304
INDIRF4
CVFI4 4
CVIU4 4
ASGNU4
LABELV $229
ADDRLP4 0+48+20+2
ADDRLP4 300
INDIRU4
CVUU1 4
ASGNU1
ADDRLP4 0+48+20+3
CNSTU1 255
ASGNU1
ADDRLP4 0+72
ADDRLP4 116
INDIRF4
ADDRLP4 104
INDIRF4
ADDRFP4 16
INDIRF4
MULF4
ADDF4
ASGNF4
ADDRLP4 0+72+4
ADDRLP4 116+4
INDIRF4
ADDRLP4 104+4
INDIRF4
ADDRFP4 16
INDIRF4
MULF4
ADDF4
ASGNF4
ADDRLP4 0+72+8
ADDRLP4 116+8
INDIRF4
ADDRLP4 104+8
INDIRF4
ADDRFP4 16
INDIRF4
MULF4
ADDF4
ASGNF4
ADDRLP4 0+72+12
CNSTF4 0
ASGNF4
ADDRLP4 0+72+12+4
CNSTF4 1065353216
ASGNF4
ADDRLP4 316
CNSTF4 1132396544
ADDRFP4 24
INDIRP4
INDIRF4
MULF4
ASGNF4
ADDRLP4 320
CNSTF4 1325400064
ASGNF4
ADDRLP4 316
INDIRF4
ADDRLP4 320
INDIRF4
LTF4 $250
ADDRLP4 312
ADDRLP4 316
INDIRF4
ADDRLP4 320
INDIRF4
SUBF4
CVFI4 4
CVIU4 4
CNSTU4 2147483648
ADDU4
ASGNU4
ADDRGP4 $251
JUMPV
LABELV $250
ADDRLP4 312
ADDRLP4 316
INDIRF4
CVFI4 4
CVIU4 4
ASGNU4
LABELV $251
ADDRLP4 0+72+20
ADDRLP4 312
INDIRU4
CVUU1 4
ASGNU1
ADDRLP4 328
CNSTF4 1132396544
ADDRFP4 24
INDIRP4
CNSTI4 4
ADDP4
INDIRF4
MULF4
ASGNF4
ADDRLP4 332
CNSTF4 1325400064
ASGNF4
ADDRLP4 328
INDIRF4
ADDRLP4 332
INDIRF4
LTF4 $256
ADDRLP4 324
ADDRLP4 328
INDIRF4
ADDRLP4 332
INDIRF4
SUBF4
CVFI4 4
CVIU4 4
CNSTU4 2147483648
ADDU4
ASGNU4
ADDRGP4 $257
JUMPV
LABELV $256
ADDRLP4 324
ADDRLP4 328
INDIRF4
CVFI4 4
CVIU4 4
ASGNU4
LABELV $257
ADDRLP4 0+72+20+1
ADDRLP4 324
INDIRU4
CVUU1 4
ASGNU1
ADDRLP4 340
CNSTF4 1132396544
ADDRFP4 24
INDIRP4
CNSTI4 8
ADDP4
INDIRF4
MULF4
ASGNF4
ADDRLP4 344
CNSTF4 1325400064
ASGNF4
ADDRLP4 340
INDIRF4
ADDRLP4 344
INDIRF4
LTF4 $262
ADDRLP4 336
ADDRLP4 340
INDIRF4
ADDRLP4 344
INDIRF4
SUBF4
CVFI4 4
CVIU4 4
CNSTU4 2147483648
ADDU4
ASGNU4
ADDRGP4 $263
JUMPV
LABELV $262
ADDRLP4 336
ADDRLP4 340
INDIRF4
CVFI4 4
CVIU4 4
ASGNU4
LABELV $263
ADDRLP4 0+72+20+2
ADDRLP4 336
INDIRU4
CVUU1 4
ASGNU1
ADDRLP4 0+72+20+3
CNSTU1 255
ASGNU1
ADDRFP4 20
INDIRI4
ARGI4
CNSTI4 4
ARGI4
ADDRLP4 0
ARGP4
ADDRGP4 trap_R_AddPolyToScene
CALLV
pop
LABELV $114
ADDRLP4 96
ADDRLP4 96
INDIRI4
CNSTI4 1
ADDI4
ASGNI4
LABELV $116
ADDRLP4 96
INDIRI4
CNSTI4 1204
ADDRFP4 0
INDIRI4
MULI4
ADDRGP4 cg_trails+1200
ADDP4
INDIRI4
CNSTI4 1
SUBI4
LTI4 $113
LABELV $95
endproc CG_Trail 348 12
bss
align 4
LABELV cg_trails
skip 1232896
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
import CG_Music_GetMilliseconds
import CG_Music_FadeNext
import CG_Music_NextTrack
import CG_Music_Play
import CG_Music_Update
import CG_Music_Start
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
