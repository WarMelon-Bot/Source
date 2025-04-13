export CG_BuildSolidList
code
proc CG_BuildSolidList 32 0
ADDRLP4 16
CNSTI4 0
ASGNI4
ADDRGP4 cg_numSolidEntities
ADDRLP4 16
INDIRI4
ASGNI4
ADDRGP4 cg_numTriggerEntities
ADDRLP4 16
INDIRI4
ASGNI4
ADDRGP4 cg+44
INDIRP4
CVPU4 4
CNSTU4 0
EQU4 $88
ADDRLP4 20
CNSTI4 0
ASGNI4
ADDRGP4 cg+138584
INDIRI4
ADDRLP4 20
INDIRI4
NEI4 $88
ADDRGP4 cg+138580
INDIRI4
ADDRLP4 20
INDIRI4
NEI4 $88
ADDRLP4 12
ADDRGP4 cg+44
INDIRP4
ASGNP4
ADDRGP4 $89
JUMPV
LABELV $88
ADDRLP4 12
ADDRGP4 cg+40
INDIRP4
ASGNP4
LABELV $89
ADDRLP4 8
CNSTI4 0
ASGNI4
ADDRGP4 $98
JUMPV
LABELV $95
ADDRLP4 0
CNSTI4 1524
CNSTI4 264
ADDRLP4 8
INDIRI4
MULI4
ADDRLP4 12
INDIRP4
CNSTI4 1672
ADDP4
ADDP4
INDIRI4
MULI4
ADDRGP4 cg_entities
ADDP4
ASGNP4
ADDRLP4 4
ADDRLP4 0
INDIRP4
ASGNP4
ADDRLP4 24
ADDRLP4 4
INDIRP4
CNSTI4 4
ADDP4
INDIRI4
ASGNI4
ADDRLP4 24
INDIRI4
CNSTI4 2
EQI4 $102
ADDRLP4 24
INDIRI4
CNSTI4 8
EQI4 $102
ADDRLP4 24
INDIRI4
CNSTI4 9
NEI4 $99
LABELV $102
ADDRGP4 cg_numTriggerEntities
INDIRI4
CNSTI4 2
LSHI4
ADDRGP4 cg_triggerEntities
ADDP4
ADDRLP4 0
INDIRP4
ASGNP4
ADDRLP4 28
ADDRGP4 cg_numTriggerEntities
ASGNP4
ADDRLP4 28
INDIRP4
ADDRLP4 28
INDIRP4
INDIRI4
CNSTI4 1
ADDI4
ASGNI4
ADDRGP4 $96
JUMPV
LABELV $99
ADDRLP4 0
INDIRP4
CNSTI4 476
ADDP4
INDIRI4
CNSTI4 0
EQI4 $103
ADDRGP4 cg_numSolidEntities
INDIRI4
CNSTI4 2
LSHI4
ADDRGP4 cg_solidEntities
ADDP4
ADDRLP4 0
INDIRP4
ASGNP4
ADDRLP4 28
ADDRGP4 cg_numSolidEntities
ASGNP4
ADDRLP4 28
INDIRP4
ADDRLP4 28
INDIRP4
INDIRI4
CNSTI4 1
ADDI4
ASGNI4
LABELV $103
LABELV $96
ADDRLP4 8
ADDRLP4 8
INDIRI4
CNSTI4 1
ADDI4
ASGNI4
LABELV $98
ADDRLP4 8
INDIRI4
ADDRLP4 12
INDIRP4
CNSTI4 1668
ADDP4
INDIRI4
LTI4 $95
LABELV $87
endproc CG_BuildSolidList 32 0
proc CG_ClipMoveToEntities 152 36
ADDRFP4 0
ADDRFP4 0
INDIRP4
ASGNP4
ADDRFP4 4
ADDRFP4 4
INDIRP4
ASGNP4
ADDRFP4 8
ADDRFP4 8
INDIRP4
ASGNP4
ADDRFP4 12
ADDRFP4 12
INDIRP4
ASGNP4
ADDRFP4 16
ADDRFP4 16
INDIRI4
ASGNI4
ADDRFP4 20
ADDRFP4 20
INDIRI4
ASGNI4
ADDRFP4 24
ADDRFP4 24
INDIRP4
ASGNP4
ADDRLP4 64
CNSTI4 0
ASGNI4
ADDRGP4 $109
JUMPV
LABELV $106
ADDRLP4 60
ADDRLP4 64
INDIRI4
CNSTI4 2
LSHI4
ADDRGP4 cg_solidEntities
ADDP4
INDIRP4
ASGNP4
ADDRLP4 0
ADDRLP4 60
INDIRP4
ASGNP4
ADDRLP4 0
INDIRP4
INDIRI4
ADDRFP4 16
INDIRI4
NEI4 $110
ADDRGP4 $107
JUMPV
LABELV $110
ADDRLP4 0
INDIRP4
CNSTI4 212
ADDP4
INDIRI4
CNSTI4 16777215
NEI4 $112
ADDRLP4 0
INDIRP4
CNSTI4 196
ADDP4
INDIRI4
ARGI4
ADDRLP4 132
ADDRGP4 trap_CM_InlineModel
CALLI4
ASGNI4
ADDRLP4 68
ADDRLP4 132
INDIRI4
ASGNI4
ADDRLP4 108
ADDRLP4 60
INDIRP4
CNSTI4 1492
ADDP4
INDIRB
ASGNB 12
ADDRLP4 60
INDIRP4
ARGP4
ADDRLP4 60
INDIRP4
CNSTI4 12
ADDP4
ARGP4
ADDRGP4 cg+138604
INDIRI4
ARGI4
ADDRLP4 96
ARGP4
ADDRGP4 BG_EvaluateTrajectory
CALLV
pop
ADDRGP4 $113
JUMPV
LABELV $112
ADDRLP4 132
ADDRLP4 0
INDIRP4
CNSTI4 212
ADDP4
ASGNP4
ADDRLP4 136
CNSTI4 255
ASGNI4
ADDRLP4 120
ADDRLP4 132
INDIRP4
INDIRI4
ADDRLP4 136
INDIRI4
BANDI4
ASGNI4
ADDRLP4 124
ADDRLP4 132
INDIRP4
INDIRI4
CNSTI4 8
RSHI4
ADDRLP4 136
INDIRI4
BANDI4
ASGNI4
ADDRLP4 128
ADDRLP4 132
INDIRP4
INDIRI4
CNSTI4 16
RSHI4
ADDRLP4 136
INDIRI4
BANDI4
CNSTI4 32
SUBI4
ASGNI4
ADDRLP4 140
ADDRLP4 120
INDIRI4
NEGI4
CVIF4 4
ASGNF4
ADDRLP4 72+4
ADDRLP4 140
INDIRF4
ASGNF4
ADDRLP4 72
ADDRLP4 140
INDIRF4
ASGNF4
ADDRLP4 144
ADDRLP4 120
INDIRI4
CVIF4 4
ASGNF4
ADDRLP4 84+4
ADDRLP4 144
INDIRF4
ASGNF4
ADDRLP4 84
ADDRLP4 144
INDIRF4
ASGNF4
ADDRLP4 72+8
ADDRLP4 124
INDIRI4
NEGI4
CVIF4 4
ASGNF4
ADDRLP4 84+8
ADDRLP4 128
INDIRI4
CVIF4 4
ASGNF4
ADDRLP4 72
ARGP4
ADDRLP4 84
ARGP4
ADDRLP4 148
ADDRGP4 trap_CM_TempBoxModel
CALLI4
ASGNI4
ADDRLP4 68
ADDRLP4 148
INDIRI4
ASGNI4
ADDRLP4 108
ADDRGP4 vec3_origin
INDIRB
ASGNB 12
ADDRLP4 96
ADDRLP4 60
INDIRP4
CNSTI4 1480
ADDP4
INDIRB
ASGNB 12
LABELV $113
ADDRLP4 4
ARGP4
ADDRFP4 0
INDIRP4
ARGP4
ADDRFP4 12
INDIRP4
ARGP4
ADDRFP4 4
INDIRP4
ARGP4
ADDRFP4 8
INDIRP4
ARGP4
ADDRLP4 68
INDIRI4
ARGI4
ADDRFP4 20
INDIRI4
ARGI4
ADDRLP4 96
ARGP4
ADDRLP4 108
ARGP4
ADDRGP4 trap_CM_TransformedBoxTrace
CALLV
pop
ADDRLP4 4
INDIRI4
CNSTI4 0
NEI4 $122
ADDRLP4 4+8
INDIRF4
ADDRFP4 24
INDIRP4
CNSTI4 8
ADDP4
INDIRF4
GEF4 $119
LABELV $122
ADDRLP4 4+52
ADDRLP4 0
INDIRP4
INDIRI4
ASGNI4
ADDRFP4 24
INDIRP4
ADDRLP4 4
INDIRB
ASGNB 56
ADDRGP4 $120
JUMPV
LABELV $119
ADDRLP4 4+4
INDIRI4
CNSTI4 0
EQI4 $124
ADDRFP4 24
INDIRP4
CNSTI4 4
ADDP4
CNSTI4 1
ASGNI4
LABELV $124
LABELV $120
ADDRFP4 24
INDIRP4
INDIRI4
CNSTI4 0
EQI4 $127
ADDRGP4 $105
JUMPV
LABELV $127
LABELV $107
ADDRLP4 64
ADDRLP4 64
INDIRI4
CNSTI4 1
ADDI4
ASGNI4
LABELV $109
ADDRLP4 64
INDIRI4
ADDRGP4 cg_numSolidEntities
INDIRI4
LTI4 $106
LABELV $105
endproc CG_ClipMoveToEntities 152 36
export CG_Trace
proc CG_Trace 60 28
ADDRLP4 0
ARGP4
ADDRFP4 4
INDIRP4
ARGP4
ADDRFP4 16
INDIRP4
ARGP4
ADDRFP4 8
INDIRP4
ARGP4
ADDRFP4 12
INDIRP4
ARGP4
CNSTI4 0
ARGI4
ADDRFP4 24
INDIRI4
ARGI4
ADDRGP4 trap_CM_BoxTrace
CALLV
pop
ADDRLP4 0+8
INDIRF4
CNSTF4 1065353216
EQF4 $133
ADDRLP4 56
CNSTI4 1022
ASGNI4
ADDRGP4 $134
JUMPV
LABELV $133
ADDRLP4 56
CNSTI4 1023
ASGNI4
LABELV $134
ADDRLP4 0+52
ADDRLP4 56
INDIRI4
ASGNI4
ADDRFP4 4
INDIRP4
ARGP4
ADDRFP4 8
INDIRP4
ARGP4
ADDRFP4 12
INDIRP4
ARGP4
ADDRFP4 16
INDIRP4
ARGP4
ADDRFP4 20
INDIRI4
ARGI4
ADDRFP4 24
INDIRI4
ARGI4
ADDRLP4 0
ARGP4
ADDRGP4 CG_ClipMoveToEntities
CALLV
pop
ADDRFP4 0
INDIRP4
ADDRLP4 0
INDIRB
ASGNB 56
LABELV $129
endproc CG_Trace 60 28
export CG_SmoothTrace
proc CG_SmoothTrace 0 28
ADDRGP4 cg+138604
ADDRGP4 cg+138596
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
ARGP4
ADDRFP4 4
INDIRP4
ARGP4
ADDRFP4 8
INDIRP4
ARGP4
ADDRFP4 12
INDIRP4
ARGP4
ADDRFP4 16
INDIRP4
ARGP4
ADDRFP4 20
INDIRI4
ARGI4
ADDRFP4 24
INDIRI4
ARGI4
ADDRGP4 CG_Trace
CALLV
pop
ADDRGP4 cg+138604
ADDRGP4 cg+138596
INDIRI4
ASGNI4
LABELV $135
endproc CG_SmoothTrace 0 28
export CG_PointContents
proc CG_PointContents 36 16
ADDRFP4 0
ADDRFP4 0
INDIRP4
ASGNP4
ADDRFP4 4
ADDRFP4 4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
ARGP4
CNSTI4 0
ARGI4
ADDRLP4 20
ADDRGP4 trap_CM_PointContents
CALLI4
ASGNI4
ADDRLP4 16
ADDRLP4 20
INDIRI4
ASGNI4
ADDRLP4 8
CNSTI4 0
ASGNI4
ADDRGP4 $144
JUMPV
LABELV $141
ADDRLP4 4
ADDRLP4 8
INDIRI4
CNSTI4 2
LSHI4
ADDRGP4 cg_solidEntities
ADDP4
INDIRP4
ASGNP4
ADDRLP4 0
ADDRLP4 4
INDIRP4
ASGNP4
ADDRLP4 0
INDIRP4
INDIRI4
ADDRFP4 4
INDIRI4
NEI4 $145
ADDRGP4 $142
JUMPV
LABELV $145
ADDRLP4 0
INDIRP4
CNSTI4 212
ADDP4
INDIRI4
CNSTI4 16777215
EQI4 $147
ADDRGP4 $142
JUMPV
LABELV $147
ADDRLP4 0
INDIRP4
CNSTI4 196
ADDP4
INDIRI4
ARGI4
ADDRLP4 24
ADDRGP4 trap_CM_InlineModel
CALLI4
ASGNI4
ADDRLP4 12
ADDRLP4 24
INDIRI4
ASGNI4
ADDRLP4 12
INDIRI4
CNSTI4 0
NEI4 $149
ADDRGP4 $142
JUMPV
LABELV $149
ADDRFP4 0
INDIRP4
ARGP4
ADDRLP4 12
INDIRI4
ARGI4
ADDRLP4 4
INDIRP4
CNSTI4 1480
ADDP4
ARGP4
ADDRLP4 4
INDIRP4
CNSTI4 1492
ADDP4
ARGP4
ADDRLP4 32
ADDRGP4 trap_CM_TransformedPointContents
CALLI4
ASGNI4
ADDRLP4 16
ADDRLP4 16
INDIRI4
ADDRLP4 32
INDIRI4
BORI4
ASGNI4
LABELV $142
ADDRLP4 8
ADDRLP4 8
INDIRI4
CNSTI4 1
ADDI4
ASGNI4
LABELV $144
ADDRLP4 8
INDIRI4
ADDRGP4 cg_numSolidEntities
INDIRI4
LTI4 $141
ADDRLP4 16
INDIRI4
RETI4
LABELV $140
endproc CG_PointContents 36 16
proc CG_InterpolatePlayerState 76 12
ADDRFP4 0
ADDRFP4 0
INDIRI4
ASGNI4
ADDRLP4 12
ADDRGP4 cg+138628
ASGNP4
ADDRLP4 4
ADDRGP4 cg+40
INDIRP4
ASGNP4
ADDRLP4 8
ADDRGP4 cg+44
INDIRP4
ASGNP4
ADDRLP4 12
INDIRP4
ADDRGP4 cg+40
INDIRP4
CNSTI4 44
ADDP4
INDIRB
ASGNB 1624
ADDRFP4 0
INDIRI4
CNSTI4 0
EQI4 $156
ADDRLP4 52
ADDRGP4 trap_GetCurrentCmdNumber
CALLI4
ASGNI4
ADDRLP4 48
ADDRLP4 52
INDIRI4
ASGNI4
ADDRLP4 48
INDIRI4
ARGI4
ADDRLP4 20
ARGP4
ADDRGP4 trap_GetUserCmd
CALLI4
pop
ADDRLP4 12
INDIRP4
ARGP4
ADDRLP4 20
ARGP4
ADDRGP4 PM_UpdateViewAngles
CALLV
pop
LABELV $156
ADDRGP4 cg+138584
INDIRI4
CNSTI4 0
EQI4 $158
ADDRGP4 $151
JUMPV
LABELV $158
ADDRLP4 8
INDIRP4
CVPU4 4
CNSTU4 0
EQU4 $163
ADDRLP4 24
CNSTI4 8
ASGNI4
ADDRLP4 8
INDIRP4
ADDRLP4 24
INDIRI4
ADDP4
INDIRI4
ADDRLP4 4
INDIRP4
ADDRLP4 24
INDIRI4
ADDP4
INDIRI4
GTI4 $161
LABELV $163
ADDRGP4 $151
JUMPV
LABELV $161
ADDRLP4 32
CNSTI4 8
ASGNI4
ADDRLP4 36
ADDRLP4 4
INDIRP4
ADDRLP4 32
INDIRI4
ADDP4
INDIRI4
ASGNI4
ADDRLP4 16
ADDRGP4 cg+138596
INDIRI4
ADDRLP4 36
INDIRI4
SUBI4
CVIF4 4
ADDRLP4 8
INDIRP4
ADDRLP4 32
INDIRI4
ADDP4
INDIRI4
ADDRLP4 36
INDIRI4
SUBI4
CVIF4 4
DIVF4
ASGNF4
ADDRLP4 44
CNSTI4 52
ASGNI4
ADDRLP4 0
ADDRLP4 8
INDIRP4
ADDRLP4 44
INDIRI4
ADDP4
INDIRI4
ASGNI4
ADDRLP4 0
INDIRI4
ADDRLP4 4
INDIRP4
ADDRLP4 44
INDIRI4
ADDP4
INDIRI4
GEI4 $165
ADDRLP4 0
ADDRLP4 0
INDIRI4
CNSTI4 256
ADDI4
ASGNI4
LABELV $165
ADDRLP4 48
ADDRLP4 4
INDIRP4
CNSTI4 52
ADDP4
INDIRI4
ASGNI4
ADDRLP4 12
INDIRP4
CNSTI4 8
ADDP4
ADDRLP4 48
INDIRI4
CVIF4 4
ADDRLP4 16
INDIRF4
ADDRLP4 0
INDIRI4
ADDRLP4 48
INDIRI4
SUBI4
CVIF4 4
MULF4
ADDF4
CVFI4 4
ASGNI4
ADDRLP4 0
CNSTI4 0
ASGNI4
LABELV $167
ADDRLP4 52
ADDRLP4 0
INDIRI4
CNSTI4 2
LSHI4
ASGNI4
ADDRLP4 56
CNSTI4 64
ASGNI4
ADDRLP4 60
ADDRLP4 52
INDIRI4
ADDRLP4 4
INDIRP4
ADDRLP4 56
INDIRI4
ADDP4
ADDP4
INDIRF4
ASGNF4
ADDRLP4 52
INDIRI4
ADDRLP4 12
INDIRP4
CNSTI4 20
ADDP4
ADDP4
ADDRLP4 60
INDIRF4
ADDRLP4 16
INDIRF4
ADDRLP4 52
INDIRI4
ADDRLP4 8
INDIRP4
ADDRLP4 56
INDIRI4
ADDP4
ADDP4
INDIRF4
ADDRLP4 60
INDIRF4
SUBF4
MULF4
ADDF4
ASGNF4
ADDRFP4 0
INDIRI4
CNSTI4 0
NEI4 $171
ADDRLP4 64
ADDRLP4 0
INDIRI4
CNSTI4 2
LSHI4
ASGNI4
ADDRLP4 68
CNSTI4 192
ASGNI4
ADDRLP4 64
INDIRI4
ADDRLP4 4
INDIRP4
ADDRLP4 68
INDIRI4
ADDP4
ADDP4
INDIRF4
ARGF4
ADDRLP4 64
INDIRI4
ADDRLP4 8
INDIRP4
ADDRLP4 68
INDIRI4
ADDP4
ADDP4
INDIRF4
ARGF4
ADDRLP4 16
INDIRF4
ARGF4
ADDRLP4 72
ADDRGP4 LerpAngle
CALLF4
ASGNF4
ADDRLP4 64
INDIRI4
ADDRLP4 12
INDIRP4
CNSTI4 148
ADDP4
ADDP4
ADDRLP4 72
INDIRF4
ASGNF4
LABELV $171
ADDRLP4 64
ADDRLP4 0
INDIRI4
CNSTI4 2
LSHI4
ASGNI4
ADDRLP4 68
CNSTI4 76
ASGNI4
ADDRLP4 72
ADDRLP4 64
INDIRI4
ADDRLP4 4
INDIRP4
ADDRLP4 68
INDIRI4
ADDP4
ADDP4
INDIRF4
ASGNF4
ADDRLP4 64
INDIRI4
ADDRLP4 12
INDIRP4
CNSTI4 32
ADDP4
ADDP4
ADDRLP4 72
INDIRF4
ADDRLP4 16
INDIRF4
ADDRLP4 64
INDIRI4
ADDRLP4 8
INDIRP4
ADDRLP4 68
INDIRI4
ADDP4
ADDP4
INDIRF4
ADDRLP4 72
INDIRF4
SUBF4
MULF4
ADDF4
ASGNF4
LABELV $168
ADDRLP4 0
ADDRLP4 0
INDIRI4
CNSTI4 1
ADDI4
ASGNI4
ADDRLP4 0
INDIRI4
CNSTI4 3
LTI4 $167
LABELV $151
endproc CG_InterpolatePlayerState 76 12
proc CG_TouchItem 0 0
LABELV $173
endproc CG_TouchItem 0 0
proc CG_TouchTriggerPrediction 88 28
ADDRGP4 cg+138628+688+4
INDIRI4
CNSTI4 0
GTI4 $175
ADDRGP4 $174
JUMPV
LABELV $175
ADDRGP4 cg+138628+4
INDIRI4
CNSTI4 2
NEI4 $183
ADDRLP4 76
CNSTI4 1
ASGNI4
ADDRGP4 $184
JUMPV
LABELV $183
ADDRLP4 76
CNSTI4 0
ASGNI4
LABELV $184
ADDRLP4 72
ADDRLP4 76
INDIRI4
ASGNI4
ADDRLP4 80
CNSTI4 0
ASGNI4
ADDRGP4 cg+138628+4
INDIRI4
ADDRLP4 80
INDIRI4
EQI4 $185
ADDRLP4 72
INDIRI4
ADDRLP4 80
INDIRI4
NEI4 $185
ADDRGP4 $174
JUMPV
LABELV $185
ADDRLP4 4
CNSTI4 0
ASGNI4
ADDRGP4 $192
JUMPV
LABELV $189
ADDRLP4 12
ADDRLP4 4
INDIRI4
CNSTI4 2
LSHI4
ADDRGP4 cg_triggerEntities
ADDP4
INDIRP4
ASGNP4
ADDRLP4 0
ADDRLP4 12
INDIRP4
ASGNP4
ADDRLP4 0
INDIRP4
CNSTI4 4
ADDP4
INDIRI4
CNSTI4 2
NEI4 $193
ADDRLP4 72
INDIRI4
CNSTI4 0
NEI4 $193
ADDRLP4 12
INDIRP4
ARGP4
ADDRGP4 CG_TouchItem
CALLV
pop
ADDRGP4 $190
JUMPV
LABELV $193
ADDRLP4 0
INDIRP4
CNSTI4 212
ADDP4
INDIRI4
CNSTI4 16777215
EQI4 $195
ADDRGP4 $190
JUMPV
LABELV $195
ADDRLP4 0
INDIRP4
CNSTI4 196
ADDP4
INDIRI4
ARGI4
ADDRLP4 84
ADDRGP4 trap_CM_InlineModel
CALLI4
ASGNI4
ADDRLP4 8
ADDRLP4 84
INDIRI4
ASGNI4
ADDRLP4 8
INDIRI4
CNSTI4 0
NEI4 $197
ADDRGP4 $190
JUMPV
LABELV $197
ADDRLP4 16
ARGP4
ADDRGP4 cg+138628+20
ARGP4
ADDRGP4 cg+138628+20
ARGP4
ADDRGP4 cg_pmove+196
ARGP4
ADDRGP4 cg_pmove+208
ARGP4
ADDRLP4 8
INDIRI4
ARGI4
CNSTI4 -1
ARGI4
ADDRGP4 trap_CM_BoxTrace
CALLV
pop
ADDRLP4 16+4
INDIRI4
CNSTI4 0
NEI4 $205
ADDRGP4 $190
JUMPV
LABELV $205
ADDRLP4 0
INDIRP4
CNSTI4 4
ADDP4
INDIRI4
CNSTI4 9
NEI4 $208
ADDRGP4 cg+138624
CNSTI4 1
ASGNI4
ADDRGP4 $209
JUMPV
LABELV $208
ADDRLP4 0
INDIRP4
CNSTI4 4
ADDP4
INDIRI4
CNSTI4 8
NEI4 $211
ADDRGP4 cg+138628
ARGP4
ADDRLP4 0
INDIRP4
ARGP4
ADDRGP4 BG_TouchJumpPad
CALLV
pop
LABELV $211
LABELV $209
LABELV $190
ADDRLP4 4
ADDRLP4 4
INDIRI4
CNSTI4 1
ADDI4
ASGNI4
LABELV $192
ADDRLP4 4
INDIRI4
ADDRGP4 cg_numTriggerEntities
INDIRI4
LTI4 $189
ADDRGP4 cg+138628+1616
INDIRI4
ADDRGP4 cg+138628+1612
INDIRI4
EQI4 $214
ADDRGP4 cg+138628+1616
CNSTI4 0
ASGNI4
ADDRGP4 cg+138628+1592
CNSTI4 0
ASGNI4
LABELV $214
LABELV $174
endproc CG_TouchTriggerPrediction 88 28
export CG_PredictPlayerState
proc CG_PredictPlayerState 1752 20
ADDRGP4 cg+138624
CNSTI4 0
ASGNI4
ADDRGP4 cg+141776
INDIRI4
CNSTI4 0
NEI4 $226
ADDRGP4 cg+141776
CNSTI4 1
ASGNI4
ADDRGP4 cg+138628
ADDRGP4 cg+40
INDIRP4
CNSTI4 44
ADDP4
INDIRB
ASGNB 1624
LABELV $226
ADDRLP4 1692
CNSTI4 0
ASGNI4
ADDRGP4 cg+12
INDIRI4
ADDRLP4 1692
INDIRI4
NEI4 $238
ADDRGP4 cg+40
INDIRP4
CNSTI4 56
ADDP4
INDIRI4
CNSTI4 4096
BANDI4
ADDRLP4 1692
INDIRI4
NEI4 $238
ADDRGP4 cg+40
INDIRP4
CNSTI4 244
ADDP4
INDIRI4
ADDRLP4 1692
INDIRI4
LEI4 $232
LABELV $238
CNSTI4 0
ARGI4
ADDRGP4 CG_InterpolatePlayerState
CALLV
pop
ADDRGP4 $224
JUMPV
LABELV $232
ADDRGP4 cg_pmove
ADDRGP4 cg+138628
ASGNP4
ADDRGP4 cg_pmove+244
ADDRGP4 CG_Trace
ASGNP4
ADDRGP4 cg_pmove+248
ADDRGP4 CG_PointContents
ASGNP4
ADDRGP4 cg_pmove+32
CNSTI4 33619969
ASGNI4
ADDRGP4 cg+40
INDIRP4
CNSTI4 864
ADDP4
INDIRI4
CNSTI4 3
NEI4 $243
ADDRLP4 1696
ADDRGP4 cg_pmove+32
ASGNP4
ADDRLP4 1696
INDIRP4
ADDRLP4 1696
INDIRP4
INDIRI4
CNSTI4 -33554433
BANDI4
ASGNI4
LABELV $243
ADDRGP4 cgs+31464
INDIRI4
CNSTI4 32
BANDI4
CNSTI4 0
LEI4 $250
ADDRLP4 1696
CNSTI4 1
ASGNI4
ADDRGP4 $251
JUMPV
LABELV $250
ADDRLP4 1696
CNSTI4 0
ASGNI4
LABELV $251
ADDRGP4 cg_pmove+40
ADDRLP4 1696
INDIRI4
ASGNI4
ADDRLP4 4
ADDRGP4 cg+138628
INDIRB
ASGNB 1624
ADDRLP4 1700
ADDRGP4 trap_GetCurrentCmdNumber
CALLI4
ASGNI4
ADDRLP4 1628
ADDRLP4 1700
INDIRI4
ASGNI4
ADDRLP4 0
ADDRLP4 1628
INDIRI4
CNSTI4 64
SUBI4
CNSTI4 1
ADDI4
ASGNI4
ADDRLP4 0
INDIRI4
ARGI4
ADDRLP4 1664
ARGP4
ADDRGP4 trap_GetUserCmd
CALLI4
pop
ADDRLP4 1704
ADDRLP4 1664
INDIRI4
ASGNI4
ADDRLP4 1704
INDIRI4
ADDRGP4 cg+40
INDIRP4
CNSTI4 44
ADDP4
INDIRI4
LEI4 $253
ADDRLP4 1704
INDIRI4
ADDRGP4 cg+138596
INDIRI4
GEI4 $253
ADDRGP4 cg_showmiss+12
INDIRI4
CNSTI4 0
EQI4 $224
ADDRGP4 $260
ARGP4
ADDRGP4 CG_Printf
CALLV
pop
ADDRGP4 $224
JUMPV
LABELV $253
ADDRLP4 1628
INDIRI4
ARGI4
ADDRLP4 1636
ARGP4
ADDRGP4 trap_GetUserCmd
CALLI4
pop
ADDRGP4 cg+44
INDIRP4
CVPU4 4
CNSTU4 0
EQU4 $261
ADDRLP4 1708
CNSTI4 0
ASGNI4
ADDRGP4 cg+138584
INDIRI4
ADDRLP4 1708
INDIRI4
NEI4 $261
ADDRGP4 cg+138580
INDIRI4
ADDRLP4 1708
INDIRI4
NEI4 $261
ADDRGP4 cg+138628
ADDRGP4 cg+44
INDIRP4
CNSTI4 44
ADDP4
INDIRB
ASGNB 1624
ADDRGP4 cg+138604
ADDRGP4 cg+44
INDIRP4
CNSTI4 8
ADDP4
INDIRI4
ASGNI4
ADDRGP4 $262
JUMPV
LABELV $261
ADDRGP4 cg+138628
ADDRGP4 cg+40
INDIRP4
CNSTI4 44
ADDP4
INDIRB
ASGNB 1624
ADDRGP4 cg+138604
ADDRGP4 cg+40
INDIRP4
CNSTI4 8
ADDP4
INDIRI4
ASGNI4
LABELV $262
ADDRGP4 pmove_msec+12
INDIRI4
CNSTI4 8
GEI4 $274
ADDRGP4 $277
ARGP4
ADDRGP4 $278
ARGP4
ADDRGP4 trap_Cvar_Set
CALLV
pop
ADDRGP4 $275
JUMPV
LABELV $274
ADDRGP4 pmove_msec+12
INDIRI4
CNSTI4 33
LEI4 $279
ADDRGP4 $277
ARGP4
ADDRGP4 $282
ARGP4
ADDRGP4 trap_Cvar_Set
CALLV
pop
LABELV $279
LABELV $275
ADDRGP4 cg_pmove+236
ADDRGP4 pmove_fixed+12
INDIRI4
ASGNI4
ADDRGP4 cg_pmove+240
ADDRGP4 pmove_msec+12
INDIRI4
ASGNI4
ADDRLP4 1632
CNSTI4 0
ASGNI4
ADDRLP4 0
ADDRLP4 1628
INDIRI4
CNSTI4 64
SUBI4
CNSTI4 1
ADDI4
ASGNI4
ADDRGP4 $290
JUMPV
LABELV $287
ADDRLP4 0
INDIRI4
ARGI4
ADDRGP4 cg_pmove+4
ARGP4
ADDRGP4 trap_GetUserCmd
CALLI4
pop
ADDRGP4 cg_pmove+236
INDIRI4
CNSTI4 0
EQI4 $292
ADDRGP4 cg_pmove
INDIRP4
ARGP4
ADDRGP4 cg_pmove+4
ARGP4
ADDRGP4 PM_UpdateViewAngles
CALLV
pop
LABELV $292
ADDRGP4 cg_pmove+4
INDIRI4
ADDRGP4 cg+138628
INDIRI4
GTI4 $296
ADDRGP4 $288
JUMPV
LABELV $296
ADDRGP4 cg_pmove+4
INDIRI4
ADDRLP4 1636
INDIRI4
LEI4 $300
ADDRGP4 $288
JUMPV
LABELV $300
ADDRGP4 cg+138628
INDIRI4
ADDRLP4 4
INDIRI4
NEI4 $303
ADDRGP4 cg+138580
INDIRI4
CNSTI4 0
EQI4 $306
ADDRLP4 1728
CNSTF4 0
ASGNF4
ADDRGP4 cg+141784+8
ADDRLP4 1728
INDIRF4
ASGNF4
ADDRGP4 cg+141784+4
ADDRLP4 1728
INDIRF4
ASGNF4
ADDRGP4 cg+141784
ADDRLP4 1728
INDIRF4
ASGNF4
ADDRGP4 cg_showmiss+12
INDIRI4
CNSTI4 0
EQI4 $314
ADDRGP4 $317
ARGP4
ADDRGP4 CG_Printf
CALLV
pop
LABELV $314
ADDRGP4 cg+138580
CNSTI4 0
ASGNI4
ADDRGP4 $307
JUMPV
LABELV $306
ADDRGP4 cg+138628+20
ARGP4
ADDRGP4 cg+138628+72
INDIRI4
ARGI4
ADDRGP4 cg+138604
INDIRI4
ARGI4
ADDRGP4 cg+138600
INDIRI4
ARGI4
ADDRLP4 1728
ARGP4
ADDRGP4 CG_AdjustPositionForMover
CALLV
pop
ADDRGP4 cg_showmiss+12
INDIRI4
CNSTI4 0
EQI4 $325
ADDRLP4 4+20
ARGP4
ADDRLP4 1728
ARGP4
ADDRLP4 1740
ADDRGP4 VectorCompare
CALLI4
ASGNI4
ADDRLP4 1740
INDIRI4
CNSTI4 0
NEI4 $328
ADDRGP4 $331
ARGP4
ADDRGP4 CG_Printf
CALLV
pop
LABELV $328
LABELV $325
ADDRLP4 1712
ADDRLP4 4+20
INDIRF4
ADDRLP4 1728
INDIRF4
SUBF4
ASGNF4
ADDRLP4 1712+4
ADDRLP4 4+20+4
INDIRF4
ADDRLP4 1728+4
INDIRF4
SUBF4
ASGNF4
ADDRLP4 1712+8
ADDRLP4 4+20+8
INDIRF4
ADDRLP4 1728+8
INDIRF4
SUBF4
ASGNF4
ADDRLP4 1712
ARGP4
ADDRLP4 1740
ADDRGP4 VectorLength
CALLF4
ASGNF4
ADDRLP4 1724
ADDRLP4 1740
INDIRF4
ASGNF4
ADDRLP4 1724
INDIRF4
CNSTF4 1036831949
LEF4 $341
ADDRGP4 cg_showmiss+12
INDIRI4
CNSTI4 0
EQI4 $343
ADDRGP4 $346
ARGP4
ADDRLP4 1724
INDIRF4
ARGF4
ADDRGP4 CG_Printf
CALLV
pop
LABELV $343
ADDRGP4 cg_errorDecay+12
INDIRI4
CNSTI4 0
EQI4 $347
ADDRLP4 1748
ADDRGP4 cg+138596
INDIRI4
ADDRGP4 cg+141780
INDIRI4
SUBI4
ASGNI4
ADDRLP4 1744
ADDRGP4 cg_errorDecay+8
INDIRF4
ADDRLP4 1748
INDIRI4
CVIF4 4
SUBF4
ADDRGP4 cg_errorDecay+8
INDIRF4
DIVF4
ASGNF4
ADDRLP4 1744
INDIRF4
CNSTF4 0
GEF4 $354
ADDRLP4 1744
CNSTF4 0
ASGNF4
LABELV $354
ADDRLP4 1744
INDIRF4
CNSTF4 0
LEF4 $356
ADDRGP4 cg_showmiss+12
INDIRI4
CNSTI4 0
EQI4 $356
ADDRGP4 $359
ARGP4
ADDRLP4 1744
INDIRF4
ARGF4
ADDRGP4 CG_Printf
CALLV
pop
LABELV $356
ADDRGP4 cg+141784
ADDRGP4 cg+141784
INDIRF4
ADDRLP4 1744
INDIRF4
MULF4
ASGNF4
ADDRGP4 cg+141784+4
ADDRGP4 cg+141784+4
INDIRF4
ADDRLP4 1744
INDIRF4
MULF4
ASGNF4
ADDRGP4 cg+141784+8
ADDRGP4 cg+141784+8
INDIRF4
ADDRLP4 1744
INDIRF4
MULF4
ASGNF4
ADDRGP4 $348
JUMPV
LABELV $347
ADDRLP4 1744
CNSTF4 0
ASGNF4
ADDRGP4 cg+141784+8
ADDRLP4 1744
INDIRF4
ASGNF4
ADDRGP4 cg+141784+4
ADDRLP4 1744
INDIRF4
ASGNF4
ADDRGP4 cg+141784
ADDRLP4 1744
INDIRF4
ASGNF4
LABELV $348
ADDRGP4 cg+141784
ADDRLP4 1712
INDIRF4
ADDRGP4 cg+141784
INDIRF4
ADDF4
ASGNF4
ADDRGP4 cg+141784+4
ADDRLP4 1712+4
INDIRF4
ADDRGP4 cg+141784+4
INDIRF4
ADDF4
ASGNF4
ADDRGP4 cg+141784+8
ADDRLP4 1712+8
INDIRF4
ADDRGP4 cg+141784+8
INDIRF4
ADDF4
ASGNF4
ADDRGP4 cg+141780
ADDRGP4 cg+138600
INDIRI4
ASGNI4
LABELV $341
LABELV $307
LABELV $303
ADDRGP4 cg_pmove+44
CNSTI4 0
ASGNI4
ADDRGP4 cg_pmove+236
INDIRI4
CNSTI4 0
EQI4 $390
ADDRGP4 cg_pmove+4
ADDRGP4 cg_pmove+4
INDIRI4
ADDRGP4 pmove_msec+12
INDIRI4
ADDI4
CNSTI4 1
SUBI4
ADDRGP4 pmove_msec+12
INDIRI4
DIVI4
ADDRGP4 pmove_msec+12
INDIRI4
MULI4
ASGNI4
LABELV $390
ADDRGP4 cg_pmove
ARGP4
ADDRGP4 Pmove
CALLV
pop
ADDRLP4 1632
CNSTI4 1
ASGNI4
ADDRGP4 CG_TouchTriggerPrediction
CALLV
pop
LABELV $288
ADDRLP4 0
ADDRLP4 0
INDIRI4
CNSTI4 1
ADDI4
ASGNI4
LABELV $290
ADDRLP4 0
INDIRI4
ADDRLP4 1628
INDIRI4
LEI4 $287
ADDRGP4 cg_showmiss+12
INDIRI4
CNSTI4 1
LEI4 $398
ADDRGP4 $401
ARGP4
ADDRGP4 cg_pmove+4
INDIRI4
ARGI4
ADDRGP4 cg+138596
INDIRI4
ARGI4
ADDRGP4 CG_Printf
CALLV
pop
LABELV $398
ADDRLP4 1632
INDIRI4
CNSTI4 0
NEI4 $404
ADDRGP4 cg_showmiss+12
INDIRI4
CNSTI4 0
EQI4 $224
ADDRGP4 $409
ARGP4
ADDRGP4 CG_Printf
CALLV
pop
ADDRGP4 $224
JUMPV
LABELV $404
ADDRGP4 cg+138628+20
ARGP4
ADDRGP4 cg+138628+72
INDIRI4
ARGI4
ADDRGP4 cg+138604
INDIRI4
ARGI4
ADDRGP4 cg+138596
INDIRI4
ARGI4
ADDRGP4 cg+138628+20
ARGP4
ADDRGP4 CG_AdjustPositionForMover
CALLV
pop
ADDRGP4 cg_showmiss+12
INDIRI4
CNSTI4 0
EQI4 $418
ADDRGP4 cg+138628+104
INDIRI4
ADDRLP4 4+104
INDIRI4
CNSTI4 2
ADDI4
LEI4 $421
ADDRGP4 $426
ARGP4
ADDRGP4 CG_Printf
CALLV
pop
LABELV $421
LABELV $418
ADDRGP4 cg+138628
ARGP4
ADDRLP4 4
ARGP4
ADDRGP4 CG_TransitionPlayerState
CALLV
pop
ADDRGP4 cg_showmiss+12
INDIRI4
CNSTI4 0
EQI4 $428
ADDRGP4 cg+141796
INDIRI4
ADDRGP4 cg+138628+104
INDIRI4
LEI4 $431
ADDRGP4 $436
ARGP4
ADDRGP4 CG_Printf
CALLV
pop
ADDRGP4 cg+141796
ADDRGP4 cg+138628+104
INDIRI4
ASGNI4
LABELV $431
LABELV $428
ADDRGP4 cg+40
INDIRP4
CNSTI4 244
ADDP4
INDIRI4
CNSTI4 0
LEI4 $440
CNSTI4 0
ARGI4
ADDRGP4 CG_InterpolatePlayerState
CALLV
pop
LABELV $440
LABELV $224
endproc CG_PredictPlayerState 1752 20
bss
align 4
LABELV cg_triggerEntities
skip 1024
align 4
LABELV cg_numTriggerEntities
skip 4
align 4
LABELV cg_solidEntities
skip 1024
align 4
LABELV cg_numSolidEntities
skip 4
align 4
LABELV cg_pmove
skip 252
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
lit
align 1
LABELV $436
byte 1 87
byte 1 65
byte 1 82
byte 1 78
byte 1 73
byte 1 78
byte 1 71
byte 1 58
byte 1 32
byte 1 100
byte 1 111
byte 1 117
byte 1 98
byte 1 108
byte 1 101
byte 1 32
byte 1 101
byte 1 118
byte 1 101
byte 1 110
byte 1 116
byte 1 10
byte 1 0
align 1
LABELV $426
byte 1 87
byte 1 65
byte 1 82
byte 1 78
byte 1 73
byte 1 78
byte 1 71
byte 1 58
byte 1 32
byte 1 100
byte 1 114
byte 1 111
byte 1 112
byte 1 112
byte 1 101
byte 1 100
byte 1 32
byte 1 101
byte 1 118
byte 1 101
byte 1 110
byte 1 116
byte 1 10
byte 1 0
align 1
LABELV $409
byte 1 110
byte 1 111
byte 1 116
byte 1 32
byte 1 109
byte 1 111
byte 1 118
byte 1 101
byte 1 100
byte 1 10
byte 1 0
align 1
LABELV $401
byte 1 91
byte 1 37
byte 1 105
byte 1 32
byte 1 58
byte 1 32
byte 1 37
byte 1 105
byte 1 93
byte 1 32
byte 1 0
align 1
LABELV $359
byte 1 68
byte 1 111
byte 1 117
byte 1 98
byte 1 108
byte 1 101
byte 1 32
byte 1 112
byte 1 114
byte 1 101
byte 1 100
byte 1 105
byte 1 99
byte 1 116
byte 1 105
byte 1 111
byte 1 110
byte 1 32
byte 1 100
byte 1 101
byte 1 99
byte 1 97
byte 1 121
byte 1 58
byte 1 32
byte 1 37
byte 1 102
byte 1 10
byte 1 0
align 1
LABELV $346
byte 1 80
byte 1 114
byte 1 101
byte 1 100
byte 1 105
byte 1 99
byte 1 116
byte 1 105
byte 1 111
byte 1 110
byte 1 32
byte 1 109
byte 1 105
byte 1 115
byte 1 115
byte 1 58
byte 1 32
byte 1 37
byte 1 102
byte 1 10
byte 1 0
align 1
LABELV $331
byte 1 112
byte 1 114
byte 1 101
byte 1 100
byte 1 105
byte 1 99
byte 1 116
byte 1 105
byte 1 111
byte 1 110
byte 1 32
byte 1 101
byte 1 114
byte 1 114
byte 1 111
byte 1 114
byte 1 10
byte 1 0
align 1
LABELV $317
byte 1 80
byte 1 114
byte 1 101
byte 1 100
byte 1 105
byte 1 99
byte 1 116
byte 1 105
byte 1 111
byte 1 110
byte 1 84
byte 1 101
byte 1 108
byte 1 101
byte 1 112
byte 1 111
byte 1 114
byte 1 116
byte 1 10
byte 1 0
align 1
LABELV $282
byte 1 51
byte 1 51
byte 1 0
align 1
LABELV $278
byte 1 56
byte 1 0
align 1
LABELV $277
byte 1 112
byte 1 109
byte 1 111
byte 1 118
byte 1 101
byte 1 95
byte 1 109
byte 1 115
byte 1 101
byte 1 99
byte 1 0
align 1
LABELV $260
byte 1 101
byte 1 120
byte 1 99
byte 1 101
byte 1 101
byte 1 100
byte 1 101
byte 1 100
byte 1 32
byte 1 80
byte 1 65
byte 1 67
byte 1 75
byte 1 69
byte 1 84
byte 1 95
byte 1 66
byte 1 65
byte 1 67
byte 1 75
byte 1 85
byte 1 80
byte 1 32
byte 1 111
byte 1 110
byte 1 32
byte 1 99
byte 1 111
byte 1 109
byte 1 109
byte 1 97
byte 1 110
byte 1 100
byte 1 115
byte 1 10
byte 1 0
