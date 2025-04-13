export G_FindUserWeaponMask
code
proc G_FindUserWeaponMask 0 0
ADDRFP4 0
INDIRI4
CNSTI4 2
LSHI4
ADDRGP4 weaponPhysicsMasks
ADDP4
RETP4
LABELV $64
endproc G_FindUserWeaponMask 0 0
export G_FindUserWeaponData
proc G_FindUserWeaponData 4 0
ADDRLP4 0
CNSTI4 236
ASGNI4
ADDRLP4 0
INDIRI4
ADDRFP4 4
INDIRI4
MULI4
ADDRLP4 0
INDIRI4
SUBI4
CNSTI4 5664
ADDRFP4 0
INDIRI4
MULI4
ADDRGP4 weaponPhysicsDatabase
ADDP4
ADDP4
RETP4
LABELV $65
endproc G_FindUserWeaponData 4 0
export G_FindUserWeaponSpawnData
proc G_FindUserWeaponSpawnData 8 0
ADDRLP4 0
CNSTI4 236
ASGNI4
ADDRLP4 4
CNSTI4 1416
ASGNI4
ADDRLP4 0
INDIRI4
ADDRFP4 4
INDIRI4
MULI4
ADDRLP4 0
INDIRI4
SUBI4
ADDRLP4 4
INDIRI4
ADDI4
ADDRLP4 4
INDIRI4
ADDI4
CNSTI4 5664
ADDRFP4 0
INDIRI4
MULI4
ADDRGP4 weaponPhysicsDatabase
ADDP4
ADDP4
RETP4
LABELV $66
endproc G_FindUserWeaponSpawnData 8 0
export G_FindUserAltWeaponData
proc G_FindUserAltWeaponData 4 0
ADDRLP4 0
CNSTI4 236
ASGNI4
ADDRLP4 0
INDIRI4
ADDRFP4 4
INDIRI4
MULI4
ADDRLP4 0
INDIRI4
SUBI4
CNSTI4 1416
ADDI4
CNSTI4 5664
ADDRFP4 0
INDIRI4
MULI4
ADDRGP4 weaponPhysicsDatabase
ADDP4
ADDP4
RETP4
LABELV $67
endproc G_FindUserAltWeaponData 4 0
export G_FindUserAltWeaponSpawnData
proc G_FindUserAltWeaponSpawnData 8 0
ADDRLP4 0
CNSTI4 236
ASGNI4
ADDRLP4 4
CNSTI4 1416
ASGNI4
ADDRLP4 0
INDIRI4
ADDRFP4 4
INDIRI4
MULI4
ADDRLP4 0
INDIRI4
SUBI4
ADDRLP4 4
INDIRI4
ADDI4
ADDRLP4 4
INDIRI4
ADDI4
ADDRLP4 4
INDIRI4
ADDI4
CNSTI4 5664
ADDRFP4 0
INDIRI4
MULI4
ADDRGP4 weaponPhysicsDatabase
ADDP4
ADDP4
RETP4
LABELV $68
endproc G_FindUserAltWeaponSpawnData 8 0
export G_CheckSkills
proc G_CheckSkills 100 8
ADDRFP4 0
ADDRFP4 0
INDIRP4
ASGNP4
ADDRLP4 0
CNSTI4 1
ASGNI4
ADDRLP4 4
ADDRFP4 0
INDIRP4
CNSTI4 1560
ADDP4
ASGNP4
ADDRLP4 4
INDIRP4
ADDRLP4 4
INDIRP4
INDIRI4
CNSTI4 -2
BANDI4
ASGNI4
ADDRLP4 8
ADDRFP4 0
INDIRP4
CNSTI4 1560
ADDP4
ASGNP4
ADDRLP4 8
INDIRP4
ADDRLP4 8
INDIRP4
INDIRI4
CNSTI4 -3
BANDI4
ASGNI4
ADDRLP4 12
ADDRFP4 0
INDIRP4
CNSTI4 1560
ADDP4
ASGNP4
ADDRLP4 12
INDIRP4
ADDRLP4 12
INDIRP4
INDIRI4
CNSTI4 -5
BANDI4
ASGNI4
ADDRLP4 16
ADDRFP4 0
INDIRP4
CNSTI4 1560
ADDP4
ASGNP4
ADDRLP4 16
INDIRP4
ADDRLP4 16
INDIRP4
INDIRI4
CNSTI4 -9
BANDI4
ASGNI4
ADDRLP4 20
ADDRFP4 0
INDIRP4
CNSTI4 1560
ADDP4
ASGNP4
ADDRLP4 20
INDIRP4
ADDRLP4 20
INDIRP4
INDIRI4
CNSTI4 -17
BANDI4
ASGNI4
ADDRLP4 24
ADDRFP4 0
INDIRP4
CNSTI4 1560
ADDP4
ASGNP4
ADDRLP4 24
INDIRP4
ADDRLP4 24
INDIRP4
INDIRI4
CNSTI4 -33
BANDI4
ASGNI4
ADDRGP4 $71
JUMPV
LABELV $70
ADDRLP4 32
CNSTI4 1
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 136
ADDP4
INDIRI4
ARGI4
ADDRLP4 0
INDIRI4
ARGI4
ADDRLP4 36
ADDRGP4 G_FindUserWeaponData
CALLP4
ASGNP4
ADDRLP4 28
ADDRLP4 36
INDIRP4
ASGNP4
ADDRLP4 40
ADDRLP4 28
INDIRP4
CNSTI4 28
ADDP4
INDIRI4
ASGNI4
ADDRLP4 40
INDIRI4
CNSTI4 0
EQI4 $73
ADDRFP4 0
INDIRP4
CNSTI4 704
ADDP4
INDIRI4
ADDRLP4 40
INDIRI4
GEI4 $73
ADDRLP4 32
CNSTI4 0
ASGNI4
LABELV $73
ADDRLP4 44
ADDRLP4 28
INDIRP4
CNSTI4 32
ADDP4
INDIRI4
ASGNI4
ADDRLP4 44
INDIRI4
CNSTI4 0
EQI4 $75
ADDRFP4 0
INDIRP4
CNSTI4 688
ADDP4
INDIRI4
ADDRLP4 44
INDIRI4
GEI4 $75
ADDRLP4 32
CNSTI4 0
ASGNI4
LABELV $75
ADDRLP4 48
ADDRLP4 28
INDIRP4
CNSTI4 36
ADDP4
INDIRI4
ASGNI4
ADDRLP4 48
INDIRI4
CNSTI4 0
EQI4 $77
ADDRFP4 0
INDIRP4
CNSTI4 688
ADDP4
INDIRI4
ADDRLP4 48
INDIRI4
LEI4 $77
ADDRLP4 32
CNSTI4 0
ASGNI4
LABELV $77
ADDRLP4 52
ADDRLP4 28
INDIRP4
CNSTI4 48
ADDP4
INDIRI4
ASGNI4
ADDRLP4 52
INDIRI4
CNSTI4 0
EQI4 $79
ADDRFP4 0
INDIRP4
CNSTI4 692
ADDP4
INDIRI4
ADDRLP4 52
INDIRI4
GEI4 $79
ADDRLP4 32
CNSTI4 0
ASGNI4
LABELV $79
ADDRLP4 56
ADDRLP4 28
INDIRP4
CNSTI4 52
ADDP4
INDIRI4
ASGNI4
ADDRLP4 56
INDIRI4
CNSTI4 0
EQI4 $81
ADDRFP4 0
INDIRP4
CNSTI4 692
ADDP4
INDIRI4
ADDRLP4 56
INDIRI4
LEI4 $81
ADDRLP4 32
CNSTI4 0
ASGNI4
LABELV $81
ADDRLP4 60
ADDRLP4 28
INDIRP4
CNSTI4 40
ADDP4
INDIRI4
ASGNI4
ADDRLP4 60
INDIRI4
CNSTI4 0
EQI4 $83
ADDRFP4 0
INDIRP4
CNSTI4 696
ADDP4
INDIRI4
ADDRLP4 60
INDIRI4
GEI4 $83
ADDRLP4 32
CNSTI4 0
ASGNI4
LABELV $83
ADDRLP4 64
ADDRLP4 28
INDIRP4
CNSTI4 44
ADDP4
INDIRI4
ASGNI4
ADDRLP4 64
INDIRI4
CNSTI4 0
EQI4 $85
ADDRFP4 0
INDIRP4
CNSTI4 696
ADDP4
INDIRI4
ADDRLP4 64
INDIRI4
LEI4 $85
ADDRLP4 32
CNSTI4 0
ASGNI4
LABELV $85
ADDRLP4 68
ADDRLP4 28
INDIRP4
CNSTI4 56
ADDP4
INDIRI4
ASGNI4
ADDRLP4 68
INDIRI4
CNSTI4 0
EQI4 $87
ADDRFP4 0
INDIRP4
CNSTI4 748
ADDP4
INDIRI4
ADDRLP4 68
INDIRI4
CNSTI4 1
SUBI4
GEI4 $87
ADDRLP4 32
CNSTI4 0
ASGNI4
LABELV $87
ADDRLP4 72
ADDRLP4 28
INDIRP4
CNSTI4 60
ADDP4
INDIRI4
ASGNI4
ADDRLP4 72
INDIRI4
CNSTI4 0
EQI4 $89
ADDRFP4 0
INDIRP4
CNSTI4 748
ADDP4
INDIRI4
ADDRLP4 72
INDIRI4
CNSTI4 1
SUBI4
LEI4 $89
ADDRLP4 32
CNSTI4 0
ASGNI4
LABELV $89
ADDRLP4 76
ADDRLP4 28
INDIRP4
CNSTI4 64
ADDP4
INDIRI4
ASGNI4
ADDRLP4 76
INDIRI4
CNSTI4 0
EQI4 $91
ADDRFP4 0
INDIRP4
CNSTI4 752
ADDP4
INDIRI4
ADDRLP4 76
INDIRI4
CNSTI4 1
SUBI4
GEI4 $91
ADDRLP4 32
CNSTI4 0
ASGNI4
LABELV $91
ADDRLP4 80
ADDRLP4 28
INDIRP4
CNSTI4 68
ADDP4
INDIRI4
ASGNI4
ADDRLP4 80
INDIRI4
CNSTI4 0
EQI4 $93
ADDRFP4 0
INDIRP4
CNSTI4 752
ADDP4
INDIRI4
ADDRLP4 80
INDIRI4
CNSTI4 1
SUBI4
LEI4 $93
ADDRLP4 32
CNSTI4 0
ASGNI4
LABELV $93
ADDRLP4 84
CNSTI4 0
ASGNI4
ADDRLP4 28
INDIRP4
CNSTI4 72
ADDP4
INDIRI4
ADDRLP4 84
INDIRI4
EQI4 $95
ADDRFP4 0
INDIRP4
CNSTI4 292
ADDP4
INDIRI4
CNSTI4 33554432
BANDI4
ADDRLP4 84
INDIRI4
NEI4 $95
ADDRLP4 32
CNSTI4 0
ASGNI4
LABELV $95
ADDRLP4 88
CNSTI4 0
ASGNI4
ADDRLP4 28
INDIRP4
CNSTI4 76
ADDP4
INDIRI4
ADDRLP4 88
INDIRI4
EQI4 $97
ADDRFP4 0
INDIRP4
CNSTI4 292
ADDP4
INDIRI4
CNSTI4 128
BANDI4
ADDRLP4 88
INDIRI4
NEI4 $97
ADDRLP4 32
CNSTI4 0
ASGNI4
LABELV $97
ADDRLP4 92
CNSTI4 0
ASGNI4
ADDRLP4 28
INDIRP4
CNSTI4 80
ADDP4
INDIRI4
ADDRLP4 92
INDIRI4
EQI4 $99
ADDRFP4 0
INDIRP4
CNSTI4 292
ADDP4
INDIRI4
CNSTI4 134217728
BANDI4
ADDRLP4 92
INDIRI4
NEI4 $99
ADDRLP4 32
CNSTI4 0
ASGNI4
LABELV $99
ADDRLP4 32
INDIRI4
CNSTI4 0
EQI4 $101
ADDRLP4 0
INDIRI4
CNSTI4 1
NEI4 $103
ADDRLP4 96
ADDRFP4 0
INDIRP4
CNSTI4 1560
ADDP4
ASGNP4
ADDRLP4 96
INDIRP4
ADDRLP4 96
INDIRP4
INDIRI4
CNSTI4 1
BORI4
ASGNI4
LABELV $103
ADDRLP4 0
INDIRI4
CNSTI4 2
NEI4 $105
ADDRLP4 96
ADDRFP4 0
INDIRP4
CNSTI4 1560
ADDP4
ASGNP4
ADDRLP4 96
INDIRP4
ADDRLP4 96
INDIRP4
INDIRI4
CNSTI4 2
BORI4
ASGNI4
LABELV $105
ADDRLP4 0
INDIRI4
CNSTI4 3
NEI4 $107
ADDRLP4 96
ADDRFP4 0
INDIRP4
CNSTI4 1560
ADDP4
ASGNP4
ADDRLP4 96
INDIRP4
ADDRLP4 96
INDIRP4
INDIRI4
CNSTI4 4
BORI4
ASGNI4
LABELV $107
ADDRLP4 0
INDIRI4
CNSTI4 4
NEI4 $109
ADDRLP4 96
ADDRFP4 0
INDIRP4
CNSTI4 1560
ADDP4
ASGNP4
ADDRLP4 96
INDIRP4
ADDRLP4 96
INDIRP4
INDIRI4
CNSTI4 8
BORI4
ASGNI4
LABELV $109
ADDRLP4 0
INDIRI4
CNSTI4 5
NEI4 $111
ADDRLP4 96
ADDRFP4 0
INDIRP4
CNSTI4 1560
ADDP4
ASGNP4
ADDRLP4 96
INDIRP4
ADDRLP4 96
INDIRP4
INDIRI4
CNSTI4 16
BORI4
ASGNI4
LABELV $111
ADDRLP4 0
INDIRI4
CNSTI4 6
NEI4 $113
ADDRLP4 96
ADDRFP4 0
INDIRP4
CNSTI4 1560
ADDP4
ASGNP4
ADDRLP4 96
INDIRP4
ADDRLP4 96
INDIRP4
INDIRI4
CNSTI4 32
BORI4
ASGNI4
LABELV $113
LABELV $101
ADDRLP4 0
ADDRLP4 0
INDIRI4
CNSTI4 1
ADDI4
ASGNI4
LABELV $71
ADDRLP4 0
INDIRI4
CNSTI4 7
LTI4 $70
LABELV $69
endproc G_CheckSkills 100 8
export G_LinkUserWeaponData
proc G_LinkUserWeaponData 48 12
ADDRFP4 0
ADDRFP4 0
INDIRP4
ASGNP4
ADDRFP4 0
INDIRP4
CNSTI4 140
ADDP4
INDIRI4
CNSTI4 0
NEI4 $116
ADDRFP4 0
INDIRP4
CNSTI4 1424
ADDP4
ARGP4
CNSTI4 0
ARGI4
CNSTU4 128
ARGU4
ADDRGP4 memset
CALLP4
pop
ADDRGP4 $115
JUMPV
LABELV $116
ADDRFP4 0
INDIRP4
CNSTI4 136
ADDP4
INDIRI4
ARGI4
ADDRFP4 0
INDIRP4
CNSTI4 140
ADDP4
INDIRI4
ARGI4
ADDRLP4 12
ADDRGP4 G_FindUserWeaponData
CALLP4
ASGNP4
ADDRLP4 0
ADDRLP4 12
INDIRP4
ASGNP4
ADDRFP4 0
INDIRP4
CNSTI4 1504
ADDP4
ADDRFP4 0
INDIRP4
CNSTI4 140
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1424
ADDP4
ADDRLP4 0
INDIRP4
CNSTI4 112
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1428
ADDP4
ADDRLP4 0
INDIRP4
CNSTI4 84
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1440
ADDP4
ADDRLP4 0
INDIRP4
CNSTI4 88
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1432
ADDP4
ADDRLP4 0
INDIRP4
CNSTI4 92
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1436
ADDP4
ADDRLP4 0
INDIRP4
CNSTI4 96
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1444
ADDP4
ADDRLP4 0
INDIRP4
CNSTI4 100
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1448
ADDP4
ADDRLP4 0
INDIRP4
CNSTI4 104
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1452
ADDP4
ADDRLP4 0
INDIRP4
CNSTI4 108
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1456
ADDP4
ADDRLP4 0
INDIRP4
CNSTI4 24
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1460
ADDP4
ADDRLP4 0
INDIRP4
CNSTI4 4
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1456
ADDP4
ADDRLP4 0
INDIRP4
CNSTI4 24
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 308
ADDP4
INDIRI4
ADDRLP4 0
INDIRP4
CNSTI4 104
ADDP4
INDIRI4
LTI4 $118
ADDRFP4 0
INDIRP4
CNSTI4 1460
ADDP4
INDIRI4
CNSTI4 2
BANDI4
CNSTI4 0
EQI4 $118
ADDRLP4 24
ADDRFP4 0
INDIRP4
CNSTI4 1460
ADDP4
ASGNP4
ADDRLP4 24
INDIRP4
ADDRLP4 24
INDIRP4
INDIRI4
CNSTI4 4
BORI4
ASGNI4
ADDRGP4 $119
JUMPV
LABELV $118
ADDRLP4 24
ADDRFP4 0
INDIRP4
CNSTI4 1460
ADDP4
ASGNP4
ADDRLP4 24
INDIRP4
ADDRLP4 24
INDIRP4
INDIRI4
CNSTI4 -5
BANDI4
ASGNI4
LABELV $119
ADDRLP4 0
INDIRP4
CNSTI4 12
ADDP4
INDIRI4
CNSTI4 2
EQI4 $122
ADDRLP4 0
INDIRP4
INDIRI4
CNSTI4 1
NEI4 $120
LABELV $122
ADDRLP4 28
ADDRFP4 0
INDIRP4
CNSTI4 1460
ADDP4
ASGNP4
ADDRLP4 28
INDIRP4
ADDRLP4 28
INDIRP4
INDIRI4
CNSTI4 16
BORI4
ASGNI4
LABELV $120
ADDRFP4 0
INDIRP4
CNSTI4 1460
ADDP4
INDIRI4
CNSTI4 1
BANDI4
CNSTI4 0
EQI4 $123
ADDRFP4 0
INDIRP4
CNSTI4 136
ADDP4
INDIRI4
ARGI4
ADDRFP4 0
INDIRP4
CNSTI4 140
ADDP4
INDIRI4
ARGI4
ADDRLP4 32
ADDRGP4 G_FindUserAltWeaponData
CALLP4
ASGNP4
ADDRLP4 4
ADDRLP4 32
INDIRP4
ASGNP4
ADDRFP4 0
INDIRP4
CNSTI4 1464
ADDP4
ADDRLP4 4
INDIRP4
CNSTI4 112
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1468
ADDP4
ADDRLP4 4
INDIRP4
CNSTI4 84
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1480
ADDP4
ADDRLP4 4
INDIRP4
CNSTI4 88
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1472
ADDP4
ADDRLP4 4
INDIRP4
CNSTI4 92
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1476
ADDP4
ADDRLP4 4
INDIRP4
CNSTI4 96
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1484
ADDP4
ADDRLP4 4
INDIRP4
CNSTI4 100
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1488
ADDP4
ADDRLP4 4
INDIRP4
CNSTI4 104
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1492
ADDP4
ADDRLP4 4
INDIRP4
CNSTI4 108
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1496
ADDP4
ADDRLP4 4
INDIRP4
CNSTI4 24
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1500
ADDP4
ADDRLP4 4
INDIRP4
CNSTI4 4
ADDP4
INDIRI4
ASGNI4
ADDRFP4 0
INDIRP4
CNSTI4 1496
ADDP4
ADDRLP4 4
INDIRP4
CNSTI4 24
ADDP4
INDIRI4
ASGNI4
ADDRLP4 4
INDIRP4
CNSTI4 12
ADDP4
INDIRI4
CNSTI4 2
EQI4 $127
ADDRLP4 4
INDIRP4
INDIRI4
CNSTI4 1
NEI4 $125
LABELV $127
ADDRLP4 40
ADDRFP4 0
INDIRP4
CNSTI4 1500
ADDP4
ASGNP4
ADDRLP4 40
INDIRP4
ADDRLP4 40
INDIRP4
INDIRI4
CNSTI4 16
BORI4
ASGNI4
LABELV $125
ADDRFP4 0
INDIRP4
CNSTI4 312
ADDP4
INDIRI4
ADDRLP4 4
INDIRP4
CNSTI4 104
ADDP4
INDIRI4
LTI4 $128
ADDRFP4 0
INDIRP4
CNSTI4 1500
ADDP4
INDIRI4
CNSTI4 2
BANDI4
CNSTI4 0
EQI4 $128
ADDRLP4 44
ADDRFP4 0
INDIRP4
CNSTI4 1500
ADDP4
ASGNP4
ADDRLP4 44
INDIRP4
ADDRLP4 44
INDIRP4
INDIRI4
CNSTI4 4
BORI4
ASGNI4
ADDRGP4 $129
JUMPV
LABELV $128
ADDRLP4 44
ADDRFP4 0
INDIRP4
CNSTI4 1500
ADDP4
ASGNP4
ADDRLP4 44
INDIRP4
ADDRLP4 44
INDIRP4
INDIRI4
CNSTI4 -5
BANDI4
ASGNI4
LABELV $129
LABELV $123
LABELV $115
endproc G_LinkUserWeaponData 48 12
bss
align 4
LABELV weaponPhysicsDatabase
skip 362496
align 4
LABELV weaponPhysicsMasks
skip 256
import trap_SnapVector
import trap_DebugPolygonDelete
import trap_DebugPolygonCreate
import trap_GetEntityToken
import trap_GetUsercmd
import trap_EntityContact
import trap_EntitiesInBox
import trap_UnlinkEntity
import trap_LinkEntity
import trap_AreasConnected
import trap_AdjustAreaPortalState
import trap_InPVSIgnorePortals
import trap_InPVS
import trap_PointContents
import trap_Trace
import trap_SetBrushModel
import trap_GetServerinfo
import trap_SetUserinfo
import trap_GetUserinfo
import trap_GetConfigstring
import trap_SetConfigstring
import trap_SendServerCommand
import trap_DropClient
import trap_LocateGameData
import trap_Cvar_VariableStringBuffer
import trap_Cvar_VariableValue
import trap_Cvar_VariableIntegerValue
import trap_Cvar_Set
import trap_Cvar_Update
import trap_Cvar_Register
import trap_SendConsoleCommand
import trap_FS_GetFileList
import trap_FS_FCloseFile
import trap_FS_Write
import trap_FS_Read
import trap_FS_FOpenFile
import trap_Args
import trap_Argv
import trap_Argc
import trap_RealTime
import trap_Milliseconds
import trap_Error
import trap_Printf
import g_quickZanzokenDistance
import g_quickZanzokenCost
import g_quickTransformCostPerTier
import g_quickTransformCost
import g_breakLimitRate
import g_allowAdvancedMelee
import g_allowBlock
import g_allowLockon
import g_allowMelee
import g_allowBreakLimit
import g_allowOverheal
import g_allowBallFlip
import g_allowJump
import g_allowZanzoken
import g_allowFly
import g_allowBoost
import g_allowSoar
import g_allowScoreboard
import g_allowTiers
import g_pointGravity
import g_running
import g_rolling
import g_powerlevelMaximum
import g_powerlevel
import g_verboseParse
import g_rankings
import pmove_msec
import pmove_fixed
import g_smoothClients
import g_listEntity
import g_allowVote
import g_podiumDrop
import g_podiumDist
import g_blood
import g_motd
import g_debugAlloc
import g_debugDamage
import g_debugMove
import g_inactivity
import g_forcerespawn
import g_weaponTeamRespawn
import g_weaponRespawn
import g_quadfactor
import g_knockback
import g_dedicated
import g_needpass
import g_filterBan
import g_banIPs
import g_password
import g_logfileSync
import g_logfile
import g_doWarmup
import g_warmup
import g_teamForceBalance
import g_teamAutoJoin
import g_friendlyFire
import g_synchronousClients
import g_capturelimit
import g_timelimit
import g_fraglimit
import g_dmflags
import g_maxGameClients
import g_maxclients
import g_gametype
import g_restarted
import g_cheats
import g_entities
import level
import Pickup_Team
import CheckTeamStatus
import TeamplayInfoMessage
import Team_GetLocationMsg
import Team_GetLocation
import SelectCTFSpawnPoint
import Team_FreeEntity
import Team_ReturnFlag
import Team_InitGame
import Team_CheckHurtCarrier
import Team_FragBonuses
import Team_DroppedFlagThink
import AddTeamScore
import TeamColorString
import TeamName
import OtherTeam
import setupTiers
import syncTier
import checkTier
import G_weapPhys_Parse
import G_RadarUpdateCS
import G_weapPhysParser_MainParse
import G_DieUserWeapon
import G_DetachUserWeapon
import G_RemoveUserWeapon
import G_ExplodeUserWeapon
import G_RunRiftWeaponClass
import G_RunUserMissile
import G_RunUserExplosion
import Release_UserWeapon
import Fire_UserWeapon
import Svcmd_AbortPodium_f
import SpawnModelsOnVictoryPads
import UpdateTournamentInfo
import G_WriteSessionData
import G_InitWorldSession
import G_InitSessionData
import G_ReadSessionData
import Svcmd_GameMem_f
import G_InitMemory
import G_Alloc
import CheckObeliskAttack
import Team_CheckDroppedItem
import OnSameTeam
import G_RunClient
import ClientEndFrame
import ClientThink
import SetTargetPos
import ClientCommand
import ClientBegin
import ClientDisconnect
import ClientUserinfoChanged
import ClientConnect
import G_Error
import G_Printf
import SendScoreboardMessageToAllClients
import G_LogPrintf
import AddTournamentQueue
import G_RunThink
import CheckTeamLeader
import SetLeader
import FindIntermissionPoint
import DeathmatchScoreboardMessage
import G_SetStats
import MoveClientToIntermission
import G_GetMuzzleSettings
import FireWeapon
import G_FilterPacket
import G_ProcessIPBans
import ConsoleCommand
import SpotWouldTelefrag
import CalculateRanks
import ClientSpawn
import InitBodyQue
import InitClientResp
import InitClientPersistant
import BeginIntermission
import ClientRespawn
import CopyToBodyQue
import SelectSpawnPoint
import SetClientViewAngle
import PickTeam
import TeamLeader
import TeamCount
import Weapon_HookThink
import Weapon_HookFree
import CheckGauntletAttack
import SnapVectorTowards
import CalcMuzzlePoint
import TeleportPlayer
import trigger_teleporter_touch
import Touch_DoorTrigger
import G_RunMover
import G_ExplodeMissile
import fire_grapple
import fire_bfg
import fire_rocket
import fire_grenade
import fire_plasma
import G_RunMissile
import body_die
import G_InvulnerabilityEffect
import G_RadiusDamage
import G_Damage
import CanDamage
import BuildShaderStateConfig
import AddRemap
import G_SetOrigin
import G_AddEvent
import G_AddPredictableEvent
import vectoyaw
import vtos
import tv
import G_TouchSolids
import G_TouchTriggers
import G_EntitiesFree
import G_FreeEntity
import G_Sound
import G_TempEntity
import G_Spawn
import G_InitGentity
import G_SetMovedir
import G_UseTargets
import G_PickTarget
import G_Find
import G_KillBox
import G_TeamCommand
import G_SoundIndex
import G_ModelIndex
import Cmd_FollowCycle_f
import SetTeam
import BroadcastTeamChange
import StopFollowing
import Cmd_Score_f
import G_NewString
import G_SpawnEntitiesFromString
import G_SpawnVector
import G_SpawnInt
import G_SpawnFloat
import G_SpawnString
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
