package net.protocol
{
   public class Msg
   {
      
      public static const PT_IP_CERTIFY:uint = 256;
      
      public static const PT_QUERY_LOGIN_QUEUE:uint = 257;
      
      public static const PT_CERTIFY:uint = 258;
      
      public static const PT_CREATE_PLAYER:uint = 259;
      
      public static const PT_DELETE_PLAYER:uint = 260;
      
      public static const PT_QUERYTICKCOUNT:uint = 261;
      
      public static const PT_REJOIN_GAME:uint = 262;
      
      public static const PT_LOGIN_QUEUE:uint = 263;
      
      public static const PT_GET_CLIENT_INFO:uint = 264;
      
      public static const PT_GET_PLAYERLIST:uint = 265;
      
      public static const PT_JOIN_GAME:uint = 266;
      
      public static const SPT_ALLOW_CREATE:uint = 267;
      
      public static const SPT_HINT_TEXT:uint = 268;
      
      public static const SPT_HINT_TEXTID:uint = 269;
      
      public static const SPT_HINT_TEXTID_ARG:uint = 270;
      
      public static const SPT_RELOGIN:uint = 271;
      
      public static const SPT_QUERY_LOGIN_QUEUE:uint = 272;
      
      public static const MAX_PACKETTYPE_BEFORE_LOGIN:uint = 273;
      
      public static const PT_LEAVE:uint = 274;
      
      public static const PT_GMCMD:uint = 275;
      
      public static const SPT_CERTIFYRESULT:uint = 276;
      
      public static const SPT_SNAPSHOT:uint = 277;
      
      public static const SPT_PLAYERSLOT:uint = 278;
      
      public static const SPT_CREATE_PLAYER_RESULT:uint = 279;
      
      public static const SPT_DELETE_PLAYER_RESULT:uint = 280;
      
      public static const SPT_JOIN_RIGHT:uint = 281;
      
      public static const SPT_JOIN_ERROR:uint = 282;
      
      public static const SPT_ERROR:uint = 283;
      
      public static const ST_EXP_INFO:uint = 284;
      
      public static const PT_GUEST_LOGIN:uint = 285;
      
      public static const ST_GUEST_LOGIN:uint = 286;
      
      public static const ST_PLAYER_TOO_MUCH:uint = 287;
      
      public static const ST_LOGIN_BAN:uint = 288;
      
      public static const SPT_FORBID_LOGIN:uint = 289;
      
      public static const ST_EXPLIMIT_UP:uint = 290;
      
      public static const PT_SWITCH_SVR:uint = 291;
      
      public static const ST_SWITCH_SVR:uint = 292;
      
      public static const PT_CONFIRM_SWITCH_SVR:uint = 293;
      
      public static const ST_SWITCH_FS:uint = 294;
      
      public static const PT_REFRESH_GSONLINE:uint = 295;
      
      public static const ST_REFRESH_GSONLINE:uint = 296;
      
      public static const ST_ENTER_FS:uint = 297;
      
      public static const ST_OTHER_ENTER_FS:uint = 298;
      
      public static const ST_FIGHTSVR_START:uint = 299;
      
      public static const ST_SWITCH_TO_GS:uint = 300;
      
      public static const ST_REENTER_ROOM:uint = 301;
      
      public static const PT_ENTER_FS:uint = 302;
      
      public static const ST_HUNTER_FS:uint = 303;
      
      public static const PT_ENTER_HUNTERFS:uint = 304;
      
      public static const ST_FRIEND_ONLINE_INFO:uint = 305;
      
      public static const SPT_FORBID_ENTERGS:uint = 306;
      
      public static const SPT_REINIT_CREATE:uint = 307;
      
      public static const PT_REINIT_PLAYER:uint = 308;
      
      public static const PT_SERVER_PLYAER_FULL:uint = 309;
      
      public static const ST_SERVER_PLYAER_FULL:uint = 310;
      
      public static const PT_NEW_PLAYER_REVIVE:uint = 311;
      
      public static const ST_NEW_PLAYER_REVIVE:uint = 312;
      
      public static const PT_GET_CONERT_STATE:uint = 313;
      
      public static const ST_GET_CONVERT_STATE:uint = 314;
      
      public static const PT_GET_CONVERT:uint = 315;
      
      public static const ST_GET_CONVERT:uint = 316;
      
      public static const ST_PK_EXP_INFO:uint = 317;
      
      public static const ST_GAMESTART:uint = 512;
      
      public static const PT_SET_SHOW_ADD_FRIEND_REQ:uint = 9143;
      
      public static const ST_TEXT:uint = 513;
      
      public static const ST_TEXTID:uint = 514;
      
      public static const ST_TEXTID_ARG:uint = 515;
      
      public static const ST_MESSAGE:uint = 516;
      
      public static const ST_GUIDE_STEP:uint = 517;
      
      public static const PT_GUIDE_STEP:uint = 518;
      
      public static const ST_GUIDE_REWARD:uint = 519;
      
      public static const ST_SELECT_SVR:uint = 520;
      
      public static const PT_SELECT_SVR:uint = 521;
      
      public static const ST_RET_GAMESERKEY:uint = 522;
      
      public static const PT_ENTER_GAMESVR:uint = 523;
      
      public static const PT_GUIDE_REWARD:uint = 524;
      
      public static const LTC_GAMESVR_ONLINE:uint = 525;
      
      public static const LTC_GAMESVR_OFFLINE:uint = 526;
      
      public static const PT_COMMIT_PINGRESULT:uint = 527;
      
      public static const PT_GUIDE_SOUL_SELECT:uint = 528;
      
      public static const PT_CLIENT_ERROR:uint = 529;
      
      public static const ST_SYNC_COUNT:uint = 530;
      
      public static const ST_PREVENT_INDULGE:uint = 531;
      
      public static const PT_PREVENT_REGIST:uint = 532;
      
      public static const PT_LOADING:uint = 533;
      
      public static const ST_TEXT2:uint = 534;
      
      public static const PT_RECONN_GAMESVR:uint = 535;
      
      public static const PT_CMT_SYS_MARK:uint = 536;
      
      public static const PT_ENTER_GAMESVR_RECONN:uint = 537;
      
      public static const PT_FEATURES_OPEN:uint = 538;
      
      public static const ST_FEATURES_OPEN:uint = 539;
      
      public static const PT_COMMIT_PKPINGRESULT:uint = 540;
      
      public static const ST_HOST_MAP:uint = 541;
      
      public static const ST_TEXT_SPE:uint = 542;
      
      public static const PT_RANDOM_PASS_DATA:uint = 8970;
      
      public static const ST_RANDOM_PASS_DATA:uint = 8971;
      
      public static const PT_RANDOM_PASS_SEARCH:uint = 8972;
      
      public static const ST_RANDOM_PASS_SEARCH:uint = 8973;
      
      public static const ST_SCENE_START:uint = 768;
      
      public static const PT_PLAYER_MOVE:uint = 769;
      
      public static const PT_REQ_LEAVE_SCENE:uint = 770;
      
      public static const PT_REQ_TELEPORT:uint = 771;
      
      public static const PT_REQ_NPC_TELEPORT:uint = 772;
      
      public static const ST_PLAYER_ENTER_AOI:uint = 773;
      
      public static const ST_ENTER_SCENE:uint = 774;
      
      public static const ST_MONSTER_ENTER_AOI:uint = 775;
      
      public static const ST_ITEM_ENTER_AOI:uint = 776;
      
      public static const ST_AOI_PLAYER_LIST:uint = 777;
      
      public static const ST_RET_PLAYER_MOVE_ERROR:uint = 778;
      
      public static const ST_OBJ_MOVE:uint = 779;
      
      public static const ST_PLAYER_MOVE:uint = 780;
      
      public static const ST_MONSTER_MOVE:uint = 781;
      
      public static const ST_OBJ_LEAVE:uint = 782;
      
      public static const ST_PLAYER_LEAVE:uint = 783;
      
      public static const ST_MONSTER_LEAVE:uint = 784;
      
      public static const ST_RET_TELEPORT:uint = 785;
      
      public static const ST_RET_NPC_TELEPORT:uint = 786;
      
      public static const ST_NTF_NPC_TELEPORT:uint = 787;
      
      public static const ST_NTF_PRE_CLOSE_COPY_SCENE:uint = 788;
      
      public static const ST_NTF_CLOSE_COPY_SCENE:uint = 789;
      
      public static const ST_ALL_NPC:uint = 790;
      
      public static const ST_ALL_MONSTER:uint = 791;
      
      public static const ST_ALL_EXIT:uint = 792;
      
      public static const ST_NTF_TELEPORT:uint = 793;
      
      public static const ST_SCENE_PATH_MAP:uint = 794;
      
      public static const ST_FORCE_SYNC_POS:uint = 795;
      
      public static const PT_WORLD_MAP_SWITCH_CITY:uint = 796;
      
      public static const ST_NPC_ENTER_AOI:uint = 797;
      
      public static const ST_NPC_LEAVE_AOI:uint = 798;
      
      public static const ST_SCENEITEM_LIST:uint = 799;
      
      public static const ST_SCENEITEM_STATE:uint = 800;
      
      public static const ST_SCENEITEM_DROP:uint = 801;
      
      public static const ST_SCENEITEM_PICKUP:uint = 802;
      
      public static const ST_SCENEITEM_COUNT:uint = 803;
      
      public static const ST_BIO_SPAWN:uint = 804;
      
      public static const ST_BIO_INFO_LIST:uint = 805;
      
      public static const ST_ITEM_LEAVE_AOI:uint = 806;
      
      public static const ST_SYN_AI:uint = 807;
      
      public static const ST_ALL_MINE:uint = 808;
      
      public static const ST_MINE_LEAVE_AOI:uint = 809;
      
      public static const ST_DEBUG_MODE:uint = 810;
      
      public static const PT_REQ_TEL:uint = 811;
      
      public static const ST_RET_TEL:uint = 812;
      
      public static const ST_NEWSPAPER:uint = 813;
      
      public static const PT_NEWSPAPER:uint = 814;
      
      public static const PT_REQ_PLAYER_INFO:uint = 815;
      
      public static const ST_REQ_PLAYER_BASIC_INFO:uint = 816;
      
      public static const ST_REQ_PLAYER_SOUL_INFO:uint = 817;
      
      public static const ST_REQ_PLAYER_MEDAL_INFO:uint = 818;
      
      public static const ST_PLAYER_ENTER_AOI_EX:uint = 819;
      
      public static const ST_DEBUG_MONSTERMOVE:uint = 820;
      
      public static const ST_AI_DEBUG:uint = 821;
      
      public static const PT_REQ_HERO_TOKEN:uint = 822;
      
      public static const ST_REQ_HERO_TOKEN:uint = 823;
      
      public static const PT_RECIEVE_HERO_TOKEN:uint = 824;
      
      public static const ST_RECIEVE_HERO_TOKEN:uint = 825;
      
      public static const PT_GET_PK_SCORE_RANK:uint = 826;
      
      public static const ST_GET_PK_SCORE_RANK:uint = 827;
      
      public static const PT_SJNEWS_OPEN:uint = 828;
      
      public static const PT_SJNEWS_OPEN_TIME:uint = 829;
      
      public static const ST_SJNEWS_OPEN_TIME:uint = 830;
      
      public static const ST_MON_SURVIAL:uint = 831;
      
      public static const ST_REWARD_SURVIVE_PASS:uint = 832;
      
      public static const ST_CHAT_HOST:uint = 833;
      
      public static const PT_PARKOUR:uint = 834;
      
      public static const ST_PARKOUR:uint = 835;
      
      public static const ST_ADD_SCENEITEM:uint = 836;
      
      public static const ST_SYN_SOULBALL_SKIN:uint = 837;
      
      public static const ST_OBJ_SHIFT_MOVE:uint = 838;
      
      public static const ST_HELP_WAR_COUNT:uint = 839;
      
      public static const PT_MONSTER_MOVE:uint = 1331;
      
      public static const PT_MONSTER_CAST_SKILL:uint = 1332;
      
      public static const ST_LEARN_TEMP_SKILL_LIST:uint = 1333;
      
      public static const ST_LEARN_TEMP_SKILL_CD:uint = 1334;
      
      public static const PT_SKILL_EVENT_TO_CD:uint = 1335;
      
      public static const ST_PASS_RANDOM_BUFF:uint = 1336;
      
      public static const PT_PASS_RANDOM_BUFF_SELECT:uint = 1337;
      
      public static const ST_PASS_RANDOM_BUFF_SELECT:uint = 1338;
      
      public static const PT_DELAY_BUFF:uint = 1339;
      
      public static const ST_BUFF_CHANGE:uint = 1340;
      
      public static const ST_PASS_RANDOM_SKILL:uint = 1341;
      
      public static const PT_PASS_RANDOM_SKILL_SELECT:uint = 1342;
      
      public static const ST_PASS_RANDOM_SKILL_SELECT:uint = 1343;
      
      public static const ST_SCENE_DELAY_TIME:uint = 1344;
      
      public static const PT_CHANGE_SOUL_BUFF:uint = 1345;
      
      public static const PT_ADD_BUFF_SKILL_CD:uint = 1346;
      
      public static const ST_DEATH_FAKE_RELIVE:uint = 1347;
      
      public static const PT_SET_FLYITEM_APPEAR:uint = 1348;
      
      public static const PT_GET_ITEM_BAG:uint = 1024;
      
      public static const PT_SWAP_ITEM:uint = 1025;
      
      public static const PT_DELETE_ITEM:uint = 1026;
      
      public static const PT_PICKUP_ITEM:uint = 1027;
      
      public static const PT_ADJUST_ITEM:uint = 1028;
      
      public static const PT_EQUIP_ITEM:uint = 1029;
      
      public static const PT_UNEQUIP_ITEM:uint = 1030;
      
      public static const PT_USE_ITEM:uint = 1031;
      
      public static const PT_SPLIT_ITEM:uint = 1032;
      
      public static const ST_ITEM_BAG:uint = 1033;
      
      public static const ST_SWAP_ITEM:uint = 1034;
      
      public static const ST_DELETE_ITEM:uint = 1035;
      
      public static const ST_CREATE_ITEM:uint = 1036;
      
      public static const ST_EQUIP_ITEM:uint = 1037;
      
      public static const ST_UNEQUIP_ITEM:uint = 1038;
      
      public static const ST_SET_ITEM:uint = 1039;
      
      public static const ST_BAG_VALID:uint = 1040;
      
      public static const ST_ITEM_BIND:uint = 1041;
      
      public static const PT_ITEMS_SHOW:uint = 1042;
      
      public static const PT_BUY_NPC_ITEM:uint = 1043;
      
      public static const ST_BUY_NPC:uint = 1044;
      
      public static const PT_BUYBACK_NPC_ITEM:uint = 1045;
      
      public static const PT_LOCK_ITEM:uint = 1046;
      
      public static const ST_LOCK_ITEM:uint = 1047;
      
      public static const PT_UNLOCK_ITEM:uint = 1048;
      
      public static const ST_UNLOCK_ITEM:uint = 1049;
      
      public static const ST_ITEM_CD:uint = 1050;
      
      public static const PT_TEXTMSG_ITEMS:uint = 1051;
      
      public static const PT_EXTEND_ADD_EXP:uint = 1052;
      
      public static const ST_EXTEND_ADD_EXP:uint = 1053;
      
      public static const PT_UPDATE_ORBMENT_BAG:uint = 1054;
      
      public static const ST_UPDATE_ORBMENT_BAG:uint = 1055;
      
      public static const PT_UPDATE_ORBMENT_REWARD:uint = 1056;
      
      public static const ST_UPDATE_ORBMENT_REWARD:uint = 1057;
      
      public static const PT_UPDATE_ORBMENT_SYNTH:uint = 1058;
      
      public static const ST_UPDATE_ORBMENT_SYNTH:uint = 1059;
      
      public static const ST_USE_ITEM:uint = 1060;
      
      public static const PT_EXTEND_BAG_INFO:uint = 1061;
      
      public static const ST_EXTEND_BAG_INFO:uint = 1062;
      
      public static const PT_EXTEND_BAG_UPGRADE:uint = 1063;
      
      public static const ST_EXTEND_BAG_UPGRADE:uint = 1064;
      
      public static const PT_EXTEND_BAG_TIME:uint = 1065;
      
      public static const ST_EXTEND_BAG_TIME:uint = 1066;
      
      public static const PT_RAW_BAG_INFO:uint = 1067;
      
      public static const ST_RAW_BAG_INFO:uint = 1068;
      
      public static const ST_RAW_BAG_ITEM_CHANGE:uint = 1069;
      
      public static const ST_RAW_BAG_ITEM_NUM_CHANGE:uint = 1070;
      
      public static const PT_HANDBOOK_SOUL_DATA:uint = 1071;
      
      public static const ST_HANDBOOK_SOUL_DATA:uint = 1072;
      
      public static const PT_HANDBOOK_SHOW_DATA:uint = 1073;
      
      public static const ST_HANDBOOK_SHOW_DATA:uint = 1074;
      
      public static const PT_HANDBOOK_PASS_DATA:uint = 1075;
      
      public static const ST_HANDBOOK_PASS_DATA:uint = 1076;
      
      public static const PT_ADD_SOULBALL2HANDBOOK:uint = 1077;
      
      public static const ST_ADD_SOULBALL2HANDBOOK:uint = 1078;
      
      public static const PT_ADD_SOULBALL2SHOW:uint = 1079;
      
      public static const ST_ADD_SOULBALL2SHOW:uint = 1080;
      
      public static const PT_HANDBOOK_PASS_REWARD:uint = 1081;
      
      public static const ST_HANDBOOK_PASS_REWARD:uint = 1082;
      
      public static const PT_HANDBOOK_SOUL_REWARD:uint = 1083;
      
      public static const ST_HANDBOOK_SOUL_REWARD:uint = 1084;
      
      public static const PT_HANDBOOK_SHOW_INFO_REQ:uint = 1085;
      
      public static const ST_HANDBOOK_SHOW_INFO_RES:uint = 1086;
      
      public static const ST_HANDBOOK_SOUL_CHANGED:uint = 1087;
      
      public static const ST_HANDBOOK_SHOW_CHANGED:uint = 1088;
      
      public static const ST_HANDBOOK_SOUL_TASK_CHANGED:uint = 1089;
      
      public static const ST_HANDBOOK_PASS_CHANGED:uint = 1090;
      
      public static const PT_RAW_BAG_BY_ITEM_ID:uint = 1091;
      
      public static const ST_RAW_BAG_BY_ITEM_ID:uint = 1092;
      
      public static const PT_ITEM_BAG:uint = 1093;
      
      public static const PT_MODIF_SOULBALL_QUALITY:uint = 1094;
      
      public static const ST_MODIF_SOULBALL_QUALITY:uint = 1095;
      
      public static const PT_UPDATE_AWAKE_BAG:uint = 1096;
      
      public static const ST_UPDATE_AWAKE_BAG:uint = 1097;
      
      public static const PT_SYNTH_AWAKE_BALL:uint = 1098;
      
      public static const ST_SYNTH_AWAKE_BALL:uint = 1099;
      
      public static const PT_SOUL_SET_AWAKE_BALL:uint = 1100;
      
      public static const ST_SOUL_SET_AWAKE_BALL:uint = 1101;
      
      public static const ST_SOUL_AWAKE_INFO:uint = 1102;
      
      public static const PT_PICKUP_AWAKE_ITEM:uint = 1103;
      
      public static const ST_PICKUP_AWAKE_ITEM:uint = 1104;
      
      public static const PT_SOUL_WEAPON_AWAKE:uint = 1105;
      
      public static const ST_SOUL_WEAPON_AWAKE:uint = 1106;
      
      public static const PT_SOUL_UP_AWAKE_LEVEL:uint = 1107;
      
      public static const ST_SOUL_UP_AWAKE_LEVEL:uint = 1108;
      
      public static const PT_SOUL_FRAG_SYNTH:uint = 1109;
      
      public static const ST_SOUL_FRAG_SYNTH:uint = 1110;
      
      public static const PT_SPIRIT_BAG:uint = 1111;
      
      public static const ST_SPIRIT_BAG:uint = 1112;
      
      public static const PT_SPIRIT_BAG_ADJUST:uint = 1113;
      
      public static const ST_SPIRIT_BAG_ADJUST:uint = 1114;
      
      public static const ST_SPIRIT_BAG_SET:uint = 1115;
      
      public static const PT_SPIRIT_EQUIP:uint = 1116;
      
      public static const ST_SPIRIT_EQUIP:uint = 1117;
      
      public static const PT_SPIRIT_MERGE:uint = 1118;
      
      public static const ST_SPIRIT_MERGE:uint = 1119;
      
      public static const PT_SPIRIT_UNEQUIP:uint = 1120;
      
      public static const ST_SPIRIT_UNEQUIP:uint = 1121;
      
      public static const PT_SPIRIT_SYNTH:uint = 1122;
      
      public static const ST_SPIRIT_SYNTH:uint = 1123;
      
      public static const PT_SPIRIT_SEEK:uint = 1124;
      
      public static const ST_SPIRIT_SEEK:uint = 1125;
      
      public static const PT_PLAYER_SPIRIT_DATA:uint = 1126;
      
      public static const ST_PLAYER_SPIRIT_DATA:uint = 1127;
      
      public static const PT_SPIRIT_CATCH_DATA:uint = 1128;
      
      public static const ST_SPIRIT_CATCH_DATA:uint = 1129;
      
      public static const PT_SPIRIT_CATCH_ENTER:uint = 1130;
      
      public static const ST_SPIRIT_CATCH_ENTER:uint = 1131;
      
      public static const PT_SPIRIT_CATCH:uint = 1132;
      
      public static const ST_SPIRIT_CATCH:uint = 1133;
      
      public static const PT_SPIRIT_BUY_CATCH_RES:uint = 1134;
      
      public static const ST_SPIRIT_BUY_CATCH_RES:uint = 1135;
      
      public static const PT_SPIRIT_APPRAISAL:uint = 1136;
      
      public static const ST_SPIRIT_APPRAISAL:uint = 1137;
      
      public static const PT_SPIRIT_EQUIP_SWAP:uint = 1138;
      
      public static const ST_SPIRIT_EQUIP_SWAP:uint = 1139;
      
      public static const PT_SPIRIT_DISCARD:uint = 1140;
      
      public static const ST_SPIRIT_DISCARD:uint = 1141;
      
      public static const PT_SPIRIT_DECOMPOSE:uint = 1142;
      
      public static const ST_SPIRIT_DECOMPOSE:uint = 1143;
      
      public static const PT_SPIRIT_BAG_SWAP:uint = 1144;
      
      public static const ST_SPIRIT_BAG_SWAP:uint = 1145;
      
      public static const PT_ITEM_EXCHANGE:uint = 1146;
      
      public static const ST_ITEM_EXCHANGE:uint = 1147;
      
      public static const PT_SOUL_TRANSFER:uint = 1148;
      
      public static const ST_SOUL_TRANSFER:uint = 1149;
      
      public static const PT_NEW_SOUL_TRANSFER:uint = 1220;
      
      public static const ST_NEW_SOUL_TRANSFER:uint = 1221;
      
      public static const PT_SPIRIT_COMPENSATE_DATA:uint = 1150;
      
      public static const ST_SPIRIT_COMPENSATE_DATA:uint = 1151;
      
      public static const PT_SPIRIT_COMPENSATE_GET:uint = 1152;
      
      public static const ST_SPIRIT_COMPENSATE_GET:uint = 1153;
      
      public static const PT_UPDATE_ORBMENT_DECOMPOSE:uint = 1160;
      
      public static const ST_UPDATE_ORBMENT_DECOMPOSE:uint = 1161;
      
      public static const PT_UPDATE_BEAST_BAG:uint = 1170;
      
      public static const ST_UPDATE_BEAST_BAG:uint = 1171;
      
      public static const PT_EQUIP_SOUL_BEAST:uint = 1172;
      
      public static const ST_EQUIP_SOUL_BEAST:uint = 1173;
      
      public static const PT_BEAST_BAG_ADJUST:uint = 1180;
      
      public static const ST_BEAST_BAG_ALL_DATA:uint = 1181;
      
      public static const PT_BEAST_BAG_ABANDON:uint = 1182;
      
      public static const ST_BEAST_BAG_ABANDON:uint = 1183;
      
      public static const PT_BEAST_GIVE_DATA:uint = 1184;
      
      public static const ST_BEAST_GIVE_DATA:uint = 1185;
      
      public static const PT_BEAST_GIVE_REWARD:uint = 1186;
      
      public static const ST_BEAST_GIVE_REWARD:uint = 1187;
      
      public static const PT_BEAST_QUALIFICATION_UP:uint = 1188;
      
      public static const ST_BEAST_QUALIFICATION_UP:uint = 1189;
      
      public static const PT_BEAST_SET_CUR_SLOT:uint = 1190;
      
      public static const ST_BEAST_SET_CUR_SLOT:uint = 1191;
      
      public static const PT_BEAST_SELECT_ABILITY:uint = 1212;
      
      public static const ST_BEAST_SELECT_ABILITY:uint = 1213;
      
      public static const PT_BEAST_ITEM_EXCHANGE:uint = 1222;
      
      public static const ST_BEAST_ITEM_EXCHANGE:uint = 1223;
      
      public static const ST_FIGHT_START:uint = 1280;
      
      public static const ST_SET_VAL:uint = 1281;
      
      public static const PT_CAST_SKILL:uint = 1282;
      
      public static const ST_CAST_SKILL:uint = 1283;
      
      public static const ST_DAM_RESULT:uint = 1284;
      
      public static const ST_LEVEL_UP:uint = 1285;
      
      public static const ST_OTHER_LEVEL_UP:uint = 1286;
      
      public static const ST_LEARN_SKILL_LIST:uint = 1287;
      
      public static const ST_SOUL_LEARN_SKILL:uint = 1288;
      
      public static const PT_REQ_LEARN_SKILL:uint = 1289;
      
      public static const ST_RET_LEARN_SKILL:uint = 1290;
      
      public static const PT_REQ_SKILL_LIST:uint = 1291;
      
      public static const ST_SET_NVAL:uint = 1292;
      
      public static const PT_CHANGE_QUICKSETTING:uint = 1293;
      
      public static const ST_CHANGE_QUICKSETTING:uint = 1294;
      
      public static const PT_REQ_OBJ_BUFF_LIST:uint = 1295;
      
      public static const ST_OBJ_BUFF_LIST:uint = 1296;
      
      public static const ST_ADD_BUFF:uint = 1297;
      
      public static const ST_OBJ_ADD_BUFF:uint = 1298;
      
      public static const ST_OBJ_REM_BUFF:uint = 1299;
      
      public static const PT_RELIVE:uint = 1300;
      
      public static const ST_RELIVE:uint = 1301;
      
      public static const ST_ADD_DROP_ITEM:uint = 1302;
      
      public static const ST_REMOVE_DROP_ITEM:uint = 1303;
      
      public static const PT_ATTACK_FLYITEM:uint = 1304;
      
      public static const ST_THROW_FLYITEM_WIN:uint = 1305;
      
      public static const ST_ATTACK_FLYITEM:uint = 1306;
      
      public static const ST_FLYITEM_DISAPPER:uint = 1307;
      
      public static const ST_BUFF_ALL_TO_ME:uint = 1308;
      
      public static const ST_BUFF_NEW_TO_ME:uint = 1309;
      
      public static const ST_OBJ_DIS_BUFF:uint = 1310;
      
      public static const ST_BUFF_ME_TO_ME:uint = 1311;
      
      public static const ST_NEW_ATTR:uint = 1312;
      
      public static const ST_PLAYER_DIE:uint = 1313;
      
      public static const ST_PLAYER_REVIVE:uint = 1314;
      
      public static const PT_GET_QUICKSETTING:uint = 1315;
      
      public static const ST_THROW_SUB_FLYITEM_WIN:uint = 1316;
      
      public static const ST_SPAWN_MONSTERS:uint = 1317;
      
      public static const PT_SKILL_CAST_FAIL:uint = 1318;
      
      public static const ST_SKILL_CAST_FAIL:uint = 1319;
      
      public static const PT_SKILL_RELEASE_TIME:uint = 1320;
      
      public static const PT_PLUG_IN_ADD_BUFF:uint = 1321;
      
      public static const ST_PLUG_IN_ADD_BUFF:uint = 1322;
      
      public static const ST_SERVER_CALL_USE_SKILL:uint = 1323;
      
      public static const PT_BUFF_SINGNAL:uint = 1324;
      
      public static const ST_ADD_CD_REDUCE:uint = 1325;
      
      public static const ST_TEST_HIT:uint = 1326;
      
      public static const PT_TEST_HIT_RES:uint = 1327;
      
      public static const ST_APPEAR_ACT:uint = 1328;
      
      public static const ST_SET_BDATA:uint = 1329;
      
      public static const ST_ADD_SKILL_CD_TIME:uint = 1330;
      
      public static const ST_QUEST_START:uint = 1536;
      
      public static const ST_QUEST_LIST:uint = 1537;
      
      public static const PT_NPC_QUESTS:uint = 1538;
      
      public static const ST_NPC_QUESTS:uint = 1539;
      
      public static const PT_QUEST_INFO:uint = 1540;
      
      public static const ST_QUEST_INFO:uint = 1541;
      
      public static const PT_ACCEPT_QUEST:uint = 1542;
      
      public static const ST_ACCEPT_QUEST:uint = 1543;
      
      public static const ST_QUEST_REFRESH:uint = 1544;
      
      public static const PT_CANCEL_QUEST:uint = 1545;
      
      public static const ST_CANCEL_QUEST:uint = 1546;
      
      public static const PT_COMPLETE_QUEST:uint = 1547;
      
      public static const ST_COMPLETE_QUEST:uint = 1548;
      
      public static const ST_QUEST_COMPLETE:uint = 1549;
      
      public static const ST_FOLLOWQUEST_RESET:uint = 1550;
      
      public static const ST_RESHOW_QUEST:uint = 1551;
      
      public static const PT_FAIL_QUEST:uint = 1552;
      
      public static const PT_QUEST_LIST:uint = 1553;
      
      public static const ST_SURVEY_STATE:uint = 1554;
      
      public static const PT_COMMIT_SURVEY:uint = 1555;
      
      public static const PT_OPEN_SURVEY:uint = 1556;
      
      public static const ST_NTF_DRUM:uint = 1557;
      
      public static const PT_DRUM:uint = 1558;
      
      public static const ST_DRUM:uint = 1559;
      
      public static const PT_DRUM_LIST:uint = 1560;
      
      public static const ST_DRUM_LIST:uint = 1561;
      
      public static const PT_GET_DRUM_REWARD:uint = 1562;
      
      public static const ST_GET_DRUM_REWARD:uint = 1563;
      
      public static const PT_CLOSE_DRUM:uint = 1564;
      
      public static const ST_NOTIFY_TASK_FINISH:uint = 1565;
      
      public static const ST_NOTIFY_TASK_NEW:uint = 1566;
      
      public static const ST_TASK_LIST:uint = 1567;
      
      public static const PT_ACCEPT_TASK:uint = 1568;
      
      public static const PT_COMMIT_TASK:uint = 1569;
      
      public static const PT_TASK_LIST:uint = 1570;
      
      public static const ST_MISSION_LIST:uint = 1571;
      
      public static const PT_COMMIT_MISSION:uint = 1572;
      
      public static const ST_COMMIT_MISSION:uint = 1573;
      
      public static const PT_NEW_PLAYER_SAVE:uint = 1584;
      
      public static const ST_NEW_PLAYER_SAVE:uint = 1585;
      
      public static const PT_GET_ONLINE_MIN_REWARD:uint = 1586;
      
      public static const ST_GET_ONLINE_MIN_REWARD:uint = 1587;
      
      public static const PT_NEW_PLAYER_SIGN:uint = 1588;
      
      public static const ST_NEW_PLAYER_SIGN:uint = 1589;
      
      public static const PT_GET_STAR_NIGHT_DANCE_DATA:uint = 1590;
      
      public static const ST_GET_STAR_NIGHT_DANCE_DATA:uint = 1591;
      
      public static const PT_MATCH_STAR_NIGHT_DANCE:uint = 1592;
      
      public static const ST_MATCH_STAR_NIGHT_DANCE:uint = 1593;
      
      public static const PT_GET_CHARGE_REWARD:uint = 1594;
      
      public static const ST_GET_CHARGE_REWARD:uint = 1595;
      
      public static const PT_GET_STAR_NIGHT_BIG_REWARD:uint = 1596;
      
      public static const ST_GET_STAR_NIGHT_BIG_REWARD:uint = 1597;
      
      public static const PT_GET_WEEKEND_BENEFITS_DATA:uint = 1598;
      
      public static const ST_GET_WEEKEND_BENEFITS_DATA:uint = 1599;
      
      public static const PT_GET_WEEKEND_CHALLENGE_REWARD:uint = 1600;
      
      public static const ST_GET_WEEKEND_CHALLENGE_REWARD:uint = 1601;
      
      public static const PT_GET_WEEKEND_BENEFITS_SIGN:uint = 1602;
      
      public static const ST_GET_WEEKEND_BENEFITS_SIGN:uint = 1603;
      
      public static const PT_WEEKEND_BENEFITS_LIMIT_BUY:uint = 1604;
      
      public static const ST_WEEKEND_BENEFITS_LIMIT_BUY:uint = 1605;
      
      public static const PT_STAR_NIGHT_DANCE_SUPPORT:uint = 1606;
      
      public static const ST_STAR_NIGHT_DANCE_SUPPORT:uint = 1607;
      
      public static const PT_GET_ORBMENT_CASTING_DATA:uint = 1608;
      
      public static const ST_GET_ORBMENT_CASTING_DATA:uint = 1609;
      
      public static const PT_ORBMENT_CASTING_OPEN_CRYSTAL:uint = 1610;
      
      public static const ST_ORBMENT_CASTING_OPEN_CRYSTAL:uint = 1611;
      
      public static const PT_ORBMENT_CASTING_GET_REWARD:uint = 1612;
      
      public static const ST_ORBMENT_CASTING_GET_REWARD:uint = 1613;
      
      public static const PT_NEW_PLAYER_REWARD:uint = 1622;
      
      public static const ST_NEW_PLAYER_REWARD:uint = 1623;
      
      public static const PT_NEW_PLAYER_LOTTERY:uint = 1624;
      
      public static const ST_NEW_PLAYER_LOTTERY:uint = 1625;
      
      public static const PT_NEW_PLAYER_LV_REWARD:uint = 1626;
      
      public static const ST_NEW_PLAYER_LV_REWARD:uint = 1627;
      
      public static const PT_NEW_PLAYER_TASK_REWARD:uint = 1628;
      
      public static const ST_NEW_PLAYER_TASK_REWARD:uint = 1629;
      
      public static const PT_MISSION_CHECK_BRANCH_LINE:uint = 9209;
      
      public static const PT_GET_CHARGE_RED_PACKET_DATA:uint = 9210;
      
      public static const ST_GET_CHARGE_RED_PACKET_DATA:uint = 9211;
      
      public static const PT_GET_CHARGE_RED_PACKET_MY_LIST:uint = 9212;
      
      public static const ST_GET_CHARGE_RED_PACKET_MY_LIST:uint = 9213;
      
      public static const PT_GET_CHARGE_RED_PACKET:uint = 9214;
      
      public static const ST_GET_CHARGE_RED_PACKET:uint = 9215;
      
      public static const ST_NOTICE_CHARGE_RED_PACKET_NEW:uint = 9216;
      
      public static const PT_GET_CHARGE_RED_PACKET_RANK:uint = 9217;
      
      public static const ST_GET_CHARGE_RED_PACKET_RANK:uint = 9218;
      
      public static const PT_ACT_CHARGE_REWARD_DATA:uint = 9241;
      
      public static const ST_ACT_CHARGE_REWARD_DATA:uint = 9242;
      
      public static const PT_ACT_CHARGE_REWARD:uint = 9243;
      
      public static const ST_ACT_CHARGE_REWARD:uint = 9244;
      
      public static const PT_ACT_CHARGE_REWARD_RESET:uint = 9245;
      
      public static const ST_ACT_CHARGE_REWARD_RESET:uint = 9246;
      
      public static const PT_MISSION_LIST:uint = 1574;
      
      public static const ST_OPEN_FUNCTION:uint = 1575;
      
      public static const PT_OPEN_PANEL:uint = 1576;
      
      public static const PT_GP_SURVEY:uint = 1577;
      
      public static const ST_GP_SURVEY:uint = 1578;
      
      public static const PT_MISSION_LINE_FINISH_LIST:uint = 1579;
      
      public static const ST_MISSION_LINE_FINISH_LIST:uint = 1580;
      
      public static const ST_MISSION_LINE_FINISH:uint = 1581;
      
      public static const PT_LOCK_SOUL_LEVEL:uint = 1582;
      
      public static const ST_LOCK_SOUL_LEVEL:uint = 1583;
      
      public static const PT_SKILL_SLOT_ENCHANCE_WISH_DATA:uint = 1630;
      
      public static const ST_SKILL_SLOT_ENCHANCE_WISH_DATA:uint = 1631;
      
      public static const PT_SKILL_SLOT_ENCHANCE_WISH_SET:uint = 1632;
      
      public static const ST_SKILL_SLOT_ENCHANCE_WISH_SET:uint = 1633;
      
      public static const PT_COLLECT_ITEM:uint = 1792;
      
      public static const ST_COLLECT_ITEM:uint = 1793;
      
      public static const ST_MINE_ENTER_AOI:uint = 1794;
      
      public static const PT_START_COLLECT:uint = 1795;
      
      public static const ST_START_COLLECT:uint = 1796;
      
      public static const PT_COMMIT_COLLECT:uint = 1797;
      
      public static const ST_COMMIT_COLLECT:uint = 1798;
      
      public static const ST_UPDATE_MINE:uint = 1799;
      
      public static const PT_CANCEL_COLLECT:uint = 1800;
      
      public static const ST_ONLINE_REWARD_STATE:uint = 1801;
      
      public static const PT_GET_ONLINE_REWARD:uint = 1802;
      
      public static const ST_GET_ONLINE_REWARD:uint = 1803;
      
      public static const PT_BIRD_OPENAT:uint = 1804;
      
      public static const ST_BIRD_OPENAT:uint = 1805;
      
      public static const PT_HIT_BIRD:uint = 1806;
      
      public static const ST_HIT_BIRD:uint = 1807;
      
      public static const PT_GET_BIRD_RESULT:uint = 1808;
      
      public static const ST_GET_BIRD_RESULT:uint = 1809;
      
      public static const PT_BIRD_LIST:uint = 1810;
      
      public static const ST_BIRD_LIST:uint = 1811;
      
      public static const PT_BIRD_EXCHANGE:uint = 1812;
      
      public static const ST_BIRD_EXCHANGE:uint = 1813;
      
      public static const PT_GET_FREEGP_STATE:uint = 1814;
      
      public static const ST_GET_FREEGP_STATE:uint = 1815;
      
      public static const ST_FREEGP_PROGRESS:uint = 1816;
      
      public static const ST_FREEGP_FINISH:uint = 1817;
      
      public static const PT_CHEST_DATA:uint = 1818;
      
      public static const ST_CHEST_DATA:uint = 1819;
      
      public static const PT_CHEST_LOTTERY:uint = 1820;
      
      public static const ST_CHEST_LOTTERY:uint = 1821;
      
      public static const PT_CHEST_PACKS:uint = 1822;
      
      public static const ST_CHEST_PACKS:uint = 1823;
      
      public static const PT_LOTTERY:uint = 1824;
      
      public static const ST_LOTTERY:uint = 1825;
      
      public static const PT_LOTTERY_STATE:uint = 1826;
      
      public static const ST_LOTTERY_STATE:uint = 1827;
      
      public static const PT_LOTTERY_EXCHANGE:uint = 1828;
      
      public static const ST_LOTTERY_EXCHANGE:uint = 1829;
      
      public static const PT_DAILY_ONLINE_TIME:uint = 1830;
      
      public static const ST_DAILY_ONLINE_TIME:uint = 1831;
      
      public static const PT_BARRACK_TRAIN_DATA:uint = 1832;
      
      public static const ST_BARRACK_TRAIN_DATA:uint = 1833;
      
      public static const PT_BARRACK_TRAIN_SOUL:uint = 1834;
      
      public static const ST_BARRACK_TRAIN_SOUL:uint = 1835;
      
      public static const PT_BARRACK_TRAIN_FINISH:uint = 1836;
      
      public static const ST_BARRACK_TRAIN_FINISH:uint = 1837;
      
      public static const PT_BARRACK_TRAIN_SPEED_UP:uint = 1838;
      
      public static const ST_BARRACK_TRAIN_SPEED_UP:uint = 1839;
      
      public static const PT_SOULBALL_TRAIN_LOCK_CHECK:uint = 1840;
      
      public static const PT_SOUL_TREASURE_DATA:uint = 1841;
      
      public static const ST_SOUL_TREASURE_DATA:uint = 1842;
      
      public static const PT_SOUL_TREASURE_SEARCH:uint = 1843;
      
      public static const ST_SOUL_TREASURE_SEARCH:uint = 1844;
      
      public static const PT_SOUL_TREASURE_OUT:uint = 1845;
      
      public static const ST_SOUL_TREASURE_OUT:uint = 1846;
      
      public static const PT_SOUL_TREASURE_SET_USEFUL:uint = 1847;
      
      public static const ST_SOUL_TREASURE_SET_USEFUL:uint = 1848;
      
      public static const PT_SOUL_TREASURE_LOGIN:uint = 1849;
      
      public static const ST_SOUL_TREASURE_LOGIN:uint = 1850;
      
      public static const PT_SOUL_TREASURE_SMELT:uint = 1851;
      
      public static const ST_SOUL_TREASURE_SMELT:uint = 1852;
      
      public static const PT_OLD_BARRACK_REWARD:uint = 1853;
      
      public static const ST_OLD_BARRACK_REWARD:uint = 1854;
      
      public static const ST_OLD_BARRACK_DATA:uint = 1855;
      
      public static const PT_SOUL_TREASURE_MAKE_GOD:uint = 1856;
      
      public static const ST_SOUL_TREASURE_MAKE_GOD:uint = 1857;
      
      public static const PT_NPC_DIALOG:uint = 2048;
      
      public static const ST_NPC_DIALOG:uint = 2049;
      
      public static const PT_PRIVATE_CHAT_BY_NAME:uint = 2304;
      
      public static const PT_PRIVATE_CHAT_BY_ID:uint = 2305;
      
      public static const ST_GOT_PRIVATE_CHAT:uint = 2306;
      
      public static const PT_SEND_PRIVATE_MSG:uint = 2307;
      
      public static const ST_GOT_PRIVATE_MSG:uint = 2308;
      
      public static const PT_CHAT:uint = 2309;
      
      public static const ST_CHAT:uint = 2310;
      
      public static const ST_NOTICE_CHAT_ERR:uint = 2311;
      
      public static const ST_CHAT_TOKEN:uint = 2312;
      
      public static const PT_VERIFY_PLAYER:uint = 2313;
      
      public static const ST_VERIFY_PLAYER:uint = 2314;
      
      public static const ST_UP_SOUNA_NUM:uint = 2315;
      
      public static const ST_TEXTITEMS:uint = 2316;
      
      public static const PT_BARRACKS_GROUP:uint = 2317;
      
      public static const PT_VERIFY_PLAYER_RECONN:uint = 2318;
      
      public static const ST_ANNIVERSARY_BLESSING_BROADCAST:uint = 2319;
      
      public static const PT_SPORTS_BROADCAST:uint = 2320;
      
      public static const PT_SPORTS_BROADCAST_DATA:uint = 2321;
      
      public static const ST_SPORTS_BROADCAST_DATA:uint = 2322;
      
      public static const PT_SPORTS_NATION_MEMBER_COUNT:uint = 2323;
      
      public static const ST_SPORTS_NATION_MEMBER_COUNT:uint = 2324;
      
      public static const PT_SPORTS_BLESSING:uint = 2325;
      
      public static const ST_SPORTS_BLESSING:uint = 2326;
      
      public static const PT_SPORTS_SOUL_VOTE:uint = 2327;
      
      public static const ST_SPORTS_SOUL_VOTE:uint = 2328;
      
      public static const PT_SPORTS_SOUL_VOTE_DATA:uint = 2329;
      
      public static const ST_SPORTS_SOUL_VOTE_DATA:uint = 2330;
      
      public static const PT_BAN_CHAT_DATA:uint = 2331;
      
      public static const ST_BAN_CHAT_DATA:uint = 2332;
      
      public static const PT_SEND_MAIL:uint = 2816;
      
      public static const PT_GET_MAIL_LIST:uint = 2817;
      
      public static const PT_GET_MAIL_INFO:uint = 2818;
      
      public static const PT_DELETE_MAIL:uint = 2819;
      
      public static const PT_GET_MAIL_ITEM_LIST:uint = 2831;
      
      public static const PT_MARK_READ:uint = 2820;
      
      public static const PT_LOCK_MAIL:uint = 2821;
      
      public static const PT_GET_MAIL_ITEM:uint = 2822;
      
      public static const ST_SEND_MAIL:uint = 2823;
      
      public static const ST_MAIL_LIST:uint = 2824;
      
      public static const ST_MAIL_INFO:uint = 2825;
      
      public static const ST_DELETE_MAIL:uint = 2826;
      
      public static const ST_UPDATE_MAIL_LOCK:uint = 2827;
      
      public static const ST_MARK_READED_LIST:uint = 2828;
      
      public static const ST_MAIL_ITEM:uint = 2829;
      
      public static const ST_NOTIFY_NEW_MAIL:uint = 2830;
      
      public static const PT_TEAM_RECRUIT_GET_INFO:uint = 3072;
      
      public static const ST_TEAM_RECRUIT_GET_INFO:uint = 3073;
      
      public static const PT_TEAM_RECRUIT_JOIN:uint = 3074;
      
      public static const PT_TEAM_RECRUIT_QUICK_JOIN:uint = 3075;
      
      public static const PT_TEAM_RECRUIT_DELETE:uint = 3076;
      
      public static const PT_TEAM_RECRUIT_ADD:uint = 3077;
      
      public static const ST_TEAM_RECRUIT_ADD:uint = 3078;
      
      public static const ST_TEAM_RECRUIT_CHANGE_NUM:uint = 3079;
      
      public static const ST_TEAM_RECRUIT_ADD_ONE:uint = 3080;
      
      public static const ST_TEAM_RECRUIT_DELETE_ONE:uint = 3081;
      
      public static const PT_TEAM_RECRUIT_DEL_LISTENER:uint = 3082;
      
      public static const ST_TEAM_RECRUIT_CHANGE_JOIN:uint = 3083;
      
      public static const GTC_TEAM_RECRUIT_BROCAST:uint = 3084;
      
      public static const GTC_PLAYER_CHANGE_NATION:uint = 3085;
      
      public static const GTC_GROUP_CHAT_OPEN:uint = 3086;
      
      public static const PT_GET_FRIEND_LIST:uint = 3328;
      
      public static const ST_GET_FRIEND_LIST:uint = 3329;
      
      public static const ST_GET_ONLINE_FRIEND_LIST:uint = 3330;
      
      public static const PT_ADD_FRIEND_REQ:uint = 3331;
      
      public static const ST_GOT_ADD_FRIEND_REQ:uint = 3332;
      
      public static const ST_ADD_FRIEND_RESP:uint = 3333;
      
      public static const PT_RESP_ADD_FRIEND:uint = 3334;
      
      public static const PT_DELETE_RELATIONSHIP:uint = 3335;
      
      public static const ST_DELETE_RELATIONSHIP:uint = 3336;
      
      public static const ST_MODIFY_FRIEND_LEVEL:uint = 3337;
      
      public static const ST_MODIFY_RELATIONSHIP_LEVEL:uint = 3338;
      
      public static const PT_MODIFY_FRIEND_GROUP:uint = 3339;
      
      public static const ST_MODIFY_FRIEND_GROUP:uint = 3340;
      
      public static const PT_ADD_BLACKLIST:uint = 3341;
      
      public static const ST_ADD_BLACKLIST:uint = 3342;
      
      public static const ST_ADD_ENEMY:uint = 3343;
      
      public static const ST_ADD_RECENT:uint = 3344;
      
      public static const PT_ADD_GROUP:uint = 3345;
      
      public static const ST_ADD_GROUP:uint = 3346;
      
      public static const PT_MODIFY_GROUP:uint = 3347;
      
      public static const ST_MODIFY_GROUP:uint = 3348;
      
      public static const PT_DELETE_GROUP:uint = 3349;
      
      public static const ST_DELETE_GROUP:uint = 3350;
      
      public static const PT_GET_FRIENDS_STATUS:uint = 3351;
      
      public static const ST_GET_FRIENDS_STATUS:uint = 3352;
      
      public static const PT_ADD_AUTOREPLY:uint = 3353;
      
      public static const ST_ADD_AUTOREPLY:uint = 3354;
      
      public static const ST_REMIND_FRIEND:uint = 3355;
      
      public static const PT_SEARCH_FRIEND:uint = 3356;
      
      public static const ST_SEARCH_FRIEND:uint = 3357;
      
      public static const ST_FRIEND_ONLINE:uint = 3358;
      
      public static const ST_FRIEND_OFFLINE:uint = 3359;
      
      public static const ST_FRIEND_VIP_CHANGE:uint = 3360;
      
      public static const PT_RELAY_TORCH_REQ:uint = 3361;
      
      public static const ST_RELAY_TORCH_REQ:uint = 3362;
      
      public static const PT_RELAY_TORCH_RESP:uint = 3363;
      
      public static const ST_RELAY_TORCH_RESP:uint = 3364;
      
      public static const PT_LINGQU:uint = 3365;
      
      public static const ST_LINGQU:uint = 3366;
      
      public static const ST_FRIEND_TOR_CHANGE:uint = 3367;
      
      public static const ST_FRIEND_LIST_READY:uint = 3368;
      
      public static const PT_SEND_RELAY_REQ:uint = 3369;
      
      public static const ST_SEND_RELAY_REQ:uint = 3370;
      
      public static const PT_GET_SELF_INFO:uint = 3371;
      
      public static const ST_GET_SELF_INFO:uint = 3372;
      
      public static const PT_GET_RELAY_REWARD:uint = 3373;
      
      public static const ST_GET_RELAY_REWARD:uint = 3374;
      
      public static const ST_INVITE_REWARD:uint = 3375;
      
      public static const PT_INVITE_REWARD:uint = 3376;
      
      public static const PT_GET_INVITE_REWARD:uint = 3377;
      
      public static const ST_GET_INVITE_REWARD:uint = 3378;
      
      public static const PT_PLAYER_REGISTER:uint = 3379;
      
      public static const ST_PLAYER_REGISTER:uint = 3380;
      
      public static const ST_FINISH_GUIDE:uint = 3381;
      
      public static const ST_SOUL_LEVEL_UP:uint = 3382;
      
      public static const WTG_UPDATE_INVITER:uint = 3383;
      
      public static const GTW_UPDATE_INVITER:uint = 3384;
      
      public static const WTG_UPDATE_INVITER_FLAGS:uint = 3385;
      
      public static const GTW_UPDATE_INVITER_FLAGS:uint = 3386;
      
      public static const GTD_ADD_FRIEND_OFFLINE:uint = 3387;
      
      public static const DTG_ADD_FRIEND_OFFLINE:uint = 3388;
      
      public static const ST_NEWPLAYER_REWARD:uint = 3389;
      
      public static const PT_NEWPLAYER_REWARD:uint = 3390;
      
      public static const ST_INFO_NEW_INVITEE:uint = 3391;
      
      public static const PT_INVITE_ROOM:uint = 3392;
      
      public static const ST_INVITE_ROOM:uint = 3393;
      
      public static const ST_INVITE_ROOM_INFO:uint = 2333;
      
      public static const PT_INVITE_ROOM_RESULT:uint = 3394;
      
      public static const ST_INVITE_ROOM_RESULT:uint = 3395;
      
      public static const WTG_NOTIFY_GAME_ONE_CARD_INFO:uint = 3396;
      
      public static const PT_ROOM_INVITE_LIST:uint = 3397;
      
      public static const ST_ROOM_INVITE_LIST:uint = 3398;
      
      public static const GTW_SPORTS_UPDATE_TO_CENTER:uint = 3399;
      
      public static const WTG_SPORTS_UPDATE_TO_GAME:uint = 3400;
      
      public static const GTW_ITEMMNG_SOUL_STAT:uint = 3401;
      
      public static const PT_DELETE_RELATIONSHIP_BAD_NAME:uint = 3402;
      
      public static const ST_DELETE_RELATIONSHIP_BAD_NAME:uint = 3403;
      
      public static const PT_MALL_BUY_ITEM:uint = 3840;
      
      public static const ST_MALL_BUY_ITEM:uint = 3841;
      
      public static const PT_MALL_ITEM_RANK:uint = 3842;
      
      public static const ST_MALL_ITEM_RANK:uint = 3843;
      
      public static const PT_MALL_OPEN:uint = 3844;
      
      public static const PT_MALL_LABEL_CLICK:uint = 3845;
      
      public static const PT_MALL_CHARGE_CLICK:uint = 3846;
      
      public static const PT_MALL_BUY_USE_ITEM:uint = 3847;
      
      public static const PT_MALL_BUY_MULTIPLE_ITEM:uint = 3848;
      
      public static const ST_MALL_BUY_MULTIPLE_ITEM:uint = 3849;
      
      public static const PT_UPDATE_BUTTON_CLICK:uint = 3850;
      
      public static const PT_MALL_SPECIAL_DATA:uint = 3851;
      
      public static const ST_MALL_SPECIAL_DATA:uint = 3852;
      
      public static const PT_MALL_COUNT_DATA:uint = 3854;
      
      public static const ST_MALL_COUNT_DATA:uint = 3855;
      
      public static const PT_GET_ACHIEVE_LIST:uint = 4352;
      
      public static const ST_ACHIEVE_LIST:uint = 4353;
      
      public static const ST_NOTIFY_ACHIEVE_FINISH:uint = 4354;
      
      public static const ST_NOTIFY_ACHIEVE_PROGRESS:uint = 4355;
      
      public static const PT_GET_ACHIEVE_REWARD:uint = 4356;
      
      public static const ST_NOTIFY_ACHIEVE_REWARD_INFO:uint = 4357;
      
      public static const PT_GET_REWARDED_ACHIEVE_LEVEL_LIST:uint = 4358;
      
      public static const ST_REWARDED_ACHIEVE_LEVEL_LIST:uint = 4359;
      
      public static const PT_GET_ACHIEVE_LEVEL_REWARD:uint = 4360;
      
      public static const ST_NOTIFY_ACHIEVE_LEVEL_REWARD_INFO:uint = 4361;
      
      public static const PT_MEDAL_LIST:uint = 4362;
      
      public static const ST_MEDAL_LIST:uint = 4363;
      
      public static const PT_GET_ACHIEVE_PASS_REMAINING:uint = 4364;
      
      public static const ST_ACHIEVE_PASS_REMAINING:uint = 4365;
      
      public static const ST_NOTIFY_ACHIEVE_PASS_REMAINING:uint = 4366;
      
      public static const ST_NOTIFY_ACHIEVE_PASS_OPEN:uint = 4367;
      
      public static const PT_GET_ACHIEVE_DEGREE:uint = 4368;
      
      public static const ST_ACHIEVE_DEGREE:uint = 4369;
      
      public static const ST_NOTIFY_ACHIEVE_DEGREE_FINISH:uint = 4370;
      
      public static const ST_NOTIFY_ACHIEVE_DEGREE_PROGRESS:uint = 4371;
      
      public static const PT_GET_ACHIEVE_DEGREE_REWARD:uint = 4372;
      
      public static const ST_NOTIFY_ACHIEVE_DEGREE_REWARD_INFO:uint = 4373;
      
      public static const ST_NOTIFY_NEW_MEDAL:uint = 4374;
      
      public static const ST_ACHIEVE_DEGREE_CHANGED:uint = 4375;
      
      public static const PT_RANK_PLAYER_INFO:uint = 4608;
      
      public static const ST_RANK_PLAYER_INFO:uint = 4609;
      
      public static const PT_RANK_ITEM_INFO:uint = 4610;
      
      public static const ST_RANK_ITEM_INFO:uint = 4611;
      
      public static const PT_RANK_SINGLE_PLAYER:uint = 4612;
      
      public static const ST_RANK_SINGLE_PLAYER:uint = 4613;
      
      public static const PT_RANK_PASSTOWER_INFO:uint = 4614;
      
      public static const ST_RANK_PASSTOWER_INFO:uint = 4615;
      
      public static const PT_RANK_HERO_CAMP_INFO:uint = 4616;
      
      public static const ST_RANK_HERO_CAMP_INFO:uint = 4617;
      
      public static const PT_RANK_PLAYER_SCORE_INFO:uint = 4618;
      
      public static const ST_RANK_PLAYER_SCORE_INFO:uint = 4619;
      
      public static const PT_RANK_WIN_COUNT_INFO:uint = 4620;
      
      public static const ST_RANK_WIN_COUNT_INFO:uint = 4621;
      
      public static const PT_RANK_PK_COUNT_INFO:uint = 4622;
      
      public static const ST_RANK_PK_COUNT_INFO:uint = 4623;
      
      public static const PT_GET_PASSLIST:uint = 5376;
      
      public static const ST_PASSLIST:uint = 5377;
      
      public static const PT_ENTER_PASS:uint = 5378;
      
      public static const ST_ENTER_PASS:uint = 5379;
      
      public static const PT_NEXT_SCENE:uint = 5380;
      
      public static const PT_SREVIVE_PASS:uint = 5381;
      
      public static const PT_PASS_SOS:uint = 5382;
      
      public static const ST_PASS_SOS:uint = 5383;
      
      public static const PT_AGREE_PASSSOS:uint = 5384;
      
      public static const ST_AGREE_PASSSOS:uint = 5385;
      
      public static const ST_REMOVE_SOS_PANEL:uint = 5386;
      
      public static const ST_PASS_RESULT:uint = 5387;
      
      public static const PT_PASS_REWARD:uint = 5388;
      
      public static const ST_PASS_REWARD:uint = 5389;
      
      public static const PT_VIPPASS_REWARD:uint = 5390;
      
      public static const ST_VIPPASS_REWARD:uint = 5391;
      
      public static const PT_LEAVE_PASS:uint = 5392;
      
      public static const ST_LEAVE_PASS:uint = 5393;
      
      public static const ST_SDEATH_PASS:uint = 5394;
      
      public static const ST_INIT_PASSDATA:uint = 5395;
      
      public static const ST_OTHER_REWARD:uint = 5396;
      
      public static const ST_KILL_COUNT:uint = 5397;
      
      public static const PT_GET_PASSREWARD:uint = 5398;
      
      public static const ST_MEMBER_LEAVE:uint = 5399;
      
      public static const PT_BUY_GAMEPOINT:uint = 5400;
      
      public static const ST_UPDATE_GAMEPOINT:uint = 5401;
      
      public static const ST_BUY_GAMEPOINT:uint = 5402;
      
      public static const PT_GET_HITNUM:uint = 5403;
      
      public static const ST_GET_HITNUM:uint = 5404;
      
      public static const ST_PASS_REWARDERR:uint = 5405;
      
      public static const ST_INFORM_MEMBER_DEAD:uint = 5406;
      
      public static const PT_VIP_REVIVE:uint = 5407;
      
      public static const PT_PASS_STATE:uint = 5408;
      
      public static const ST_PASS_STATE:uint = 5409;
      
      public static const PT_RESEL_PASS:uint = 5410;
      
      public static const ST_UPRESEL_PASS:uint = 5411;
      
      public static const ST_INIT_TOWERPASSDATA:uint = 5412;
      
      public static const ST_UPDATA_TOWERPASSDATA:uint = 5413;
      
      public static const ST_PASS_TOWER_SUCESS:uint = 5414;
      
      public static const PT_PASS_TOWER_REQUEST_REWARD:uint = 5415;
      
      public static const ST_PASS_TOWER_REQUEST_REWARD:uint = 5416;
      
      public static const PT_SWITCH_GHOST:uint = 5417;
      
      public static const ST_SWITCH_GHOST:uint = 5418;
      
      public static const PT_ENTER_HUNTER:uint = 5419;
      
      public static const ST_ENTER_HUNTER:uint = 5420;
      
      public static const PT_GET_HUNTER_RES:uint = 5421;
      
      public static const ST_GET_HUNTER_RES:uint = 5422;
      
      public static const PT_SEL_SOUL_INPASS:uint = 5423;
      
      public static const ST_SEL_SOUL_INPASS:uint = 5424;
      
      public static const PT_SEL_HUNTER:uint = 5425;
      
      public static const ST_SEL_HUNTER:uint = 5426;
      
      public static const PT_ENTER_CROSS:uint = 5427;
      
      public static const PT_CATCH_SOUL:uint = 5428;
      
      public static const ST_CATCH_SOUL:uint = 5429;
      
      public static const ST_PASS_SUBPASS_SUCCESS:uint = 5430;
      
      public static const PT_GET_CATCH_SOULLIST:uint = 5431;
      
      public static const ST_GET_CATCH_SOULLIST:uint = 5432;
      
      public static const ST_TIMEOUT_TEL_TO_NEXT_SCENE:uint = 5433;
      
      public static const ST_PASS_CROSS_RESULT:uint = 5434;
      
      public static const PT_REQUEST_CROSS_REWARD:uint = 5435;
      
      public static const ST_REQUEST_CROSS_REWARD:uint = 5436;
      
      public static const PT_SEL_SOUL_CATCH:uint = 5437;
      
      public static const ST_SEL_SOUL_CATCH:uint = 5438;
      
      public static const PT_BUY_WINE:uint = 5439;
      
      public static const ST_BUY_WINE:uint = 5440;
      
      public static const PT_CROSS_SCORE:uint = 5441;
      
      public static const ST_CROSS_SCORE:uint = 5442;
      
      public static const PT_CROSS_MON_NUM:uint = 5443;
      
      public static const ST_CROSS_MON_NUM:uint = 5444;
      
      public static const ST_OPEN_HUNTER:uint = 5445;
      
      public static const PT_ADVENTURE_LIST:uint = 5446;
      
      public static const ST_ADVENTURE_LIST:uint = 5447;
      
      public static const PT_GET_ADVENTURE_REWARD:uint = 5448;
      
      public static const ST_GET_ADVENTURE_REWARD:uint = 5449;
      
      public static const ST_ADVENTURE_BACK:uint = 5450;
      
      public static const ST_ADVENTURE_FINISH:uint = 5451;
      
      public static const ST_PRE_HIDEBOSS:uint = 5452;
      
      public static const ST_START_HIDEBOSS:uint = 5453;
      
      public static const ST_FINISH_HIDEBOSS:uint = 5454;
      
      public static const PT_PASS_PRELOAD:uint = 5455;
      
      public static const ST_PASS_PRELOAD:uint = 5456;
      
      public static const PT_PASS_LOADOVER:uint = 5457;
      
      public static const ST_PASS_LOADOVER:uint = 5458;
      
      public static const PT_PASS_AI_START:uint = 5459;
      
      public static const PT_EXTRACT_EXP:uint = 5460;
      
      public static const ST_EXTRACT_EXP:uint = 5461;
      
      public static const PT_EXTRACT_REWARD:uint = 5462;
      
      public static const ST_EXTRACT_REWARD:uint = 5463;
      
      public static const PT_ENTER_GHOST_VILLAGE:uint = 5464;
      
      public static const ST_ENTER_GHOST_VILLAGE:uint = 5465;
      
      public static const PT_GHOST_TIME:uint = 5466;
      
      public static const ST_GHOST_TIME:uint = 5467;
      
      public static const PT_BOSS_APPEAR_TIME:uint = 5468;
      
      public static const ST_BOSS_APPEAR_TIME:uint = 5469;
      
      public static const PT_ENTER_BOSS_SCENE:uint = 5470;
      
      public static const ST_ENTER_BOSS_SCENE:uint = 5471;
      
      public static const PT_WORLD_BOSS_DEAD:uint = 5472;
      
      public static const ST_WORLD_BOSS_DEAD:uint = 5473;
      
      public static const PT_GET_WORLD_BOSS_REWARD:uint = 5474;
      
      public static const ST_GET_WORLD_BOSS_REWARD:uint = 5475;
      
      public static const PT_MAGPIE_EXCHANGE:uint = 5476;
      
      public static const ST_MAGPIE_EXCHANGE:uint = 5477;
      
      public static const PT_BUY_MAGPIE:uint = 5478;
      
      public static const ST_BUY_MAGPIE:uint = 5479;
      
      public static const PT_NEXT_ENTER_BOSS_TIME:uint = 5480;
      
      public static const ST_NEXT_ENTER_BOSS_TIME:uint = 5481;
      
      public static const ST_SHOW_REWARD:uint = 5482;
      
      public static const PT_GET_WORLD_BOSS_REWARD_END:uint = 5483;
      
      public static const ST_GET_WORLD_BOSS_REWARD_END:uint = 5484;
      
      public static const PT_HIDE_SUGGEST:uint = 5485;
      
      public static const ST_HIDE_SUGGEST:uint = 5486;
      
      public static const ST_ADVENTURE_TIME_LIMIT:uint = 5487;
      
      public static const PT_GHOST_BOSS_REWARD_INFO:uint = 5488;
      
      public static const ST_GHOST_BOSS_REWARD_INFO:uint = 5489;
      
      public static const PT_GHOST_BOSS_REWARD:uint = 5490;
      
      public static const ST_GHOST_BOSS_REWARD:uint = 5491;
      
      public static const ST_PASS_EVENT:uint = 5492;
      
      public static const PT_START_HUNTER_ROOM:uint = 5493;
      
      public static const ST_START_HUNTER_ROOM:uint = 5494;
      
      public static const PT_PF_STATICS:uint = 5495;
      
      public static const ST_PF_STATICS:uint = 5496;
      
      public static const ST_BB_M_S_UPDATE:uint = 5497;
      
      public static const ST_BB_SWITCH_FSM:uint = 5498;
      
      public static const ST_NEXT_SCENE:uint = 5499;
      
      public static const PT_NEW_TOWER_DATA:uint = 5500;
      
      public static const ST_NEW_TOWER_DATA:uint = 5501;
      
      public static const ST_NEW_TOWER_SUCCESS:uint = 5502;
      
      public static const PT_NEW_TOWER_YEST_REWARD:uint = 5503;
      
      public static const ST_NEW_TOWER_YEST_REWARD:uint = 5504;
      
      public static const PT_NEW_TOWER_ENTER:uint = 5505;
      
      public static const PT_NEW_TOWER_CLUE_REWARD:uint = 5506;
      
      public static const ST_NEW_TOWER_CLUE_REWARD:uint = 5507;
      
      public static const PT_NEW_TOWER_OPEN_DOOR:uint = 5508;
      
      public static const ST_NEW_TOWER_OPEN_DOOR:uint = 5509;
      
      public static const PT_NEW_TOWER_RESTART:uint = 5510;
      
      public static const ST_NEW_TOWER_RESTART:uint = 5511;
      
      public static const ST_PASS_TIME2DEL:uint = 5512;
      
      public static const PT_SPECIAL_PASS_INFO:uint = 5513;
      
      public static const ST_SPECIAL_PASS_INFO:uint = 5514;
      
      public static const PT_ADVENTURE_GOLD_REWARDED_LIST:uint = 5515;
      
      public static const ST_ADVENTURE_GOLD_REWARDED_LIST:uint = 5516;
      
      public static const ST_ADVENTURE_PASS_REWARD_GOLD:uint = 5517;
      
      public static const PT_PLAYER_FREEZE_DATA:uint = 5518;
      
      public static const ST_PLAYER_FREEZE_DATA:uint = 5519;
      
      public static const PT_PLAYER_FREEZE_START_MATCH:uint = 5520;
      
      public static const ST_PLAYER_FREEZE_START_MATCH:uint = 5521;
      
      public static const PT_PLAYER_FREEZE_EXIT_MATCH:uint = 5522;
      
      public static const ST_PLAYER_FREEZE_EXIT_MATCH:uint = 5523;
      
      public static const ST_PASS_FREEZE_BEGIN:uint = 5524;
      
      public static const ST_PASS_FREEZE_END:uint = 5525;
      
      public static const ST_PASS_FREEZE_DATA:uint = 5526;
      
      public static const PT_ADVEN_MATCH_START:uint = 5527;
      
      public static const ST_ADVEN_MATCH_START:uint = 5528;
      
      public static const PT_ADVEN_MATCH_STOP:uint = 5529;
      
      public static const ST_ADVEN_MATCH_STOP:uint = 5530;
      
      public static const PT_NEW_TOWER_CLEAN_OUT:uint = 5531;
      
      public static const ST_NEW_TOWER_CLEAN_OUT:uint = 5532;
      
      public static const PT_PASS_TITLE_DATA:uint = 5533;
      
      public static const ST_PASS_TITLE_DATA:uint = 5534;
      
      public static const PT_RECIEVE_PASS_TITLE:uint = 5535;
      
      public static const ST_RECIEVE_PASS_TITLE:uint = 5536;
      
      public static const PT_SET_CURR_PASS_TITLE:uint = 5537;
      
      public static const ST_SET_CURR_PASS_TITLE:uint = 5538;
      
      public static const ST_YECHA_EXCHANGE_DATA:uint = 5539;
      
      public static const PT_YECHA_EXCHANGE_ITEM:uint = 5540;
      
      public static const ST_YECHA_EXCHANGE_ITEM:uint = 5541;
      
      public static const PT_YECHA_GP_REWARD:uint = 5542;
      
      public static const ST_YECHA_GP_REWARD:uint = 5543;
      
      public static const PT_YECHA_EXCHANGE_DATA:uint = 5544;
      
      public static const PT_FIX_SHIP_DATA:uint = 5545;
      
      public static const ST_FIX_SHIP_DATA:uint = 5546;
      
      public static const PT_FIX_SHIP_CUT_TREE:uint = 5547;
      
      public static const ST_FIX_SHIP_CUT_TREE:uint = 5548;
      
      public static const PT_FIX_SHIP_FIX:uint = 5549;
      
      public static const ST_FIX_SHIP_FIX:uint = 5550;
      
      public static const PT_FIX_SHIP_GET_AXE:uint = 5551;
      
      public static const ST_FIX_SHIP_GET_AXE:uint = 5552;
      
      public static const ST_FIX_SHIP_CUT_SELF_REWARD:uint = 5553;
      
      public static const PT_CHEST_PASS_ENTER:uint = 5554;
      
      public static const ST_CHEST_PASS_ENTER:uint = 5555;
      
      public static const PT_CHEST_PASS_PICK:uint = 5556;
      
      public static const ST_CHEST_PASS_PICK:uint = 5557;
      
      public static const ST_CHEST_PASS_NOTIFY_PICK:uint = 5558;
      
      public static const ST_CHEST_PASS_REWARD:uint = 5559;
      
      public static const PT_CAMPAIGN_DATA:uint = 5560;
      
      public static const ST_CAMPAIGN_DATA:uint = 5561;
      
      public static const PT_CAMPAIGN_REWARD:uint = 5562;
      
      public static const ST_CAMPAIGN_REWARD:uint = 5563;
      
      public static const PT_CAMPAIGN_SET_SOUL:uint = 5564;
      
      public static const ST_CAMPAIGN_SET_SOUL:uint = 5565;
      
      public static const ST_CAMPAIGN_FAILED:uint = 5566;
      
      public static const ST_TITLE_OCCUPIED:uint = 5567;
      
      public static const ST_RACE_PASS_REWARD:uint = 5568;
      
      public static const PT_GET_SYSTEM_TITLE_DATA:uint = 5569;
      
      public static const ST_GET_SYSTEM_TITLE_DATA:uint = 5570;
      
      public static const PT_PUT_ON_SYSTEM_TITLE:uint = 5571;
      
      public static const ST_PUT_ON_SYSTEM_TITLE:uint = 5572;
      
      public static const PT_PUT_OFF_SYSTEM_TITLE:uint = 5573;
      
      public static const ST_PUT_OFF_SYSTEM_TITLE:uint = 5574;
      
      public static const PT_PASS_SWEEP:uint = 5575;
      
      public static const ST_PASS_SWEEP:uint = 5576;
      
      public static const ST_ADVENTRUE_REWARD_PROTECT_LIST:uint = 5583;
      
      public static const ST_AET_DEITY_WEAPON_PASS_COUNT:uint = 5584;
      
      public static const PT_GET_DEITY_WEAPON_PASS_REWARD:uint = 5585;
      
      public static const ST_GET_DEITY_WEAPON_PASS_REWARD:uint = 5586;
      
      public static const ST_NEXT_SCENE_FAIL:uint = 5587;
      
      public static const PT_JOIN_TOWERDEFENSE:uint = 6144;
      
      public static const PT_LEAVE_TOWERDEFENSE:uint = 6145;
      
      public static const ST_JOIN_TOWERDEFENSE:uint = 6146;
      
      public static const ST_LEAVE_TOWERDEFENSE:uint = 6147;
      
      public static const ST_NEXT_WAVE_INFO:uint = 6148;
      
      public static const ST_TD_RESULT:uint = 6149;
      
      public static const ST_ADVENTURE_FAIL:uint = 6150;
      
      public static const ST_SOUL_CUR:uint = 5632;
      
      public static const PT_REQ_SOUL_LIST:uint = 5633;
      
      public static const ST_SOUL_LIST:uint = 5634;
      
      public static const PT_EQUIP_SOULBALL:uint = 5635;
      
      public static const ST_EQUIP_SOULBALL:uint = 5636;
      
      public static const PT_SWITCH_SOUL:uint = 5637;
      
      public static const ST_SWITCH_SOUL:uint = 5638;
      
      public static const PT_SWITCH_SOUL_IN_MULTISOUL_SCENE:uint = 5639;
      
      public static const ST_SWITCH_SOUL_IN_MULTISOUL_SCENE:uint = 5640;
      
      public static const ST_SOUL_UPDATE_SKILL:uint = 5641;
      
      public static const ST_SOUL_ADD_EXP:uint = 5642;
      
      public static const ST_SOUL_LV_UP:uint = 5643;
      
      public static const PT_SOUL_UP_SKILL:uint = 5644;
      
      public static const ST_SOUL_FEED:uint = 5645;
      
      public static const PT_SOUL_FEED_ID:uint = 5646;
      
      public static const ST_UPDATE_SOULBALL:uint = 5647;
      
      public static const PT_LOCK_SWITCH_SOUL:uint = 5648;
      
      public static const ST_LOCK_SWITCH_SOUL:uint = 5649;
      
      public static const PT_UNLOCK_SWITCH_SOUL:uint = 5650;
      
      public static const ST_UNLOCK_SWITCH_SOUL:uint = 5651;
      
      public static const ST_SWITCH_SOUL_LOCKED:uint = 5652;
      
      public static const PT_LOCK_EQUIP_SOULBALL:uint = 5653;
      
      public static const ST_LOCK_EQUIP_SOULBALL:uint = 5654;
      
      public static const PT_UNLOCK_EQUIP_SOULBALL:uint = 5655;
      
      public static const ST_UNLOCK_EQUIP_SOULBALL:uint = 5656;
      
      public static const ST_SET_CUR_SOUL_FAILED:uint = 5657;
      
      public static const PT_SEAL_SOULBALL:uint = 5658;
      
      public static const ST_SEAL_SOULBALL:uint = 5659;
      
      public static const PT_SOUL_UP_INT:uint = 5660;
      
      public static const ST_SOUL_UP_INT:uint = 5661;
      
      public static const PT_SOUL_SKILL_QUICK:uint = 5662;
      
      public static const PT_EXTEND_SOUL_ABILIT:uint = 5663;
      
      public static const ST_EXTEND_SOUL_ABILIT:uint = 5664;
      
      public static const PT_EXTEND_SOUL_ABILIT_AHEAD:uint = 5665;
      
      public static const ST_EXTEND_SOUL_ABILIT_AHEAD:uint = 5666;
      
      public static const PT_CHANGE_SOUL_ABILIT:uint = 5667;
      
      public static const ST_CHANGE_SOUL_ABILIT:uint = 5668;
      
      public static const PT_CAN_EXTEND_ABILITY:uint = 5669;
      
      public static const ST_CAN_EXTEND_ABILITY:uint = 5670;
      
      public static const PT_REQUEST_CLEAR_ABILITY:uint = 5671;
      
      public static const ST_REQUEST_CLEAR_ABILITY:uint = 5672;
      
      public static const PT_REQUEST_CLEAR_ABILITY_OFFLINE:uint = 5673;
      
      public static const ST_REQUEST_CLEAR_ABILITY_OFFLINE:uint = 5674;
      
      public static const PT_REQUEST_CLOSE_CLEAR_ABILITY:uint = 5675;
      
      public static const ST_REQUEST_CLOSE_CLEAR_ABILITY:uint = 5676;
      
      public static const PT_CHOOSE_CHANGE_ABILITY:uint = 5677;
      
      public static const ST_CHOOSE_CHANGE_ABILITY:uint = 5678;
      
      public static const PT_SOUL_EXCHANGE_INFO:uint = 5679;
      
      public static const ST_SOUL_EXCHANGE_INFO:uint = 5680;
      
      public static const PT_SOUL_ORBMENT_INFO:uint = 5681;
      
      public static const ST_SOUL_ORBMENT_INFO:uint = 5682;
      
      public static const PT_SOUL_ORBMENT_UPGRADE:uint = 5683;
      
      public static const ST_SOUL_ORBMENT_UPGRADE:uint = 5684;
      
      public static const PT_SOUL_ORBMENT_SET_ITEM:uint = 5685;
      
      public static const ST_SOUL_ORBMENT_SET_ITEM:uint = 5686;
      
      public static const PT_SOUL_ORBMENT_ACTIVE_SKILL:uint = 5687;
      
      public static const ST_SOUL_ORBMENT_ACTIVE_SKILL:uint = 5688;
      
      public static const PT_SOUL_ORBMENT_STONE_RECORD:uint = 5689;
      
      public static const ST_SOUL_ORBMENT_STONE_RECORD:uint = 5690;
      
      public static const PT_SOUL_ORBMENT_SKILL_RECORD:uint = 5691;
      
      public static const ST_SOUL_ORBMENT_SkILL_RECORD:uint = 5692;
      
      public static const ST_SOUL_ORBMENT_SKILL_STONE:uint = 5801;
      
      public static const PT_SOUL_ORBMENT_GUIDE:uint = 5693;
      
      public static const ST_SOUL_ORBMENT_GUIDE:uint = 5694;
      
      public static const PT_TABU_SOUL_BY_UID:uint = 5695;
      
      public static const ST_TABU_SOUL_BY_UID:uint = 5696;
      
      public static const PT_MOUNT_SOUL_OF_TABU:uint = 5697;
      
      public static const ST_MOUNT_SOUL_OF_TABU:uint = 5698;
      
      public static const PT_UNMOUNT_SOUL_OF_TABU:uint = 5699;
      
      public static const ST_UNMOUNT_SOUL_OF_TABU:uint = 5700;
      
      public static const ST_TABU_SOUL_LOCK_INFO:uint = 5701;
      
      public static const PT_PLAYER_EVOL_DATA:uint = 5702;
      
      public static const ST_PLAYER_EVOL_DATA:uint = 5703;
      
      public static const ST_EVOL_PLAYER_DATA:uint = 5704;
      
      public static const PT_EVOL_SOUL:uint = 5705;
      
      public static const ST_EVOL_SOUL:uint = 5706;
      
      public static const ST_NOTIFY_AWAKE_SKILL:uint = 5707;
      
      public static const PT_WALKER_CHOOSE_BRANCH:uint = 5708;
      
      public static const ST_WALKER_CHOOSE_BRANCH:uint = 5709;
      
      public static const PT_WALKER_SHIELD_ACTIVE:uint = 5710;
      
      public static const PT_WALKER_REVENGE_ACTIVE:uint = 5711;
      
      public static const PT_WALKER_SYNTH_ITEM:uint = 5712;
      
      public static const ST_WALKER_SYNTH_ITEM:uint = 5713;
      
      public static const PT_WEAPON_SOUL_UNLOCK:uint = 5714;
      
      public static const ST_WEAPON_SOUL_UNLOCK:uint = 5715;
      
      public static const PT_WEAPON_SOUL_LEVEL_UP:uint = 5716;
      
      public static const ST_WEAPON_SOUL_LEVEL_UP:uint = 5717;
      
      public static const PT_INSCRIPTION_ADD_HOLE:uint = 5718;
      
      public static const ST_INSCRIPTION_ADD_HOLE:uint = 5719;
      
      public static const PT_INSCRIPTION_OPEN:uint = 5720;
      
      public static const ST_INSCRIPTION_OPEN:uint = 5721;
      
      public static const PT_SOUL_TREASURE_USE:uint = 5722;
      
      public static const ST_SOUL_TREASURE_USE:uint = 5723;
      
      public static const PT_SOUL_TREASURE_LEVEL_UP:uint = 5724;
      
      public static const ST_SOUL_TREASURE_LEVEL_UP:uint = 5725;
      
      public static const PT_HELL_SEVEN_GOD_DATA:uint = 5778;
      
      public static const ST_HELL_SEVEN_GOD_DATA:uint = 5779;
      
      public static const PT_HELL_SEVEN_GOD_ACTIVE:uint = 5780;
      
      public static const ST_HELL_SEVEN_GOD_ACTIVE:uint = 5781;
      
      public static const PT_HELL_SEVEN_GOD_BIG_REWARD:uint = 5782;
      
      public static const ST_HELL_SEVEN_GOD_BIG_REWARD:uint = 5783;
      
      public static const PT_HELL_SEVEN_GOD_TASK_REWARD:uint = 5784;
      
      public static const ST_HELL_SEVEN_GOD_TASK_REWARD:uint = 5785;
      
      public static const PT_HELL_SEVEN_GOD_LOTTERY:uint = 5794;
      
      public static const ST_HELL_SEVEN_GOD_LOTTERY:uint = 5795;
      
      public static const PT_GOD_WEAPON_RISE_DATA:uint = 5943;
      
      public static const ST_GOD_WEAPON_RISE_DATA:uint = 5944;
      
      public static const PT_GOD_WEAPON_RISE_LOTTERY:uint = 5945;
      
      public static const ST_GOD_WEAPON_RISE_LOTTERY:uint = 5946;
      
      public static const PT_GOD_WEAPON_RISE_TASK_REWARD:uint = 5947;
      
      public static const ST_GOD_WEAPON_RISE_TASK_REWARD:uint = 5948;
      
      public static const PT_ACTUAL_ITEM_GET_INFO:uint = 9205;
      
      public static const ST_ACTUAL_ITEM_GET_INFO:uint = 9206;
      
      public static const PT_ACTUAL_ITEM_SET_INFO:uint = 9207;
      
      public static const ST_ACTUAL_ITEM_SET_INFO:uint = 9208;
      
      public static const PT_SOUL_TYPE_GUIDE:uint = 5792;
      
      public static const ST_SOUL_TYPE_GUIDE:uint = 5793;
      
      public static const PT_INVITE_PK:uint = 5888;
      
      public static const ST_INVITE_PK:uint = 5889;
      
      public static const PT_ANSWER_PK:uint = 5890;
      
      public static const ST_REFUSE_PK:uint = 5891;
      
      public static const ST_INVITE_PK_TIMEOUT:uint = 5892;
      
      public static const ST_RAND_GENERAL:uint = 5893;
      
      public static const ST_OHTER_GENERAL:uint = 5894;
      
      public static const PT_SURE_GENERAL:uint = 5895;
      
      public static const ST_ENTER_PK:uint = 5896;
      
      public static const ST_PREPARE_PHRASE:uint = 5897;
      
      public static const ST_FIGHT_PHRASE:uint = 5898;
      
      public static const ST_PRESENT_PHRASE:uint = 5899;
      
      public static const ST_FIGHT_RES:uint = 5900;
      
      public static const ST_PK_KILL_TWO:uint = 5901;
      
      public static const ST_PK_KILL_THREE:uint = 5902;
      
      public static const ST_PK_RES:uint = 5903;
      
      public static const ST_LEAVE_PK:uint = 5904;
      
      public static const ST_PK_EXCEPTION:uint = 5905;
      
      public static const ST_PK_OTHER_OFFLINE:uint = 5906;
      
      public static const PT_PK_LOAD_RES_OK:uint = 5907;
      
      public static const ST_PK_LOAD_RES_OK:uint = 5908;
      
      public static const ST_NTF_PK_UP:uint = 5909;
      
      public static const ST_PK2_ENTER:uint = 5910;
      
      public static const ST_PK2_LOADRES:uint = 5911;
      
      public static const ST_PK2_START:uint = 5912;
      
      public static const ST_PK2_END:uint = 5913;
      
      public static const ST_PK2_EXCEPTION:uint = 5914;
      
      public static const PT_PK2_MATCH_START:uint = 5915;
      
      public static const ST_PK2_MATCH_START:uint = 5916;
      
      public static const PT_PK2_MATCH_STOP:uint = 5917;
      
      public static const ST_PK2_MATCH_STOP:uint = 5918;
      
      public static const PT_GROUP_SWITCH_BEGIN:uint = 5919;
      
      public static const ST_GROUP_SWITCH_BEGIN:uint = 5920;
      
      public static const ST_ROOM_SWITCH:uint = 5921;
      
      public static const PT_PK2_LOADRES:uint = 5922;
      
      public static const ST_PK2_KILL_CNT:uint = 5923;
      
      public static const ST_PK2_REWARD:uint = 5924;
      
      public static const PT_PK2_LOGIN_PK:uint = 5925;
      
      public static const PT_PK2_BACK_TO_GS:uint = 5926;
      
      public static const PT_GROUP_SWITCH_CALC:uint = 5927;
      
      public static const ST_GROUP_SWITCH_CALC:uint = 5928;
      
      public static const ST_PK2_REBIRTH:uint = 5929;
      
      public static const PT_GROUP_SWITCH_END:uint = 5930;
      
      public static const ST_GROUP_SWITCH_END:uint = 5931;
      
      public static const ST_PK2_DEATH_CNT:uint = 5932;
      
      public static const ST_PK2_DAM_OUTPUT:uint = 5933;
      
      public static const PT_PK1V1_SPECIFIED_START:uint = 5934;
      
      public static const ST_PK1V1_SPECIFIED_START:uint = 5935;
      
      public static const PT_PK_DAN_DATA:uint = 5936;
      
      public static const ST_PK_DAN_DATA:uint = 5937;
      
      public static const PT_PK_DAN_REWARD:uint = 5938;
      
      public static const ST_PK_DAN_REWARD:uint = 5939;
      
      public static const PT_SOUL_TREASURE_USE_QUICK:uint = 5940;
      
      public static const ST_SOUL_TREASURE_USE_QUICK:uint = 5941;
      
      public static const ST_PK_DAN_USE_PROTECT_ITEM:uint = 5942;
      
      public static const PT_GET_SOUL_COLLECT_INFO:uint = 8192;
      
      public static const PT_GET_SOUL_COLLECT_REWARD:uint = 8193;
      
      public static const ST_SOUL_COLLECT_INFO:uint = 8194;
      
      public static const ST_SOUL_COLLECT_REWARD:uint = 8195;
      
      public static const PT_GET_SPRING_ITEM:uint = 8196;
      
      public static const ST_SPRING_ACTIVITY_FLAG:uint = 8197;
      
      public static const ST_ACTIVITY_COMPLETE:uint = 8198;
      
      public static const ST_SUMMER_REWARD:uint = 8199;
      
      public static const ST_GET_HIDE_LIST:uint = 8200;
      
      public static const PT_GET_DAILY_REWARD:uint = 8201;
      
      public static const PT_GET_MONTHLY_REWARD:uint = 8202;
      
      public static const ST_GET_MONTHLY_REWARD:uint = 8203;
      
      public static const PT_HIDE_ACCEPT:uint = 8204;
      
      public static const PT_HIDE_BUY:uint = 8205;
      
      public static const PT_HIDE_COLLECT_ITEM:uint = 8206;
      
      public static const ST_HIDE_STATE:uint = 8207;
      
      public static const ST_HIDE_FINISH_COUNT:uint = 8208;
      
      public static const PT_MALL_ACTIVITY_INFO:uint = 8209;
      
      public static const ST_MALL_ACTIVITY_INFO:uint = 8210;
      
      public static const PT_MALL_ACTIVITY_NEXT_ROUND:uint = 8211;
      
      public static const ST_MALL_ACTIVITY_NEXT_ROUND:uint = 8212;
      
      public static const PT_MALL_ACTIVITY_GET_REWARD:uint = 8213;
      
      public static const ST_MALL_ACTIVITY_GET_REWARD:uint = 8214;
      
      public static const PT_CHARGE_ACTIVITY_STATUS:uint = 8215;
      
      public static const ST_CHARGE_ACTIVITY_STATUS:uint = 8216;
      
      public static const PT_GET_CHARGE_ACTIVITY_REWARD:uint = 8217;
      
      public static const ST_GET_CHARGE_ACTIVITY_REWARD:uint = 8218;
      
      public static const PT_UPDATE_ORBMENT_TASK:uint = 8219;
      
      public static const ST_UPDATE_ORBMENT_TASK:uint = 8220;
      
      public static const PT_GET_ORBMENT_TASK_REWARD:uint = 8221;
      
      public static const ST_GET_ORBMENT_TASK_REWARD:uint = 8222;
      
      public static const PT_ENTER_ORBMENT_TASK:uint = 8223;
      
      public static const ST_ENTER_ORBMENT_TASK:uint = 8224;
      
      public static const ST_HIDE_BUY:uint = 8225;
      
      public static const PT_NOTIFY_MEMBER:uint = 8226;
      
      public static const ST_NOTIFY_MEMBER:uint = 8227;
      
      public static const PT_SPRING_ACT_STATE:uint = 8228;
      
      public static const ST_SPRING_ACT_STATE:uint = 8229;
      
      public static const PT_GET_SPRING_ACT_REWARD:uint = 8230;
      
      public static const ST_GET_SPRING_ACT_REWARD:uint = 8231;
      
      public static const PT_SPRING_BONUS:uint = 8232;
      
      public static const PT_SPRING_BONUS_STATE:uint = 8233;
      
      public static const ST_SPRING_BONUS_STATE:uint = 8234;
      
      public static const ST_SPRING_BONUS_REWARD:uint = 8235;
      
      public static const PT_NATION_INFO_PRIVY:uint = 8236;
      
      public static const ST_NATION_INFO_PRIVY:uint = 8237;
      
      public static const PT_NATION_INFO_TOTAL:uint = 8238;
      
      public static const ST_NATION_INFO_TOTAL:uint = 8239;
      
      public static const PT_NATION_ENTER:uint = 8240;
      
      public static const ST_NATION_ENTER:uint = 8241;
      
      public static const PT_NATION_LEVEL_REWARD:uint = 8242;
      
      public static const ST_NATION_LEVEL_REWARD:uint = 8243;
      
      public static const PT_NATION_DONATE:uint = 8244;
      
      public static const ST_NATION_DONATE:uint = 8245;
      
      public static const PT_NATION_CONTRIBUTE:uint = 8246;
      
      public static const ST_NATION_CONTRIBUTE:uint = 8247;
      
      public static const PT_NATION_BUY:uint = 8248;
      
      public static const ST_NATION_BUY:uint = 8249;
      
      public static const PT_NATION_DONATE_INFO:uint = 8250;
      
      public static const ST_NATION_DONATE_INFO:uint = 8251;
      
      public static const PT_NATION_LOTTERY:uint = 8252;
      
      public static const ST_NATION_LOTTERY:uint = 8253;
      
      public static const PT_NATION_RANK_INFO:uint = 8254;
      
      public static const ST_NATION_RANK_INFO:uint = 8255;
      
      public static const PT_NATION_LAST_RANK_INFO:uint = 8256;
      
      public static const ST_NATION_LAST_RANK_INFO:uint = 8257;
      
      public static const PT_NATION_RANK_REWAD:uint = 8258;
      
      public static const ST_NATION_RANK_REWAD:uint = 8259;
      
      public static const PT_NATION_INVEST_INFO:uint = 8260;
      
      public static const ST_NATION_INVEST_INFO:uint = 8261;
      
      public static const PT_NATION_INVEST_SET:uint = 8262;
      
      public static const ST_NATION_INVEST_SET:uint = 8263;
      
      public static const PT_NATION_INVEST_GET:uint = 8264;
      
      public static const ST_NATION_INVEST_GET:uint = 8265;
      
      public static const PT_CHARGE_INVEST_INFO:uint = 8266;
      
      public static const ST_CHARGE_INVEST_INFO:uint = 8267;
      
      public static const PT_CHARGE_INVEST_GET:uint = 8268;
      
      public static const ST_CHARGE_INVEST_GET:uint = 8269;
      
      public static const PT_MINIGAME_DEMOND_SCORE:uint = 8270;
      
      public static const ST_MINIGAME_DEMOND_SCORE:uint = 8271;
      
      public static const PT_MINIGAME_DEMOND_EXCHANGE:uint = 8272;
      
      public static const ST_MINIGAME_DEMOND_EXCHANGE:uint = 8273;
      
      public static const PT_MINIGAME_DEMOND_EXCHANGE_INFO:uint = 8274;
      
      public static const ST_MINIGAME_DEMOND_EXCHANGE_INFO:uint = 8275;
      
      public static const PT_GP_SUNCE_DATA:uint = 8276;
      
      public static const ST_GP_SUNCE_DATA:uint = 8277;
      
      public static const PT_GP_SUNCE_REWARD:uint = 8278;
      
      public static const ST_GP_SUNCE_REWARD:uint = 8279;
      
      public static const PT_MINIGAME_RANK_LIST:uint = 8280;
      
      public static const ST_MINIGAME_RANK_LIST:uint = 8281;
      
      public static const PT_UPDATE_MINIGAME_TIME:uint = 8282;
      
      public static const PT_GP_GIFT_INFO:uint = 8283;
      
      public static const ST_GP_GIFT_INFO:uint = 8284;
      
      public static const PT_GP_GIFT_REWARD:uint = 8285;
      
      public static const ST_GP_GIFT_REWARD:uint = 8286;
      
      public static const PT_SCRATCH_DATA:uint = 8287;
      
      public static const ST_SCRATCH_DATA:uint = 8288;
      
      public static const PT_SCRATCH_SOUL:uint = 8289;
      
      public static const ST_SCRATCH_SOUL:uint = 8290;
      
      public static const PT_SCRATCH_GOLD2LORD:uint = 8291;
      
      public static const ST_SCRATCH_GOLD2LORD:uint = 8292;
      
      public static const PT_SCRATCH_EXCHANGE:uint = 8293;
      
      public static const ST_SCRATCH_EXCHANGE:uint = 8294;
      
      public static const PT_SCRATCH_EXTEND_ABILITY:uint = 8295;
      
      public static const ST_SCRATCH_EXTEND_ABILITY:uint = 8296;
      
      public static const PT_DRAGON_BALL_DATA:uint = 8297;
      
      public static const ST_DRAGON_BALL_DATA:uint = 8298;
      
      public static const PT_DRAGON_BALL_RECOVER:uint = 8299;
      
      public static const ST_DRAGON_BALL_RECOVER:uint = 8300;
      
      public static const PT_DRAGON_BALL_REWARD:uint = 8301;
      
      public static const ST_DRAGON_BALL_REWARD:uint = 8302;
      
      public static const PT_DRAGON_BALL_ALL_REWARD:uint = 8303;
      
      public static const ST_DRAGON_BALL_ALL_REWARD:uint = 8304;
      
      public static const PT_ZFEI_TEST_DATA:uint = 8305;
      
      public static const ST_ZFEI_TEST_DATA:uint = 8306;
      
      public static const PT_ZFEI_TEST_DEPOSIT:uint = 8307;
      
      public static const ST_ZFEI_TEST_DEPOSIT:uint = 8308;
      
      public static const PT_ZFEI_TEST_ANSWER:uint = 8309;
      
      public static const ST_ZFEI_TEST_ANSWER:uint = 8310;
      
      public static const PT_GP_DISCOUNT_BUY:uint = 8311;
      
      public static const ST_GP_DISCOUNT_BUY:uint = 8312;
      
      public static const PT_BLSUP_DATA:uint = 8313;
      
      public static const ST_BLSUP_DATA:uint = 8314;
      
      public static const PT_BLSUP_REWARD:uint = 8315;
      
      public static const ST_BLSUP_REWARD:uint = 8316;
      
      public static const PT_MOONCAKE_DATA:uint = 8317;
      
      public static const ST_MOONCAKE_DATA:uint = 8318;
      
      public static const PT_MOONCAKE_GET_TENGU:uint = 8319;
      
      public static const ST_MOONCAKE_GET_TENGU:uint = 8320;
      
      public static const PT_UNTAKE_CRYSTAL:uint = 8321;
      
      public static const ST_UNTAKE_CRYSTAL:uint = 8322;
      
      public static const PT_TAKE_CRYSTAL:uint = 8323;
      
      public static const ST_TAKE_CRYSTAL:uint = 8324;
      
      public static const PT_MASS_CHANGE_ADV:uint = 8325;
      
      public static const PT_MASS_EXPLORE:uint = 8326;
      
      public static const PT_MASS_EXCHANEGE:uint = 8327;
      
      public static const PT_MASS_DATA:uint = 8328;
      
      public static const ST_MASS_DATA:uint = 8329;
      
      public static const ST_MASS_RESULT:uint = 8330;
      
      public static const PT_MASS_RIGHT_POS:uint = 8331;
      
      public static const PT_MOONWAR_DATA:uint = 8332;
      
      public static const ST_MOONWAR_DATA:uint = 8333;
      
      public static const PT_MOONWAR_EXPLOIT_REWARD:uint = 8334;
      
      public static const ST_MOONWAR_EXPLOIT_REWARD:uint = 8335;
      
      public static const PT_MOONWAR_FINAL_REWARD:uint = 8336;
      
      public static const ST_MOONWAR_FINAL_REWARD:uint = 8337;
      
      public static const ST_NOTIFY_MOONWAR_EXPLOIT:uint = 8338;
      
      public static const PT_INVADE_DATA:uint = 8339;
      
      public static const ST_INVADE_DATA:uint = 8340;
      
      public static const PT_INVADE_DEFEAT:uint = 8341;
      
      public static const ST_INVADE_DEFEAT:uint = 8342;
      
      public static const ST_INVADE_LOSS:uint = 8343;
      
      public static const PT_HUNTER_DATA:uint = 8344;
      
      public static const ST_HUNTER_DATA:uint = 8345;
      
      public static const PT_JOIN_HUNTER_CAMP:uint = 8346;
      
      public static const ST_JOIN_HUNTER_CAMP:uint = 8347;
      
      public static const PT_HUNTER_UNTAKE_COIN:uint = 8348;
      
      public static const ST_HUNTER_UNTAKE_COIN:uint = 8349;
      
      public static const PT_HUNTER_TAKE_COIN:uint = 8350;
      
      public static const ST_HUNTER_TAKE_COIN:uint = 8351;
      
      public static const PT_HUNTER_EARN_COIN:uint = 8352;
      
      public static const ST_HUNTER_EARN_COIN:uint = 8353;
      
      public static const PT_HUNTER_EXCHANGE:uint = 8354;
      
      public static const ST_HUNTER_EXCHANGE:uint = 8355;
      
      public static const PT_LOG_ACT_BODY:uint = 8356;
      
      public static const PT_ACTIVITY_REWARD:uint = 8357;
      
      public static const ST_ACTIVITY_REWARD:uint = 8358;
      
      public static const PT_TAKE_ACTIVITY_REWARD:uint = 8359;
      
      public static const ST_TAKE_ACTIVITY_REWARD:uint = 8360;
      
      public static const PT_GM_GIVE_CON_DATA:uint = 8361;
      
      public static const ST_GM_GIVE_CON_DATA:uint = 8362;
      
      public static const PT_GM_GIVE_CON_REWARD:uint = 8363;
      
      public static const ST_GM_GIVE_CON_REWARD:uint = 8364;
      
      public static const ST_ACTIVITY_CONDITION_FAILED:uint = 8365;
      
      public static const PT_MAGIC_GUANFENG_DATA:uint = 8366;
      
      public static const ST_MAGIC_GUANFENG_DATA:uint = 8367;
      
      public static const PT_MAGIC_REAP_SOUL:uint = 8368;
      
      public static const ST_MAGIC_REAP_SOUL:uint = 8369;
      
      public static const PT_GET_MAGIC_REWARD:uint = 8370;
      
      public static const ST_GET_MAGIC_REWARD:uint = 8371;
      
      public static const ST_TAKE_GUANFENG_JADE:uint = 8372;
      
      public static const PT_TAKE_GUANFENG_JADE:uint = 8373;
      
      public static const ST_MAGIC_FWJT_RANK:uint = 8374;
      
      public static const PT_TAKE_MAGIC_GUANFENG:uint = 8375;
      
      public static const ST_TAKE_MAGIC_GUANFENG:uint = 8376;
      
      public static const PT_RETURN_DATA:uint = 8377;
      
      public static const ST_RETURN_DATA:uint = 8378;
      
      public static const PT_RETURN_REWARD:uint = 8379;
      
      public static const ST_RETURN_REWARD:uint = 8380;
      
      public static const PT_WATER_DATA:uint = 8381;
      
      public static const ST_WATER_DATA:uint = 8382;
      
      public static const PT_WATER_EXCH:uint = 8383;
      
      public static const ST_WATER_EXCH:uint = 8384;
      
      public static const PT_TUBO_SOULUP_DATA:uint = 8385;
      
      public static const ST_TUBO_SOULUP_DATA:uint = 8386;
      
      public static const PT_TUBO_SOULUP_GET:uint = 8387;
      
      public static const ST_TUBO_SOULUP_GET:uint = 8388;
      
      public static const PT_GP_FASHION_DATA:uint = 8389;
      
      public static const ST_GP_FASHION_DATA:uint = 8390;
      
      public static const PT_GET_GP_FASHION_REWARD:uint = 8391;
      
      public static const ST_GET_GP_FASHION_REWARD:uint = 8392;
      
      public static const PT_SEAL_DATA:uint = 8393;
      
      public static const ST_SEAL_DATA:uint = 8394;
      
      public static const PT_SEAL_ROLL:uint = 8395;
      
      public static const ST_SEAL_ROLL:uint = 8396;
      
      public static const PT_SEAL_EXCH:uint = 8397;
      
      public static const ST_SEAL_EXCH:uint = 8398;
      
      public static const PT_CAPTURE_STAR_DATA:uint = 8399;
      
      public static const ST_CAPTURE_STAR_DATA:uint = 8400;
      
      public static const PT_GET_CAPTURE_STAR_REWARD:uint = 8401;
      
      public static const ST_GET_CAPTURE_STAR_REWARD:uint = 8402;
      
      public static const ST_CAPTURE_STAR_FINISH_CONDS:uint = 8403;
      
      public static const PT_PICK_SEAL:uint = 8404;
      
      public static const ST_PICK_SEAL:uint = 8405;
      
      public static const PT_CLICK_BUBBLE_REWARD:uint = 8406;
      
      public static const ST_CLICK_BUBBLE_REWARD:uint = 8407;
      
      public static const PT_CLICK_BUBBLE_DATA:uint = 8408;
      
      public static const ST_CLICK_BUBBLE_DATA:uint = 8409;
      
      public static const PT_HM_DATA:uint = 8410;
      
      public static const ST_HM_DATA:uint = 8411;
      
      public static const PT_HM_ROLL:uint = 8412;
      
      public static const ST_HM_ROLL:uint = 8413;
      
      public static const PT_MALL_ACTIVITY_EXTEND_ABILITY:uint = 8414;
      
      public static const ST_MALL_ACTIVITY_EXTEND_ABILITY:uint = 8415;
      
      public static const PT_FISHING_DATA:uint = 8416;
      
      public static const ST_FISHING_DATA:uint = 8417;
      
      public static const PT_BUY_FISHING_TOOLS:uint = 8418;
      
      public static const ST_BUY_FISHING_TOOLS:uint = 8419;
      
      public static const PT_FISHING_FINISH_PASS:uint = 8420;
      
      public static const ST_FISHING_FINISH_PASS:uint = 8421;
      
      public static const PT_PASS_EXTRA_REWAED:uint = 8422;
      
      public static const ST_PASS_EXTRA_REWAED:uint = 8423;
      
      public static const PT_GUESS_RIDDLES_DATA:uint = 8424;
      
      public static const ST_GUESS_RIDDLES_DATA:uint = 8425;
      
      public static const PT_RIDDLES_SET_QUESTION:uint = 8426;
      
      public static const ST_RIDDLES_SET_QUESTION:uint = 8427;
      
      public static const PT_RIDDLES_GET_QUESTION:uint = 8428;
      
      public static const ST_RIDDLES_GET_QUESTION:uint = 8429;
      
      public static const PT_RIDDLES_ANS_QUESTION:uint = 8430;
      
      public static const ST_RIDDLES_ANS_QUESTION:uint = 8431;
      
      public static const PT_RIDDLES_MAKE_LANTERN:uint = 8432;
      
      public static const ST_RIDDLES_MAKE_LANTERN:uint = 8433;
      
      public static const PT_RIDDLES_EXCHANGE:uint = 8434;
      
      public static const ST_RIDDLES_EXCHANGE:uint = 8435;
      
      public static const PT_RIDDLES_REWARD:uint = 8436;
      
      public static const ST_RIDDLES_REWARD:uint = 8437;
      
      public static const PT_NATION_INVEST_OLD_REWARD:uint = 8438;
      
      public static const ST_NATION_INVEST_OLD_REWARD:uint = 8439;
      
      public static const PT_MAGICAL_TREE_DATA:uint = 8440;
      
      public static const ST_MAGICAL_TREE_DATA:uint = 8441;
      
      public static const PT_GET_MAGICAL_TREE:uint = 8442;
      
      public static const ST_GET_MAGICAL_TREE:uint = 8443;
      
      public static const PT_REAP_MAGICAL_TREE:uint = 8444;
      
      public static const ST_REAP_MAGICAL_TREE:uint = 8445;
      
      public static const PT_FALSE_TOWER_DATA:uint = 8446;
      
      public static const ST_FALSE_TOWER_DATA:uint = 8447;
      
      public static const PT_FALSE_TOWER_GET_REWARD:uint = 8448;
      
      public static const ST_FALSE_TOWER_GET_REWARD:uint = 8449;
      
      public static const PT_ZHOUTAI_PKKING_DATA:uint = 8450;
      
      public static const ST_ZHOUTAI_PKKING_DATA:uint = 8451;
      
      public static const ST_ZHOUTAI_FIGHT_WILL_ADD:uint = 8452;
      
      public static const PT_ZHOUTAI_PKKING_GET_REWARD:uint = 8453;
      
      public static const ST_ZHOUTAI_PKKING_GET_REWARD:uint = 8454;
      
      public static const PT_RETRIEVE_WEAPON_DATA:uint = 8455;
      
      public static const ST_RETRIEVE_WEAPON_DATA:uint = 8456;
      
      public static const PT_RETRIEVE_WEAPON_FORGING:uint = 8457;
      
      public static const ST_RETRIEVE_WEAPON_FORGING:uint = 8458;
      
      public static const PT_RETRIEVE_WEAPON_HAMMER:uint = 8459;
      
      public static const ST_RETRIEVE_WEAPON_HAMMER:uint = 8460;
      
      public static const PT_RETRIEVE_WEAPON_REWARD:uint = 8461;
      
      public static const ST_RETRIEVE_WEAPON_REWARD:uint = 8462;
      
      public static const ST_RETRIEVE_WEAPON_HAMMER_REWARD:uint = 8463;
      
      public static const PT_LUCKY_DATA:uint = 8464;
      
      public static const ST_LUCKY_DATA:uint = 8465;
      
      public static const PT_LUCKY_START:uint = 8466;
      
      public static const ST_LUCKY_START:uint = 8467;
      
      public static const PT_LUCKY_REWARD:uint = 8468;
      
      public static const ST_LUCKY_REWARD:uint = 8469;
      
      public static const PT_FOOL_DATA:uint = 8470;
      
      public static const ST_FOOL_DATA:uint = 8471;
      
      public static const PT_FOOL_EXCH:uint = 8472;
      
      public static const ST_FOOL_EXCH:uint = 8473;
      
      public static const PT_FOOL_TASK_REWARD:uint = 8474;
      
      public static const ST_FOOL_TASK_REWARD:uint = 8475;
      
      public static const ST_FOOL_CNT_GET:uint = 8476;
      
      public static const PT_CATCH_GHOST_DATA:uint = 8477;
      
      public static const ST_CATCH_GHOST_DATA:uint = 8478;
      
      public static const PT_CATCH_GHOST_DEL_BOMB:uint = 9154;
      
      public static const ST_CATCH_GHOST_DEL_BOMB:uint = 9155;
      
      public static const PT_GET_CATCH_GHOST_PASS_ID:uint = 9156;
      
      public static const ST_GET_CATCH_GHOST_PASS_ID:uint = 9157;
      
      public static const PT_GET_CATCH_GHOST_PASS_ITEM:uint = 9158;
      
      public static const ST_GET_CATCH_GHOST_PASS_ITEM:uint = 9159;
      
      public static const PT_GET_CATCH_GHOST_BIG_REWARD:uint = 9160;
      
      public static const ST_GET_CATCH_GHOST_BIG_REWARD:uint = 9161;
      
      public static const PT_CATCH_GHOST_BOMB_SYNTH:uint = 9162;
      
      public static const ST_CATCH_GHOST_BOMB_SYNTH:uint = 9163;
      
      public static const PT_GET_PLAYER_SECT_DATA_LIST:uint = 9168;
      
      public static const ST_GET_PLAYER_SECT_DATA_LIST:uint = 9169;
      
      public static const PT_SET_PLAYER_SECT_SOUL:uint = 9170;
      
      public static const ST_SET_PLAYER_SECT_SOUL:uint = 9171;
      
      public static const PT_SET_PLAYER_SECT_ACTIVE:uint = 9172;
      
      public static const ST_SET_PLAYER_SECT_ACTIVE:uint = 9173;
      
      public static const PT_GET_PLAYER_SECT_VAL_REWARD_DATA:uint = 9174;
      
      public static const ST_GET_PLAYER_SECT_VAL_REWARD_DATA:uint = 9175;
      
      public static const PT_GET_PLAYER_SECT_VAL_REWARD:uint = 9176;
      
      public static const ST_GET_PLAYER_SECT_VAL_REWARD:uint = 9177;
      
      public static const PT_SET_PLAYER_PRIVATE_CHAT:uint = 3414;
      
      public static const ST_SET_PLAYER_PRIVATE_CHAT:uint = 3415;
      
      public static const PT_GET_PLAYER_PRIVATE_CHAT_LIST:uint = 3416;
      
      public static const ST_GET_PLAYER_PRIVATE_CHAT_LIST:uint = 3417;
      
      public static const ST_CATCH_GHOST_PRESENT_CHARM:uint = 8479;
      
      public static const ST_CATCH_GHOST_AREA_DATA:uint = 8480;
      
      public static const PT_CATCH_GHOST_ENTER_AREA:uint = 8481;
      
      public static const ST_CATCH_GHOST_ENTER_AREA:uint = 8482;
      
      public static const PT_CATCH_GHOST_CATCH:uint = 8483;
      
      public static const ST_CATCH_GHOST_CATCH:uint = 8484;
      
      public static const PT_CATCH_GHOST_EXCHANGE:uint = 8485;
      
      public static const ST_CATCH_GHOST_EXCHANGE:uint = 8486;
      
      public static const PT_ALPACA_DATA:uint = 8487;
      
      public static const ST_ALPACA_DATA:uint = 8488;
      
      public static const PT_ALPACA_OPS:uint = 8489;
      
      public static const ST_ALPACA_OPS:uint = 8490;
      
      public static const PT_ALPACA_REWARD:uint = 8491;
      
      public static const ST_ALPACA_REWARD:uint = 8492;
      
      public static const PT_TAOYUAN_ENCOUNTER_DATA:uint = 8493;
      
      public static const ST_TAOYUAN_ENCOUNTER_DATA:uint = 8494;
      
      public static const ST_TAOYUAN_ENCOUNTER_START:uint = 8495;
      
      public static const ST_TAOYUAN_ENCOUNTER_END:uint = 8496;
      
      public static const PT_TAOYUAN_ENCOUNTER_COND_REWARD:uint = 8497;
      
      public static const ST_TAOYUAN_ENCOUNTER_COND_REWARD:uint = 8498;
      
      public static const PT_TAOYUAN_ENCOUNTER_FINAL_REWARD:uint = 8499;
      
      public static const ST_TAOYUAN_ENCOUNTER_FINAL_REWARD:uint = 8500;
      
      public static const PT_AWAKE_SUNRU_DATA:uint = 8501;
      
      public static const ST_AWAKE_SUNRU_DATA:uint = 8502;
      
      public static const PT_AWAKE_SUNRU_COMPLETE:uint = 8503;
      
      public static const ST_AWAKE_SUNRU_COMPLETE:uint = 8504;
      
      public static const PT_AWAKE_SUNRU_REWARD:uint = 8505;
      
      public static const ST_AWAKE_SUNRU_REWARD:uint = 8506;
      
      public static const PT_AWAKE_SUNRU_SECOND_DATA:uint = 8507;
      
      public static const ST_AWAKE_SUNRU_SECOND_DATA:uint = 8508;
      
      public static const PT_AWAKE_SUNRU_SECOND_AWAKE:uint = 8509;
      
      public static const ST_AWAKE_SUNRU_SECOND_AWAKE:uint = 8510;
      
      public static const PT_AWAKE_SUNRU_SECOND_ACC:uint = 8511;
      
      public static const ST_AWAKE_SUNRU_SECOND_ACC:uint = 8512;
      
      public static const PT_AWAKE_SUNRU_SECOND_REWARD:uint = 8513;
      
      public static const ST_AWAKE_SUNRU_SECOND_REWARD:uint = 8514;
      
      public static const PT_EXPED_TREE_DATA:uint = 8515;
      
      public static const ST_EXPED_TREE_DATA:uint = 8516;
      
      public static const PT_EXPED_TREE_TASK_REWARD:uint = 8517;
      
      public static const ST_EXPED_TREE_TASK_REWARD:uint = 8518;
      
      public static const PT_EXPED_TREE_TOTAL_REWARD:uint = 8519;
      
      public static const ST_EXPED_TREE_TOTAL_REWARD:uint = 8520;
      
      public static const PT_EXPED_TREE_EXCH:uint = 8521;
      
      public static const ST_EXPED_TREE_EXCH:uint = 8522;
      
      public static const PT_MYSTERIOUS_TRADER_DATA:uint = 8523;
      
      public static const ST_MYSTERIOUS_TRADER_DATA:uint = 8524;
      
      public static const PT_MYSTERIOUS_TRADER_REFRESH:uint = 8525;
      
      public static const ST_MYSTERIOUS_TRADER_REFRESH:uint = 8526;
      
      public static const PT_MYSTERIOUS_TRADER_BUY:uint = 8527;
      
      public static const ST_MYSTERIOUS_TRADER_BUY:uint = 8528;
      
      public static const PT_RECOUP_DATA:uint = 8529;
      
      public static const ST_RECOUP_DATA:uint = 8530;
      
      public static const PT_RECOUP_REWARD:uint = 8531;
      
      public static const ST_RECOUP_REWARD:uint = 8532;
      
      public static const PT_AWAKE_SUNRU_THIRD_DATA:uint = 8533;
      
      public static const ST_AWAKE_SUNRU_THIRD_DATA:uint = 8534;
      
      public static const PT_AWAKE_SUNRU_THIRD_REWARD:uint = 8535;
      
      public static const ST_AWAKE_SUNRU_THIRD_REWARD:uint = 8536;
      
      public static const PT_DIAOCHAN_LOTTERY_DATA:uint = 8537;
      
      public static const ST_DIAOCHAN_LOTTERY_DATA:uint = 8538;
      
      public static const PT_DIAOCHAN_LOTTERY_GET_KEYS:uint = 8539;
      
      public static const ST_DIAOCHAN_LOTTERY_GET_KEYS:uint = 8540;
      
      public static const PT_DIAOCHAN_LOTTERY_LOTTERY:uint = 8541;
      
      public static const ST_DIAOCHAN_LOTTERY_LOTTERY:uint = 8542;
      
      public static const PT_DIAOCHAN_LOTTERY_MALL_BUY:uint = 8543;
      
      public static const ST_DIAOCHAN_LOTTERY_MALL_BUY:uint = 8544;
      
      public static const PT_MYSTERIOUS_TRADER_PRESENT:uint = 8545;
      
      public static const ST_MYSTERIOUS_TRADER_PRESENT:uint = 8546;
      
      public static const PT_ARENA_VOTE_DATA:uint = 8547;
      
      public static const ST_ARENA_VOTE_DATA:uint = 8548;
      
      public static const PT_ARENA_VOTE_VOTE:uint = 8549;
      
      public static const ST_ARENA_VOTE_VOTE:uint = 8550;
      
      public static const PT_SWIMMER_TRIALS_DATA:uint = 8551;
      
      public static const ST_SWIMMER_TRIALS_DATA:uint = 8552;
      
      public static const PT_SWIMMER_TRIALS_GET_REWARD:uint = 8553;
      
      public static const ST_SWIMMER_TRIALS_GET_REWARD:uint = 8554;
      
      public static const PT_DRAGON_BOAT_DATA:uint = 8555;
      
      public static const ST_DRAGON_BOAT_DATA:uint = 8556;
      
      public static const PT_DRAGON_BOAT_REWARD:uint = 8557;
      
      public static const ST_DRAGON_BOAT_REWARD:uint = 8558;
      
      public static const PT_DRAGON_BOAT_SET:uint = 8559;
      
      public static const ST_DRAGON_BOAT_SET:uint = 8560;
      
      public static const PT_ANNIVERSARY_DATA:uint = 8561;
      
      public static const ST_ANNIVERSARY_DATA:uint = 8562;
      
      public static const PT_ANNIVERSARY_VOTE_INFO:uint = 8563;
      
      public static const ST_ANNIVERSARY_VOTE_INFO:uint = 8564;
      
      public static const PT_ANNIVERSARY_VOTE:uint = 8565;
      
      public static const ST_ANNIVERSARY_VOTE:uint = 8566;
      
      public static const PT_ANNIVERSARY_BLESSING_COMMIT:uint = 8567;
      
      public static const ST_ANNIVERSARY_BLESSING_COMMIT:uint = 8568;
      
      public static const PT_ANNIVERSARY_BLESSING_REWARD:uint = 8569;
      
      public static const ST_ANNIVERSARY_BLESSING_REWARD:uint = 8570;
      
      public static const PT_ANNIVERSARY_TASK_REWARD:uint = 8571;
      
      public static const ST_ANNIVERSARY_TASK_REWARD:uint = 8572;
      
      public static const PT_ANNIVERSARY_JIGSAW_SOLVED:uint = 8573;
      
      public static const ST_ANNIVERSARY_JIGSAW_SOLVED:uint = 8574;
      
      public static const PT_ANNIVERSARY_BLESSING_RECORD:uint = 8575;
      
      public static const ST_ANNIVERSARY_BLESSING_RECORD:uint = 8576;
      
      public static const PT_ANNIVERSARY_MISSION_DATA:uint = 8577;
      
      public static const ST_ANNIVERSARY_MISSION_DATA:uint = 8578;
      
      public static const PT_ANNIVERSARY_MISSION_REWARD:uint = 8579;
      
      public static const ST_ANNIVERSARY_MISSION_REWARD:uint = 8580;
      
      public static const PT_ANNIVERSARY_MISSION_TOTAL_REWARD:uint = 8581;
      
      public static const ST_ANNIVERSARY_MISSION_TOTAL_REWARD:uint = 8582;
      
      public static const PT_KONGMING_DATA:uint = 8583;
      
      public static const ST_KONGMING_DATA:uint = 8584;
      
      public static const PT_KONGMING_FIRST:uint = 8585;
      
      public static const ST_KONGMING_FIRST:uint = 8586;
      
      public static const PT_KONGMING_WISH:uint = 8587;
      
      public static const ST_KONGMING_WISH:uint = 8588;
      
      public static const PT_KONGMING_REWARD:uint = 8589;
      
      public static const ST_KONGMING_REWARD:uint = 8590;
      
      public static const PT_KONGMING_CONFIRM:uint = 8591;
      
      public static const ST_KONGMING_CONFIRM:uint = 8592;
      
      public static const PT_ARENA_COMPETITION_DATA:uint = 8593;
      
      public static const ST_ARENA_COMPETITION_DATA:uint = 8594;
      
      public static const PT_GET_ARENA_RANK_LIST:uint = 6669;
      
      public static const ST_GET_ARENA_RANK_LIST:uint = 6670;
      
      public static const PT_ENTER_ARENA_COMPETITION:uint = 8595;
      
      public static const ST_ENTER_ARENA_COMPETITION:uint = 8596;
      
      public static const ST_ARENA_COMPTITION_PROCESS:uint = 8597;
      
      public static const PT_ARENA_COMPETITION_APPLY_FIGHT:uint = 8598;
      
      public static const ST_ARENA_COMPETITION_APPLY_FIGHT:uint = 8599;
      
      public static const ST_ARENA_COMPETITION_REWARD:uint = 8600;
      
      public static const PT_ARENA_COMPETITION_SUCCESSION:uint = 8601;
      
      public static const ST_ARENA_COMPETITION_SUCCESSION:uint = 8602;
      
      public static const PT_OLD_PLAYER_BACK_DATA:uint = 8603;
      
      public static const ST_OLD_PLAYER_BACK_DATA:uint = 8604;
      
      public static const PT_OLD_PLAYER_BACK_REWARD:uint = 8605;
      
      public static const ST_OLD_PLAYER_BACK_REWARD:uint = 8606;
      
      public static const PT_OLD_PLAYER_BACK_SIGNIN:uint = 8607;
      
      public static const ST_OLD_PLAYER_BACK_SIGNIN:uint = 8608;
      
      public static const PT_STRENGTHEN_CHENGONG_DATA:uint = 8609;
      
      public static const ST_STRENGTHEN_CHENGONG_DATA:uint = 8610;
      
      public static const PT_STRENGTHEN_CHENGONG_REWARD:uint = 8611;
      
      public static const ST_STRENGTHEN_CHENGONG_REWARD:uint = 8612;
      
      public static const PT_STRENGTHEN_CHENGONG_PUZZLE:uint = 8613;
      
      public static const ST_STRENGTHEN_CHENGONG_PUZZLE:uint = 8614;
      
      public static const PT_MONEY_TREE_DATA:uint = 8615;
      
      public static const ST_MONEY_TREE_DATA:uint = 8616;
      
      public static const PT_MONEY_TREE_ROLL:uint = 8617;
      
      public static const ST_MONEY_TREE_ROLL:uint = 8618;
      
      public static const PT_ALPACA_FINAL_REWARD:uint = 8619;
      
      public static const ST_ALPACA_FINAL_REWARD:uint = 8620;
      
      public static const PT_HELLDOOR_DATA:uint = 8621;
      
      public static const ST_HELLDOOR_DATA:uint = 8622;
      
      public static const PT_HELLDOOR_TASK_TAKE:uint = 8623;
      
      public static const ST_HELLDOOR_TASK_TAKE:uint = 8624;
      
      public static const PT_HELLDOOR_TASK_REWARD:uint = 8625;
      
      public static const ST_HELLDOOR_TASK_REWARD:uint = 8626;
      
      public static const PT_HELLDOOR_RESTORE:uint = 8627;
      
      public static const ST_HELLDOOR_RESTORE:uint = 8628;
      
      public static const PT_HELL_MAP_DATA:uint = 8629;
      
      public static const ST_HELL_MAP_DATA:uint = 8630;
      
      public static const PT_HELL_MAP_SUGGEST_CAMP:uint = 8631;
      
      public static const ST_HELL_MAP_SUGGEST_CAMP:uint = 8632;
      
      public static const PT_HELL_MAP_SELECT_CAMP:uint = 8633;
      
      public static const ST_HELL_MAP_SELECT_CAMP:uint = 8634;
      
      public static const PT_HELL_MAP_GET_TASK:uint = 8635;
      
      public static const ST_HELL_MAP_GET_TASK:uint = 8636;
      
      public static const PT_HELL_MAP_REFRESH_TASK:uint = 8637;
      
      public static const ST_HELL_MAP_REFRESH_TASK:uint = 8638;
      
      public static const PT_HELL_MAP_GET_TASK_REWARD:uint = 8639;
      
      public static const ST_HELL_MAP_GET_TASK_REWARD:uint = 8640;
      
      public static const PT_HELL_MAP_EXCHANGE:uint = 8641;
      
      public static const ST_HELL_MAP_EXCHANGE:uint = 8642;
      
      public static const PT_HELL_MAP_REPUTATION_REWARD:uint = 8643;
      
      public static const ST_HELL_MAP_REPUTATION_REWARD:uint = 8644;
      
      public static const PT_COLLECT_DONGZHUO_DATA:uint = 8645;
      
      public static const ST_COLLECT_DONGZHUO_DATA:uint = 8646;
      
      public static const PT_COLLECT_DONGZHUO_EXCHANGE:uint = 8647;
      
      public static const ST_COLLECT_DONGZHUO_EXCHANGE:uint = 8648;
      
      public static const PT_ACTIVITY_UNEQUIP_SPIRIT_DATA:uint = 8649;
      
      public static const ST_ACTIVITY_UNEQUIP_SPIRIT_DATA:uint = 8650;
      
      public static const PT_ACTIVITY_UNEQUIP_SPIRIT_REWARD:uint = 8651;
      
      public static const ST_ACTIVITY_UNEQUIP_SPIRIT_REWARD:uint = 8652;
      
      public static const PT_LOTTERY_DATA:uint = 8653;
      
      public static const ST_LOTTERY_DATA:uint = 8654;
      
      public static const PT_SALE_FASHION_BUY:uint = 8655;
      
      public static const ST_SALE_FASHION_BUY:uint = 8656;
      
      public static const PT_SALE_FASHION_DATA:uint = 8657;
      
      public static const ST_SALE_FASHION_DATA:uint = 8658;
      
      public static const PT_GP_OPEN_DATA:uint = 8659;
      
      public static const ST_GP_OPEN_DATA:uint = 8660;
      
      public static const PT_GP_OPEN_REWARD:uint = 8661;
      
      public static const ST_GP_OPEN_REWARD:uint = 8662;
      
      public static const PT_GP_CLOTH_EXCH_DATA:uint = 8663;
      
      public static const ST_GP_CLOTH_EXCH_DATA:uint = 8664;
      
      public static const PT_GP_CLOTH_EXCH:uint = 8665;
      
      public static const ST_GP_CLOTH_EXCH:uint = 8666;
      
      public static const PT_CATCH_GHOST_BUY_STEP:uint = 8667;
      
      public static const ST_CATCH_GHOST_BUY_STEP:uint = 8668;
      
      public static const PT_FLIP_CARD_DATA:uint = 8669;
      
      public static const ST_FLIP_CARD_DATA:uint = 8670;
      
      public static const PT_FLIP_CARD_START:uint = 8671;
      
      public static const ST_FLIP_CARD_START:uint = 8672;
      
      public static const PT_FLIP_CARD_CHANGE:uint = 8673;
      
      public static const ST_FLIP_CARD_CHANGE:uint = 8674;
      
      public static const PT_FLIP_CARD_REWARD:uint = 8675;
      
      public static const ST_FLIP_CARD_REWARD:uint = 8676;
      
      public static const PT_FLIP_CARD_STAR_BUY:uint = 8677;
      
      public static const ST_FLIP_CARD_STAR_BUY:uint = 8678;
      
      public static const PT_FLIP_CARD_STAR_REWARD:uint = 8679;
      
      public static const ST_FLIP_CARD_STAR_REWARD:uint = 8680;
      
      public static const PT_ZHOUTAI_PKKING_EXCHANGE:uint = 8681;
      
      public static const ST_ZHOUTAI_PKKING_EXCHANGE:uint = 8682;
      
      public static const PT_HALLOWMAS_DATA:uint = 8683;
      
      public static const ST_HALLOWMAS_DATA:uint = 8684;
      
      public static const PT_HALLOWMAS_VOTE:uint = 8685;
      
      public static const ST_HALLOWMAS_VOTE:uint = 8686;
      
      public static const PT_HALLOWMAS_EXCHANGE:uint = 8687;
      
      public static const ST_HALLOWMAS_EXCHANGE:uint = 8688;
      
      public static const PT_HALLOWMAS_GET_REWARD:uint = 8689;
      
      public static const ST_HALLOWMAS_GET_REWARD:uint = 8690;
      
      public static const PT_TRICK_DATA:uint = 8691;
      
      public static const ST_TRICK_DATA:uint = 8692;
      
      public static const PT_TRICK_CHANGE_ADV:uint = 8693;
      
      public static const ST_TRICK_CHANGE_ADV:uint = 8694;
      
      public static const PT_TRICK_SCARE:uint = 8695;
      
      public static const ST_TRICK_SCARE:uint = 8696;
      
      public static const PT_TRICK_PACIFY_HOUSEKEEPER:uint = 8697;
      
      public static const ST_TRICK_PACIFY_HOUSEKEEPER:uint = 8698;
      
      public static const PT_TRICK_GET_REWARD:uint = 8699;
      
      public static const ST_TRICK_GET_REWARD:uint = 8700;
      
      public static const ST_TRICK_RESULT:uint = 8701;
      
      public static const PT_SHOOT_DATA:uint = 8702;
      
      public static const ST_SHOOT_DATA:uint = 8703;
      
      public static const PT_SHOOT_RET:uint = 8704;
      
      public static const ST_SHOOT_RET:uint = 8705;
      
      public static const PT_SHOOT_REWARD_RECORD:uint = 8706;
      
      public static const ST_SHOOT_REWARD_RECORD:uint = 8707;
      
      public static const PT_FOODIE_DATA:uint = 8708;
      
      public static const ST_FOODIE_DATA:uint = 8709;
      
      public static const PT_FOODIE_FISHING:uint = 8710;
      
      public static const ST_FOODIE_FISHING:uint = 8711;
      
      public static const PT_FOODIE_EXCH:uint = 8712;
      
      public static const ST_FOODIE_EXCH:uint = 8713;
      
      public static const PT_FOODIE_STORY_REWARD:uint = 9144;
      
      public static const ST_FOODIE_STORY_REWARD:uint = 9145;
      
      public static const PT_FOODIE_SYNTH:uint = 9146;
      
      public static const ST_FOODIE_SYNTH:uint = 9147;
      
      public static const PT_FOODIE_PROGRESS:uint = 9148;
      
      public static const ST_FOODIE_PROGRESS:uint = 9149;
      
      public static const PT_FOODIE_PROGRESS_REWARD:uint = 9150;
      
      public static const ST_FOODIE_PROGRESS_REWARD:uint = 9151;
      
      public static const PT_FOODIE_PASS_DATA:uint = 9152;
      
      public static const ST_FOODIE_PASS_DATA:uint = 9153;
      
      public static const PT_DREAM_BAG_DATA:uint = 8714;
      
      public static const ST_DREAM_BAG_DATA:uint = 8715;
      
      public static const PT_DREAM_BAG_RECIEVE_GP:uint = 8716;
      
      public static const ST_DREAM_BAG_RECIEVE_GP:uint = 8717;
      
      public static const PT_DREAM_BAG_RECIEVE_BAG:uint = 8718;
      
      public static const ST_DREAM_BAG_RECIEVE_BAG:uint = 8719;
      
      public static const PT_DREAM_BAG_GIVE_BAG:uint = 8720;
      
      public static const ST_DREAM_BAG_GIVE_BAG:uint = 8721;
      
      public static const PT_DREAM_BAG_GET_BAG_REWARD:uint = 8722;
      
      public static const ST_DREAM_BAG_GET_BAG_REWARD:uint = 8723;
      
      public static const PT_NIGHTMARE_REWARD:uint = 8724;
      
      public static const ST_NIGHTMARE_REWARD:uint = 8725;
      
      public static const PT_DREAM_BATTLEFIELD_DATA:uint = 8726;
      
      public static const ST_DREAM_BATTLEFIELD_DATA:uint = 8727;
      
      public static const PT_DREAM_BATTLEFIELD_REWARD:uint = 8728;
      
      public static const ST_DREAM_BATTLEFIELD_REWARD:uint = 8729;
      
      public static const ST_NIGHTMARE_RESULT:uint = 8730;
      
      public static const PT_CLUE_DATA:uint = 8731;
      
      public static const ST_CLUE_DATA:uint = 8732;
      
      public static const PT_CLUE_FIND:uint = 8733;
      
      public static const ST_CLUE_FIND:uint = 8734;
      
      public static const PT_CLUE_REWARD:uint = 8735;
      
      public static const ST_CLUE_REWARD:uint = 8736;
      
      public static const PT_DINOSAUR_DATA:uint = 8737;
      
      public static const ST_DINOSAUR_DATA:uint = 8738;
      
      public static const PT_ADD_DINOSAUR_EGG:uint = 8739;
      
      public static const ST_ADD_DINOSAUR_EGG:uint = 8740;
      
      public static const PT_PICK_DINOSAUR_EGG:uint = 8741;
      
      public static const ST_PICK_DINOSAUR_EGG:uint = 8742;
      
      public static const PT_ENTER_DINOSAUR_COPY:uint = 8743;
      
      public static const ST_ENTER_DINOSAUR_COPY:uint = 8744;
      
      public static const PT_CRACK_DINOSAUR_EGG:uint = 8745;
      
      public static const ST_CRACK_DINOSAUR_EGG:uint = 8746;
      
      public static const PT_TAME_DINOSAUR_SOLDIER:uint = 8747;
      
      public static const ST_TAME_DINOSAUR_SOLDIER:uint = 8748;
      
      public static const PT_DINOSAUR_COPY_OUTPUT:uint = 8749;
      
      public static const ST_DINOSAUR_COPY_OUTPUT:uint = 8750;
      
      public static const ST_CRACK_DINOSAUR_EGG_ERR:uint = 8751;
      
      public static const ST_TAME_DINOSAUR_SOLDIER_ERR:uint = 8752;
      
      public static const PT_DINOSAUR_BUILD_CITY:uint = 8753;
      
      public static const ST_DINOSAUR_BUILD_CITY:uint = 8754;
      
      public static const PT_GET_BUILD_CITY_REWARD:uint = 8755;
      
      public static const ST_GET_BUILD_CITY_REWARD:uint = 8756;
      
      public static const PT_CATCH_DATA:uint = 8757;
      
      public static const ST_CATCH_DATA:uint = 8758;
      
      public static const PT_CATCH_COMMIT:uint = 8759;
      
      public static const ST_CATCH_COMMIT:uint = 8760;
      
      public static const PT_RECURRENCE_DATA:uint = 8761;
      
      public static const ST_RECURRENCE_DATA:uint = 8762;
      
      public static const PT_RECURRENCE_REWARD:uint = 8763;
      
      public static const ST_RECURRENCE_REWARD:uint = 8764;
      
      public static const PT_EGGS_DATA:uint = 8765;
      
      public static const ST_EGGS_DATA:uint = 8766;
      
      public static const PT_EGGS_CRACK:uint = 8767;
      
      public static const ST_EGGS_CRACK:uint = 8768;
      
      public static const PT_EGGS_EXCH:uint = 8769;
      
      public static const ST_EGGS_EXCH:uint = 8770;
      
      public static const PT_CLUE_NEXT_STEP:uint = 8771;
      
      public static const ST_CLUE_NEXT_STEP:uint = 8772;
      
      public static const PT_ORBMENT_BADGE_DATA:uint = 8773;
      
      public static const ST_ORBMENT_BADGE_DATA:uint = 8774;
      
      public static const PT_ORBMENT_BADGE_COND_REWARD:uint = 8775;
      
      public static const ST_ORBMENT_BADGE_COND_REWARD:uint = 8776;
      
      public static const PT_ORBMENT_BADGE_NUM_REWARD:uint = 8777;
      
      public static const ST_ORBMENT_BADGE_NUM_REWARD:uint = 8778;
      
      public static const PT_ORBMENT_BADGE_LOTTERY:uint = 8779;
      
      public static const ST_ORBMENT_BADGE_LOTTERY:uint = 8780;
      
      public static const PT_NATION_COMPENSATE_POP_DATA:uint = 8781;
      
      public static const ST_NATION_COMPENSATE_POP_DATA:uint = 8782;
      
      public static const PT_GET_BARBARIAN_CITY_DATA:uint = 30614;
      
      public static const ST_GET_BARBARIAN_CITY_DATA:uint = 30615;
      
      public static const PT_GET_BARBARIAN_CITY_EXCH:uint = 30616;
      
      public static const ST_GET_BARBARIAN_CITY_EXCH:uint = 30617;
      
      public static const PT_GET_BARBARIAN_CITY_TASK_REWARD:uint = 30618;
      
      public static const ST_GET_BARBARIAN_CITY_TASK_REWARD:uint = 30619;
      
      public static const PT_GET_BARBARIAN_CITY_PROGRESS_REWARD:uint = 30620;
      
      public static const ST_GET_BARBARIAN_CITY_PROGRESS_REWARD:uint = 30621;
      
      public static const PT_BARBARIAN_CITY_LOTTERY:uint = 30622;
      
      public static const ST_BARBARIAN_CITY_LOTTERY:uint = 30623;
      
      public static const PT_NATION_COMPENSATE_POP_GET:uint = 8783;
      
      public static const ST_NATION_COMPENSATE_POP_GET:uint = 8784;
      
      public static const PT_PINK_BAG_DATA:uint = 8785;
      
      public static const ST_PINK_BAG_DATA:uint = 8786;
      
      public static const PT_PINK_BAG_HANG:uint = 8787;
      
      public static const ST_PINK_BAG_HANG:uint = 8788;
      
      public static const PT_PINK_BAG_GET_REWARD:uint = 8789;
      
      public static const ST_PINK_BAG_GET_REWARD:uint = 8790;
      
      public static const PT_PINK_BAG_GET_DAY:uint = 8791;
      
      public static const ST_PINK_BAG_GET_DAY:uint = 8792;
      
      public static const ST_DRAGON_SHIP_DATA:uint = 8793;
      
      public static const PT_LOGIN_DRAGON_DATA:uint = 8800;
      
      public static const ST_LOGIN_61_REWARD:uint = 8801;
      
      public static const PT_LOGIN_61_REWARD:uint = 8802;
      
      public static const PT_MAKE_DUMPLING:uint = 8803;
      
      public static const ST_MAKE_DUMPLING:uint = 8804;
      
      public static const ST_PLAY_DRAGON_SHIP:uint = 8805;
      
      public static const PT_PLAY_DRAGON_SHIP:uint = 8806;
      
      public static const ST__DRAGON_SHIP_RESULT:uint = 8807;
      
      public static const ST_WASTE_FOR_DRAGON_SHIP:uint = 8808;
      
      public static const PT_WASTE_FOR_DRAGON_SHIP:uint = 8809;
      
      public static const PT_DUMPLING_PRODUCT:uint = 8816;
      
      public static const ST_DUMPLING_PRODUCT:uint = 8817;
      
      public static const PT_THROW_DUMPLING:uint = 8818;
      
      public static const ST_THROW_DUMPLING:uint = 8819;
      
      public static const PT_THROW_DUMPLING_REWARD:uint = 8820;
      
      public static const ST_THROW_DUMPLING_REWARD:uint = 8821;
      
      public static const PT_THROW_DUMPLING_INFO:uint = 8822;
      
      public static const ST_THROW_DUMPLING_INFO:uint = 8823;
      
      public static const PT_WEEK_CHARGE_ACTIVITY_STATUS:uint = 8824;
      
      public static const ST_WEEK_CHARGE_ACTIVITY_STATUS:uint = 8825;
      
      public static const PT_WEEK_GET_CHARGE_ACTIVITY_REWARD:uint = 8826;
      
      public static const ST_WEEK_GET_CHARGE_ACTIVITY_REWARD:uint = 8827;
      
      public static const PT_GET_EMOJI_DATA:uint = 8828;
      
      public static const ST_GET_EMOJI_DATA:uint = 8829;
      
      public static const PT_SET_USING_EMOJI:uint = 8830;
      
      public static const ST_SET_USING_EMOJI:uint = 8831;
      
      public static const PT_SOLA_TERM_GIFT_BAG_DATA:uint = 8834;
      
      public static const ST_SOLA_TERM_GIFT_BAG_DATA:uint = 8835;
      
      public static const ST_ITEM_MONITOR_DATA:uint = 8836;
      
      public static const PT_GET_FIX_GUN_DATA:uint = 8837;
      
      public static const ST_GET_FIX_GUN_DATA:uint = 8838;
      
      public static const PT_FIX_GUN_LOTTERY:uint = 8839;
      
      public static const ST_FIX_GUN_LOTTERY:uint = 8840;
      
      public static const PT_FIX_GUN_EXCH:uint = 8841;
      
      public static const ST_FIX_GUN_EXCH:uint = 8842;
      
      public static const PT_FIX_GUN_EXCH_REMAINING_SOUL:uint = 8843;
      
      public static const ST_FIX_GUN_EXCH_REMAINING_SOUL:uint = 8844;
      
      public static const PT_FIX_GUN_BIG_REWARD:uint = 8845;
      
      public static const ST_FIX_GUN_BIG_REWARD:uint = 8846;
      
      public static const PT_GET_VETERAN_RETURN_DATA:uint = 8847;
      
      public static const ST_GET_VETERAN_RETURN_DATA:uint = 8848;
      
      public static const PT_GET_VETERAN_RETURN_REWARD:uint = 8849;
      
      public static const ST_GET_VETERAN_RETURN_REWARD:uint = 8850;
      
      public static const PT_GET_VETERAN_RETURN_LONG_DATA:uint = 9178;
      
      public static const ST_GET_VETERAN_RETURN_LONG_DATA:uint = 9179;
      
      public static const PT_GET_VETERAN_RETURN_LONG_REWARD:uint = 9180;
      
      public static const ST_GET_VETERAN_RETURN_LONG_REWARD:uint = 9181;
      
      public static const PT_GET_VETERAN_RETURN_LONG_SOUL:uint = 9182;
      
      public static const ST_GET_VETERAN_RETURN_LONG_SOUL:uint = 9183;
      
      public static const PT_GET_VETERAN_RETURN_LONG_MISSION_REWARD:uint = 9184;
      
      public static const ST_GET_VETERAN_RETURN_LONG_MISSION_REWARD:uint = 9185;
      
      public static const PT_VETERAN_RETURN_LONG_SIGN:uint = 9410;
      
      public static const ST_VETERAN_RETURN_LONG_SIGN:uint = 9411;
      
      public static const PT_VETERAN_RETURN_LONG_SCORE:uint = 9412;
      
      public static const ST_VETERAN_RETURN_LONG_SCORE:uint = 9413;
      
      public static const PT_VETERAN_RETURN_LONG_FUND:uint = 9414;
      
      public static const ST_VETERAN_RETURN_LONG_FUND:uint = 9415;
      
      public static const PT_GET_DRIVE_YEAR_BEAST_DATA:uint = 8851;
      
      public static const ST_GET_DRIVE_YEAR_BEAST_DATA:uint = 8852;
      
      public static const PT_DRIVE_YEAR_BEAST_TASK_REWARD:uint = 8853;
      
      public static const ST_DRIVE_YEAR_BEAST_TASK_REWARD:uint = 8854;
      
      public static const PT_DRIVE_YEAR_BEAST_TASK_REFRESH:uint = 8855;
      
      public static const ST_DRIVE_YEAR_BEAST_TASK_REFRESH:uint = 8856;
      
      public static const PT_DRIVE_YEAR_BEAST_EXCH:uint = 8857;
      
      public static const ST_DRIVE_YEAR_BEAST_EXCH:uint = 8858;
      
      public static const PT_DRIVE_YEAR_BEAST_BEAST:uint = 8859;
      
      public static const ST_DRIVE_YEAR_BEAST_BEAST:uint = 8860;
      
      public static const PT_DRIVE_YEAR_BEAST_BEAST_REWARD:uint = 8861;
      
      public static const ST_DRIVE_YEAR_BEAST_BEAST_REWARD:uint = 8862;
      
      public static const PT_DRIVE_YEAR_BEAST_BEAST_RESET:uint = 8863;
      
      public static const ST_DRIVE_YEAR_BEAST_BEAST_RESET:uint = 8864;
      
      public static const PT_GET_FURNACE_FIRE:uint = 9186;
      
      public static const ST_GET_FURNACE_FIRE:uint = 9187;
      
      public static const PT_GET_FURNACE_FASTER:uint = 9188;
      
      public static const ST_GET_FURNACE_FASTER:uint = 9189;
      
      public static const PT_DRIVE_YEAR_BEAST_EXPLORE_CANCEL:uint = 9226;
      
      public static const ST_DRIVE_YEAR_BEAST_EXPLORE_CANCEL:uint = 9227;
      
      public static const PT_UPDATE_SOUL_CASTING_BAG:uint = 9228;
      
      public static const ST_UPDATE_SOUL_CASTING_BAG:uint = 9229;
      
      public static const PT_SOUL_CASTING_UP:uint = 9230;
      
      public static const ST_SOUL_CASTING_UP:uint = 9231;
      
      public static const PT_SOUL_CASTING_LOTTERY:uint = 9232;
      
      public static const ST_SOUL_CASTING_LOTTERY:uint = 9233;
      
      public static const PT_SOUL_CASTING_EXCHANGE:uint = 9234;
      
      public static const ST_SOUL_CASTING_EXCHANGE:uint = 9235;
      
      public static const PT_GET_PLAYER_SOUL_CASTING_DATA:uint = 9236;
      
      public static const ST_GET_PLAYER_SOUL_CASTING_DATA:uint = 9237;
      
      public static const PT_TAOYUAN_BENEFIT_GET_DATA:uint = 9288;
      
      public static const ST_TAOYUAN_BENEFIT_GET_DATA:uint = 9289;
      
      public static const PT_TAOYUAN_BENEFIT_ONLINE_REWARD:uint = 9290;
      
      public static const ST_TAOYUAN_BENEFIT_ONLINE_REWARD:uint = 9291;
      
      public static const PT_TAOYUAN_BENEFIT_DAY_REWARD:uint = 9292;
      
      public static const ST_TAOYUAN_BENEFIT_DAY_REWARD:uint = 9293;
      
      public static const PT_TAOYUAN_BENEFIT_UP:uint = 9294;
      
      public static const ST_TAOYUAN_BENEFIT_UP:uint = 9295;
      
      public static const PT_TAOYUAN_BENEFIT_RETRO:uint = 9296;
      
      public static const ST_TAOYUAN_BENEFIT_RETRO:uint = 9297;
      
      public static const PT_GET_CHANGCHENG_DATA:uint = 9308;
      
      public static const ST_GET_CHANGCHENG_DATA:uint = 9309;
      
      public static const PT_CHANGCHENG_ONLINE_REWARD:uint = 9310;
      
      public static const ST_CHANGCHENG_ONLINE_REWARD:uint = 9311;
      
      public static const PT_CHANGCHENG_DODATE:uint = 9312;
      
      public static const ST_CHANGCHENG_DODATE:uint = 9313;
      
      public static const PT_CHANGCHENG_PRO_REWARD:uint = 9314;
      
      public static const ST_CHANGCHENG_PRO_REWARD:uint = 9315;
      
      public static const PT_CHANGCHENG_GEZI:uint = 9316;
      
      public static const ST_CHANGCHENG_GEZI:uint = 9317;
      
      public static const PT_CHANGCHENG_SIGN_REWARD:uint = 9477;
      
      public static const ST_CHANGCHENG_SIGN_REWARD:uint = 9478;
      
      public static const PT_CHANGCHENG_SIGN_RETRO:uint = 9479;
      
      public static const ST_CHANGCHENG_SIGN_RETRO:uint = 9480;
      
      public static const PT_GET_ENHANCE_TREASURE_DATA:uint = 9328;
      
      public static const ST_GET_ENHANCE_TREASURE_DATA:uint = 9329;
      
      public static const PT_GET_ENHANCE_TREASURE_REWARD:uint = 9330;
      
      public static const ST_GET_ENHANCE_TREASURE_REWARD:uint = 9331;
      
      public static const PT_PLATFORM_COMMANDER_DATA:uint = 9446;
      
      public static const ST_PLATFORM_COMMANDER_DATA:uint = 9447;
      
      public static const PT_PLATFORM_COMMANDER_SELECT_BIG:uint = 9448;
      
      public static const ST_PLATFORM_COMMANDER_SELECT_BIG:uint = 9449;
      
      public static const PT_PLATFORM_COMMANDER_LOTTERY:uint = 9450;
      
      public static const ST_PLATFORM_COMMANDER_LOTTERY:uint = 9451;
      
      public static const PT_PLATFORM_COMMANDER_TASK_REWARD:uint = 9452;
      
      public static const ST_PLATFORM_COMMANDER_TASK_REWARD:uint = 9453;
      
      public static const PT_PLATFORM_COMMANDER_B_REWARD:uint = 9454;
      
      public static const ST_PLATFORM_COMMANDER_B_REWARD:uint = 9455;
      
      public static const PT_GET_DOUBLE_PASS_DATA:uint = 9456;
      
      public static const ST_GET_DOUBLE_PASS_DATA:uint = 9457;
      
      public static const PT_DOUBLE_PASS_REWARD:uint = 9458;
      
      public static const ST_DOUBLE_PASS_REWARD:uint = 9459;
      
      public static const PT_GET_VETERAN_RETURN_CHIVALROUS_REWARD:uint = 8865;
      
      public static const ST_GET_VETERAN_RETURN_CHIVALROUS_REWARD:uint = 8866;
      
      public static const PT_LOTTERY_PROGRESS_REWARD:uint = 8867;
      
      public static const ST_LOTTERY_PROGRESS_REWARD:uint = 8868;
      
      public static const PT_GET_OLD_ITEM_EXCHANGE_DATA:uint = 8869;
      
      public static const ST_GET_OLD_ITEM_EXCHANGE_DATA:uint = 8870;
      
      public static const PT_OLD_ITEM_EXCHANGE:uint = 8871;
      
      public static const ST_OLD_ITEM_EXCHANGE:uint = 8872;
      
      public static const PT_GET_BUILD_PLATFORM_DATA:uint = 8873;
      
      public static const ST_GET_BUILD_PLATFORM_DATA:uint = 8874;
      
      public static const PT_BUILD_PLATFORM:uint = 8875;
      
      public static const ST_BUILD_PLATFORM:uint = 8876;
      
      public static const PT_BUILD_PLATFORM_REDUCE_TIME:uint = 8877;
      
      public static const ST_BUILD_PLATFORM_REDUCE_TIME:uint = 8878;
      
      public static const PT_GET_BUILD_PLATFORM_REWARD:uint = 8879;
      
      public static const ST_GET_BUILD_PLATFORM_REWARD:uint = 8880;
      
      public static const PT_BUILD_PLATFORM_EXCH:uint = 8881;
      
      public static const ST_BUILD_PLATFORM_EXCH:uint = 8882;
      
      public static const PT_BUILD_PLATFORM_TOAST:uint = 8883;
      
      public static const ST_BUILD_PLATFORM_TOAST:uint = 8884;
      
      public static const PT_BUILD_PLATFORM_TOAST_REWARD:uint = 8885;
      
      public static const ST_BUILD_PLATFORM_TOAST_REWARD:uint = 8886;
      
      public static const PT_GET_WEEK_CARD_DATA:uint = 8889;
      
      public static const ST_GET_WEEK_CARD_DATA:uint = 8890;
      
      public static const PT_GET_WEEK_CARD_REWARD:uint = 8891;
      
      public static const ST_GET_WEEK_CARD_REWARD:uint = 8892;
      
      public static const PT_WEEK_CARD_RETRO:uint = 8893;
      
      public static const ST_WEEK_CARD_RETRO:uint = 8894;
      
      public static const PT_WEEK_CARD_OPEN:uint = 8895;
      
      public static const ST_WEEK_CARD_OPEN:uint = 8896;
      
      public static const PT_SET_WEEK_CARD_WINDOW_STATE:uint = 9201;
      
      public static const ST_SET_WEEK_CARD_WINDOW_STATE:uint = 9202;
      
      public static const PT_GET_CRYSTAL_CARD_DATA:uint = 9190;
      
      public static const ST_GET_CRYSTAL_CARD_DATA:uint = 9191;
      
      public static const PT_GET_CRYSTAL_CARD_REWARD:uint = 9192;
      
      public static const ST_GET_CRYSTAL_CARD_REWARD:uint = 9193;
      
      public static const PT_CRYSTAL_CARD_RETRO:uint = 9194;
      
      public static const ST_CRYSTAL_CARD_RETRO:uint = 9195;
      
      public static const PT_CRYSTAL_CARD_OPEN:uint = 9196;
      
      public static const ST_CRYSTAL_CARD_OPEN:uint = 9197;
      
      public static const PT_SET_CRYSTAL_WINDOW_STATE:uint = 9198;
      
      public static const PT_GET_CLOUD_CITY_TRIAL_DATA:uint = 8897;
      
      public static const ST_GET_CLOUD_CITY_TRIAL_DATA:uint = 8898;
      
      public static const PT_CLOUD_CITY_TRIAL:uint = 8899;
      
      public static const ST_CLOUD_CITY_TRIAL:uint = 8900;
      
      public static const PT_GET_CLOUD_CITY_TRIAL_REWARD:uint = 8901;
      
      public static const ST_GET_CLOUD_CITY_TRIAL_REWARD:uint = 8902;
      
      public static const PT_GET_CLOUD_CITY_REWARD:uint = 9199;
      
      public static const ST_GET_CLOUD_CITY_REWARD:uint = 9200;
      
      public static const PT_GET_RETURN_INVITES_DATA:uint = 3404;
      
      public static const ST_GET_RETURN_INVITES_DATA:uint = 3405;
      
      public static const PT_GET_RETURN_INVITES_TASK_REWARD:uint = 3406;
      
      public static const ST_GET_RETURN_INVITES_TASK_REWARD:uint = 3407;
      
      public static const PT_GET_RETURN_INVITES_REWARD:uint = 3408;
      
      public static const ST_GET_RETURN_INVITES_REWARD:uint = 3409;
      
      public static const PT_GET_RETURN_INVITES_CANCLE:uint = 3410;
      
      public static const ST_GET_RETURN_INVITES_CANCLE:uint = 3411;
      
      public static const PT_GET_INVITE_CHARGE_REWARD:uint = 3412;
      
      public static const ST_GET_INVITE_CHARGE_REWARD:uint = 3413;
      
      public static const ST_GET_PK_KING_SUSPECT_LIST:uint = 8903;
      
      public static const ST_GET_TOTAOL_MONITOR_DATA:uint = 8904;
      
      public static const ST_GET_ACTIVITY_DATA:uint = 8910;
      
      public static const PT_KONGMING_EXTRA_REWARD:uint = 8911;
      
      public static const ST_KONGMING_EXTRA_REWARD:uint = 8912;
      
      public static const PT_LANGLIANG_STORY_REWARD:uint = 8913;
      
      public static const ST_LANGLIANG_STORY_REWARD:uint = 8914;
      
      public static const PT_SPRING_BONUS_RETRO_FREE:uint = 8915;
      
      public static const ST_SPRING_BONUS_RETRO_FREE:uint = 8916;
      
      public static const ST_DIE_OF_PAST_TIME:uint = 8917;
      
      public static const PT_GET_RED_LINE_DATA:uint = 8918;
      
      public static const ST_GET_RED_LINE_DATA:uint = 8919;
      
      public static const PT_RED_LINE_WEAVE:uint = 8920;
      
      public static const ST_RED_LINE_WEAVE:uint = 8921;
      
      public static const PT_RED_LINE_WEAVE_REWARD:uint = 8922;
      
      public static const ST_RED_LINE_WEAVE_REWARD:uint = 8923;
      
      public static const PT_RED_LINE_LINK:uint = 8924;
      
      public static const ST_RED_LINE_LINK:uint = 8925;
      
      public static const PT_RED_LINE_LINK_REWARD:uint = 8926;
      
      public static const ST_RED_LINE_LINK_REWARD:uint = 8927;
      
      public static const PT_GET_AUTUMN_HARVEST_FRUIT_TASK_DATA:uint = 8933;
      
      public static const ST_GET_AUTUMN_HARVEST_FRUIT_TASK_DATA:uint = 8934;
      
      public static const PT_GET_AUTUMN_HARVEST_FRUIT_TASK_REWARD:uint = 8935;
      
      public static const ST_GET_AUTUMN_HARVEST_FRUIT_TASK_REWARD:uint = 8936;
      
      public static const PT_GET_AUTUMN_HARVEST_FRUIT_EXCH_DATA:uint = 8937;
      
      public static const ST_GET_AUTUMN_HARVEST_FRUIT_EXCH_DATA:uint = 8938;
      
      public static const PT_GET_AUTUMN_HARVEST_FRUIT_EXCH:uint = 8939;
      
      public static const ST_GET_AUTUMN_HARVEST_FRUIT_EXCH:uint = 8940;
      
      public static const PT_SOUL_STAGE_PAY_DATA:uint = 8941;
      
      public static const ST_SOUL_STAGE_PAY_DATA:uint = 8942;
      
      public static const PT_SOUL_STAGE_PAY:uint = 8943;
      
      public static const ST_SOUL_STAGE_PAY:uint = 8944;
      
      public static const PT_SOUL_STAGE_PAY_RENEWAL:uint = 8945;
      
      public static const ST_SOUL_STAGE_PAY_RENEWAL:uint = 8946;
      
      public static const PT_GET_RESCUE_GHOST_DATA:uint = 8947;
      
      public static const ST_GET_RESCUE_GHOST_DATA:uint = 8948;
      
      public static const PT_GET_RESCUE_GHOST_GO:uint = 8949;
      
      public static const ST_GET_RESCUE_GHOST_GO:uint = 8950;
      
      public static const PT_GET_RESCUE_GHOST_RANDOM:uint = 8951;
      
      public static const ST_GET_RESCUE_GHOST_RANDOM:uint = 8952;
      
      public static const PT_GET_RESCUE_GHOST_RANDOM_REWARD:uint = 8953;
      
      public static const ST_GET_RESCUE_GHOST_RANDOM_REWARD:uint = 8954;
      
      public static const PT_SET_NEW_CITY_TYPE:uint = 8955;
      
      public static const PT_GET_BEAST_RANK_LIST:uint = 8956;
      
      public static const ST_GET_BEAST_RANK_LIST:uint = 8957;
      
      public static const PT_GET_BEAST_RANK_DATA:uint = 8958;
      
      public static const ST_GET_BEAST_RANK_DATA:uint = 8959;
      
      public static const PT_BEAST_RANK_TASK_REWARD:uint = 8960;
      
      public static const ST_BEAST_RANK_TASK_REWARD:uint = 8961;
      
      public static const PT_BEAST_RANK_EXCH:uint = 8962;
      
      public static const ST_BEAST_RANK_EXCH:uint = 8963;
      
      public static const PT_GET_DEITY_WEAPON_LOTTERY_DATA:uint = 8964;
      
      public static const ST_GET_DEITY_WEAPON_LOTTERY_DATA:uint = 8965;
      
      public static const PT_DEITY_WEAPON_LOTTERY_SELECT:uint = 8966;
      
      public static const ST_DEITY_WEAPON_LOTTERY_SELECT:uint = 8967;
      
      public static const PT_DEITY_WEAPON_LOTTERY:uint = 8968;
      
      public static const ST_DEITY_WEAPON_LOTTERY:uint = 8969;
      
      public static const PT_GET_RESCUE_GHOST_RESET:uint = 8974;
      
      public static const ST_GET_RESCUE_GHOST_RESET:uint = 8975;
      
      public static const PT_DESTINY_TRIAL_FRIEND_DATA:uint = 8976;
      
      public static const ST_DESTINY_TRIAL_FRIEND_DATA:uint = 8977;
      
      public static const PT_DESTINY_TRIAL_FRIEND_GIVE:uint = 8978;
      
      public static const ST_DESTINY_TRIAL_FRIEND_GIVE:uint = 8979;
      
      public static const PT_DESTINY_TRIAL_FRIEND_EXP:uint = 8980;
      
      public static const ST_DESTINY_TRIAL_FRIEND_EXP:uint = 8981;
      
      public static const PT_DEITY_WEAPON_LOTTERY_EXCH:uint = 8982;
      
      public static const ST_DEITY_WEAPON_LOTTERY_EXCH:uint = 8983;
      
      public static const PT_GHOST_PRACTICE_DATA:uint = 8984;
      
      public static const ST_GHOST_PRACTICE_DATA:uint = 8985;
      
      public static const ST_FIREWORDS_BROCAST:uint = 8992;
      
      public static const PT_NEW_YEAR_GREETING:uint = 8993;
      
      public static const ST_NEW_YEAR_GREETING:uint = 8994;
      
      public static const ST_NEW_YEAR_RED_PACKET_START:uint = 8995;
      
      public static const PT_NEW_YEAR_RED_PACKET_PICK:uint = 8996;
      
      public static const ST_NEW_YEAR_RED_PACKET_PICK:uint = 8997;
      
      public static const PT_AUTUMN_HARVEST_FRUIT_RANDOM:uint = 8998;
      
      public static const ST_AUTUMN_HARVEST_FRUIT_RANDOM:uint = 8999;
      
      public static const PT_AUTUMN_HARVEST_FRUIT_RANDOM_REWARD:uint = 9000;
      
      public static const ST_AUTUMN_HARVEST_FRUIT_RANDOM_REWARD:uint = 9001;
      
      public static const ST_CITY_BONFIRE_WINE_STATUS:uint = 9002;
      
      public static const ST_CITY_BONFIRE_WINE_PROGRESS:uint = 9003;
      
      public static const PT_CITY_BONFIRE_WINE_REWARD:uint = 9004;
      
      public static const ST_CITY_BONFIRE_WINE_REWARD:uint = 9005;
      
      public static const PT_CITY_BONFIRE_ASK_DATA:uint = 9006;
      
      public static const ST_CITY_BONFIRE_ASK_DATA:uint = 9007;
      
      public static const PT_CITY_BONFIRE_ASK_ANSWER:uint = 9008;
      
      public static const ST_CITY_BONFIRE_ASK_ANSWER:uint = 9009;
      
      public static const PT_CITY_BONFIRE_ASK_RANK:uint = 9010;
      
      public static const ST_CITY_BONFIRE_ASK_RANK:uint = 9011;
      
      public static const PT_CITY_BONFIRE_TOAST_DATA:uint = 9012;
      
      public static const ST_CITY_BONFIRE_TOAST_DATA:uint = 9013;
      
      public static const PT_CITY_BONFIRE_TOAST_REWARD:uint = 9014;
      
      public static const ST_CITY_BONFIRE_TOAST_REWARD:uint = 9015;
      
      public static const PT_CITY_BONFIRE_TOAST:uint = 9016;
      
      public static const ST_CITY_BONFIRE_TOAST:uint = 9017;
      
      public static const PT_SOUL_STAGE_PAY_NORMAL_DATA:uint = 9018;
      
      public static const ST_SOUL_STAGE_PAY_NORMAL_DATA:uint = 9019;
      
      public static const PT_SOUL_STAGE_PAY_NORMAL:uint = 9020;
      
      public static const ST_SOUL_STAGE_PAY_NORMAL:uint = 9021;
      
      public static const PT_SOUL_STAGE_BUY_QUALITY:uint = 6671;
      
      public static const ST_SOUL_STAGE_BUY_QUALITY:uint = 6672;
      
      public static const PT_PLAYER_BIND_PHONE:uint = 9022;
      
      public static const PT_PLAYER_BIND_PHONE_REWARD:uint = 9023;
      
      public static const ST_PLAYER_BIND_PHONE_REWARD:uint = 9024;
      
      public static const PT_GET_PASS_MISS_DATA:uint = 9025;
      
      public static const ST_GET_PASS_MISS_DATA:uint = 9026;
      
      public static const PT_PASS_MISS_RETRIEVE:uint = 9027;
      
      public static const ST_PASS_MISS_RETRIEVE:uint = 9028;
      
      public static const ST_MARK_PK_SOUL_INFO:uint = 9029;
      
      public static const PT_GET_MENTAL_METHOD_BAG:uint = 9030;
      
      public static const ST_GET_MENTAL_METHOD_BAG:uint = 9031;
      
      public static const PT_MENTAL_METHOD_LEARN:uint = 9032;
      
      public static const ST_MENTAL_METHOD_LEARN:uint = 9033;
      
      public static const PT_MENTAL_METHOD_CHANGE:uint = 9034;
      
      public static const ST_MENTAL_METHOD_CHANGE:uint = 9035;
      
      public static const PT_MENTAL_METHOD_STRONG:uint = 9036;
      
      public static const ST_MENTAL_METHOD_STRONG:uint = 9037;
      
      public static const PT_MENTAL_METHOD_DECOMPOSE:uint = 9038;
      
      public static const ST_MENTAL_METHOD_DECOMPOSE:uint = 9039;
      
      public static const PT_MENTAL_METHOD_EXPLOIT:uint = 9040;
      
      public static const ST_MENTAL_METHOD_EXPLOIT:uint = 9041;
      
      public static const PT_GET_MENTAL_METHOD_MATERIAL_BAG:uint = 9042;
      
      public static const ST_GET_MENTAL_METHOD_MATERIAL_BAG:uint = 9043;
      
      public static const PT_GET_MENTAL_METHOD_DATA:uint = 9044;
      
      public static const ST_GET_MENTAL_METHOD_DATA:uint = 9045;
      
      public static const PT_MENTAL_METHOD_UNEQUIP:uint = 9203;
      
      public static const ST_MENTAL_METHOD_UNEQUIP:uint = 9204;
      
      public static const PT_COLLECT_DONGZHUO_GET_REWARD:uint = 9046;
      
      public static const ST_COLLECT_DONGZHUO_GET_REWARD:uint = 9047;
      
      public static const PT_GET_ACTIVITY_OPEN_DATA:uint = 9048;
      
      public static const ST_GET_ACTIVITY_OPEN_DATA:uint = 9049;
      
      public static const PT_SET_ACTIVITY_OPEN:uint = 9050;
      
      public static const PT_MENTAL_METHOD_MATERIAL_COMPOSE:uint = 9051;
      
      public static const ST_MENTAL_METHOD_MATERIAL_COMPOSE:uint = 9052;
      
      public static const PT_MENTAL_METHOD_MATERAL_SPLIT:uint = 9224;
      
      public static const ST_MENTAL_METHOD_MATERAL_SPLIT:uint = 9225;
      
      public static const PT_SET_MENTAL_METHOD_AUTO:uint = 9432;
      
      public static const ST_SET_MENTAL_METHOD_AUTO:uint = 9433;
      
      public static const PT_GET_TRAINING_CAMP_DATA:uint = 9053;
      
      public static const ST_GET_TRAINING_CAMP_DATA:uint = 9054;
      
      public static const PT_GET_TRAINING_CAMP_TASK_REWARD:uint = 9055;
      
      public static const ST_GET_TRAINING_CAMP_TASK_REWARD:uint = 9056;
      
      public static const PT_GET_TRAINING_CAMP_SCORE_REWARD:uint = 9057;
      
      public static const ST_GET_TRAINING_CAMP_SCORE_REWARD:uint = 9058;
      
      public static const PT_GET_WOMAN_DAY_DATA:uint = 9219;
      
      public static const ST_GET_WOMAN_DAY_DATA:uint = 9220;
      
      public static const PT_GET_WOMAN_DAY_BUFF:uint = 9221;
      
      public static const ST_GET_WOMAN_DAY_BUFF:uint = 9222;
      
      public static const PT_AUTUMN_HARVEST_FRUIT_SIGN_REWARED:uint = 9247;
      
      public static const ST_AUTUMN_HARVEST_FRUIT_SIGN_REWARED:uint = 9248;
      
      public static const PT_PASS_LINE_NEXT_POINT:uint = 9249;
      
      public static const ST_PASS_LINE_NEXT_POINT:uint = 9250;
      
      public static const PT_PASS_LINE_SET_SOUL:uint = 9251;
      
      public static const ST_PASS_LINE_SET_SOUL:uint = 9252;
      
      public static const PT_PASS_LINE_SELECT_BUFF:uint = 9253;
      
      public static const ST_PASS_LINE_SELECT_BUFF:uint = 9254;
      
      public static const PT_PASS_LINE_RECOVER:uint = 9255;
      
      public static const ST_PASS_LINE_RECOVER:uint = 9256;
      
      public static const PT_PASS_LINE_RESET:uint = 9257;
      
      public static const ST_PASS_LINE_RESET:uint = 9258;
      
      public static const PT_TAOBAO_PLAN_GET_DATA:uint = 9259;
      
      public static const ST_TAOBAO_PLAN_GET_DATA:uint = 9260;
      
      public static const PT_TAOBAO_PLAN_PLANT:uint = 9261;
      
      public static const ST_TAOBAO_PLAN_PLANT:uint = 9262;
      
      public static const PT_TAOBAO_PLAN_PRO_REWARD:uint = 9263;
      
      public static const ST_TAOBAO_PLAN_PRO_REWARD:uint = 9264;
      
      public static const PT_TAOBAO_PLAN_HARVEST:uint = 9265;
      
      public static const ST_TAOBAO_PLAN_HARVEST:uint = 9266;
      
      public static const PT_TAOBAO_PLAN_FEED:uint = 9267;
      
      public static const ST_TAOBAO_PLAN_FEED:uint = 9268;
      
      public static const PT_TAOBAO_PLAN_REFRESH_TASK:uint = 9269;
      
      public static const ST_TAOBAO_PLAN_REFRESH_TASK:uint = 9270;
      
      public static const PT_TAOBAO_PLAN_DISPATCH_SOUL:uint = 9271;
      
      public static const ST_TAOBAO_PLAN_DISPATCH_SOUL:uint = 9272;
      
      public static const PT_TAOBAO_PLAN_TASK_REWARD:uint = 9273;
      
      public static const ST_TAOBAO_PLAN_TASK_REWARD:uint = 9274;
      
      public static const PT_TAOBAO_PLAN_WISH:uint = 9275;
      
      public static const ST_TAOBAO_PLAN_WISH:uint = 9276;
      
      public static const PT_TAOBAO_PLAN_LOTTERY:uint = 9278;
      
      public static const ST_TAOBAO_PLAN_LOTTERY:uint = 9279;
      
      public static const PT_TAOBAO_PLAN_DRAW_EXCH:uint = 9280;
      
      public static const ST_TAOBAO_PLAN_DRAW_EXCH:uint = 9281;
      
      public static const PT_TAOBAO_PLAN_DRAW_REWARD:uint = 9282;
      
      public static const ST_TAOBAO_PLAN_DRAW_REWARD:uint = 9283;
      
      public static const PT_DRIFT_BOTTLE_GET_DATA:uint = 9284;
      
      public static const ST_DRIFT_BOTTLE_GET_DATA:uint = 9285;
      
      public static const PT_DRIFT_BOTTLE_REWARD:uint = 9286;
      
      public static const ST_DRIFT_BOTTLE_REWARD:uint = 9287;
      
      public static const PT_SEVEN_SIGN_GET_DATA:uint = 9298;
      
      public static const ST_SEVEN_SIGN_GET_DATA:uint = 9299;
      
      public static const PT_SEVEN_SIGN_BUY:uint = 9300;
      
      public static const ST_SEVEN_SIGN_BUY:uint = 9301;
      
      public static const PT_SEVEN_SIGN_REWARD:uint = 9302;
      
      public static const ST_SEVEN_SIGN_REWARD:uint = 9303;
      
      public static const PT_GET_MAOXIANQIYUE_DATA:uint = 9304;
      
      public static const ST_GET_MAOXIANQIYUE_DATA:uint = 9305;
      
      public static const PT_MAOXIANQIYUE_REWARD:uint = 9306;
      
      public static const ST_MAOXIANQIYUE_REWARD:uint = 9307;
      
      public static const PT_GET_FIVE_YEAR_FIRE_DATA:uint = 9332;
      
      public static const ST_GET_FIVE_YEAR_FIRE_DATA:uint = 9333;
      
      public static const PT_FIVE_YEAR_FIRE_ONLINE_REWARD:uint = 9334;
      
      public static const ST_FIVE_YEAR_FIRE_ONLINE_REWARD:uint = 9335;
      
      public static const PT_FIVE_YEAR_FIRE_ONLINE_DONATE:uint = 9336;
      
      public static const ST_FIVE_YEAR_FIRE_ONLINE_DONATE:uint = 9337;
      
      public static const PT_FIVE_YEAR_FIRE_PROGRESS_REWARD:uint = 9338;
      
      public static const ST_FIVE_YEAR_FIRE_PROGRESS_REWARD:uint = 9339;
      
      public static const PT_FIVE_YEAR_FIRE_TASK_DISPATCH:uint = 9340;
      
      public static const ST_FIVE_YEAR_FIRE_TASK_DISPATCH:uint = 9341;
      
      public static const PT_FIVE_YEAR_FIRE_TASK_REWARD:uint = 9342;
      
      public static const ST_FIVE_YEAR_FIRE_TASK_REWARD:uint = 9343;
      
      public static const PT_FIVE_YEAR_FIRE_LOTTERY:uint = 9344;
      
      public static const ST_FIVE_YEAR_FIRE_LOTTERY:uint = 9345;
      
      public static const PT_FIVE_YEAR_ADVENTURE_GET_DATA:uint = 9346;
      
      public static const ST_FIVE_YEAR_ADVENTURE_GET_DATA:uint = 9347;
      
      public static const PT_FIVE_YEAR_ADVENTURE_REWARD:uint = 9348;
      
      public static const ST_FIVE_YEAR_ADVENTURE_REWARD:uint = 9349;
      
      public static const PT_PEERLESS_SOUL_AD_DATA:uint = 9356;
      
      public static const ST_PEERLESS_SOUL_AD_DATA:uint = 9357;
      
      public static const PT_PEERLESS_SOUL_AD_CHECK:uint = 9358;
      
      public static const ST_PEERLESS_SOUL_AD_CHECK:uint = 9359;
      
      public static const PT_GET_WILD_HUNTER_DATA:uint = 9360;
      
      public static const ST_GET_WILD_HUNTER_DATA:uint = 9361;
      
      public static const PT_WILD_HUNTER_CALL:uint = 9362;
      
      public static const ST_WILD_HUNTER_CALL:uint = 9363;
      
      public static const PT_WILD_HUNTER_ABANDON:uint = 9364;
      
      public static const ST_WILD_HUNTER_ABANDON:uint = 9365;
      
      public static const PT_WILD_HUNTER_ENTER_PASS:uint = 9366;
      
      public static const ST_WILD_HUNTER_ENTER_PASS:uint = 9367;
      
      public static const PT_WILD_HUNTER_SHARE:uint = 9368;
      
      public static const ST_WILD_HUNTER_SHARE:uint = 9369;
      
      public static const PT_WILD_HUNTER_SHARE_LIST:uint = 9370;
      
      public static const ST_WILD_HUNTER_SHARE_LIST:uint = 9371;
      
      public static const PT_WILD_HUNTER_RANK:uint = 9372;
      
      public static const ST_WILD_HUNTER_RANK:uint = 9373;
      
      public static const PT_WILD_HUNTER_EXCH:uint = 9374;
      
      public static const ST_WILD_HUNTER_EXCH:uint = 9375;
      
      public static const PT_WILD_HUNTER_FRIEND_LIST:uint = 9376;
      
      public static const ST_WILD_HUNTER_FRIEND_LIST:uint = 9377;
      
      public static const PT_GET_SIGN_GIFT_DATA:uint = 9378;
      
      public static const ST_GET_SIGN_GIFT_DATA:uint = 9379;
      
      public static const PT_SIGN_GIFT_REWARD:uint = 9380;
      
      public static const ST_SIGN_GIFT_REWARD:uint = 9381;
      
      public static const PT_SIGN_GIFT_RETRO:uint = 9382;
      
      public static const ST_SIGN_GIFT_RETRO:uint = 9383;
      
      public static const PT_DRAW_LOTS_GET_DATA:uint = 9384;
      
      public static const ST_DRAW_LOTS_GET_DATA:uint = 9385;
      
      public static const PT_DRAW_LOTS_LOTTERY:uint = 9386;
      
      public static const ST_DRAW_LOTS_LOTTERY:uint = 9387;
      
      public static const PT_DRAW_LOTS_TASK_REWARD:uint = 9388;
      
      public static const ST_DRAW_LOTS_TASK_REWARD:uint = 9389;
      
      public static const PT_DRAW_LOTS_AREA_REWARD:uint = 9390;
      
      public static const ST_DRAW_LOTS_AREA_REWARD:uint = 9391;
      
      public static const PT_DRAW_LOTS_PRO_REWARD:uint = 9392;
      
      public static const ST_DRAW_LOTS_PRO_REWARD:uint = 9393;
      
      public static const PT_NEW_YEAR_GET_DATA:uint = 9394;
      
      public static const ST_NEW_YEAR_GET_DATA:uint = 9395;
      
      public static const PT_NEW_YEAR_SIGN_REWARD:uint = 9396;
      
      public static const ST_NEW_YEAR_SIGN_REWARD:uint = 9397;
      
      public static const PT_NEW_YEAR_SIGN_RETRO:uint = 9398;
      
      public static const ST_NEW_YEAR_SIGN_RETRO:uint = 9399;
      
      public static const PT_NEW_YEAR_LOTTERY:uint = 9400;
      
      public static const ST_NEW_YEAR_LOTTERY:uint = 9401;
      
      public static const PT_NEW_YEAR_PRO_REWARD:uint = 9402;
      
      public static const ST_NEW_YEAR_PRO_REWARD:uint = 9403;
      
      public static const PT_NEW_YEAR_FRIEND_LIST:uint = 9404;
      
      public static const ST_NEW_YEAR_FRIEND_LIST:uint = 9405;
      
      public static const PT_NEW_YEAR_FRIEND_SEND:uint = 9406;
      
      public static const ST_NEW_YEAR_FRIEND_SEND:uint = 9407;
      
      public static const PT_NEW_YEAR_FRIEND_SHARED_LIST:uint = 9408;
      
      public static const ST_NEW_YEAR_FRIEND_SHARED_LIST:uint = 9409;
      
      public static const PT_GET_LANTERN_FESTIVAL_DATA:uint = 9416;
      
      public static const ST_GET_LANTERN_FESTIVAL_DATA:uint = 9417;
      
      public static const PT_GET_LANTERN_FESTIVAL_SIGN_REWARD:uint = 9418;
      
      public static const ST_GET_LANTERN_FESTIVAL_SIGN_REWARD:uint = 9419;
      
      public static const PT_GET_LANTERN_FESTIVAL_SIGN_RETRO:uint = 9420;
      
      public static const ST_GET_LANTERN_FESTIVAL_SIGN_RETRO:uint = 9421;
      
      public static const PT_GET_LANTERN_FESTIVAL_TASK_REWARD:uint = 9422;
      
      public static const ST_GET_LANTERN_FESTIVAL_TASK_REWARD:uint = 9423;
      
      public static const PT_GET_LANTERN_FESTIVAL_SYNTH:uint = 9424;
      
      public static const ST_GET_LANTERN_FESTIVAL_SYNTH:uint = 9425;
      
      public static const PT_GET_LANTERN_FESTIVAL_LOTTERY:uint = 9426;
      
      public static const ST_GET_LANTERN_FESTIVAL_LOTTERY:uint = 9427;
      
      public static const PT_GET_FULI_CENTER_DATA:uint = 9434;
      
      public static const ST_GET_FULI_CENTER_DATA:uint = 9435;
      
      public static const PT_FULI_CENTER_SIGN_REWARD:uint = 9436;
      
      public static const ST_FULI_CENTER_SIGN_REWARD:uint = 9437;
      
      public static const PT_FULI_CENTER_SIGN_RETRO:uint = 9438;
      
      public static const ST_FULI_CENTER_SIGN_RETRO:uint = 9439;
      
      public static const PT_FULI_CENTER_ONLINE_REWARD:uint = 9440;
      
      public static const ST_FULI_CENTER_ONLINE_REWARD:uint = 9441;
      
      public static const PT_FULI_CENTER_LOTTERY:uint = 9442;
      
      public static const ST_FULI_CENTER_LOTTERY:uint = 9443;
      
      public static const PT_FULI_CENTER_LOTTERY_REWARD:uint = 9444;
      
      public static const ST_FULI_CENTER_LOTTERY_REWARD:uint = 9445;
      
      public static const PT_WEEK_CARD_HALL_DATA:uint = 9460;
      
      public static const ST_WEEK_CARD_HALL_DATA:uint = 9461;
      
      public static const PT_WEEK_CARD_HALL_REWARD:uint = 9462;
      
      public static const ST_WEEK_CARD_HALL_REWARD:uint = 9463;
      
      public static const PT_GIFT_SHOP_BUY:uint = 9470;
      
      public static const ST_GIFT_SHOP_BUY:uint = 9471;
      
      public static const PT_GET_AUCTION_STATUS:uint = 9059;
      
      public static const ST_GET_AUCTION_STATUS:uint = 9060;
      
      public static const PT_GET_AUCTION_GOODS_LIST:uint = 9061;
      
      public static const ST_GET_AUCTION_GOODS_LIST:uint = 9062;
      
      public static const PT_ADD_AUCTION_GOODS_PRICE:uint = 9063;
      
      public static const ST_ADD_AUCTION_GOODS_PRICE:uint = 9064;
      
      public static const PT_GET_AUCTION_MY_LIST:uint = 9065;
      
      public static const ST_GET_AUCTION_MY_LIST:uint = 9066;
      
      public static const PT_GET_AUCTION_BONUS_DATA:uint = 9067;
      
      public static const ST_GET_AUCTION_BONUS_DATA:uint = 9068;
      
      public static const PT_GET_AUCTION_BONUS:uint = 9069;
      
      public static const ST_GET_AUCTION_BONUS:uint = 9070;
      
      public static const PT_GET_AUCTION_LIST:uint = 9071;
      
      public static const ST_GET_AUCTION_LIST:uint = 9072;
      
      public static const ST_UPDATE_AUCTION_GOODS:uint = 9073;
      
      public static const PT_AUCTION_PASS_DATA:uint = 9074;
      
      public static const ST_AUCTION_PASS_DATA:uint = 9075;
      
      public static const PT_AUCTION_PASS_RANK:uint = 9076;
      
      public static const ST_AUCTION_PASS_RANK:uint = 9077;
      
      public static const PT_AUCTION_PASS_STAR:uint = 9078;
      
      public static const ST_AUCTION_PASS_STAR:uint = 9079;
      
      public static const PT_AUCTION_PASS_SCORE:uint = 9080;
      
      public static const ST_AUCTION_PASS_SCORE:uint = 9081;
      
      public static const ST_AUCTION_SUCCESS_DATA:uint = 9082;
      
      public static const ST_AUCTION_PASS_ADD_SCORE:uint = 9083;
      
      public static const PT_TEACHER_STUDENT_DATA:uint = 9084;
      
      public static const ST_TEACHER_STUDENT_DATA:uint = 9085;
      
      public static const PT_GET_DECLARATION_DATA:uint = 9086;
      
      public static const ST_GET_DECLARATION_DATA:uint = 9087;
      
      public static const PT_CHANGE_DECLARATION:uint = 9088;
      
      public static const ST_CHANGE_DECLARATION:uint = 9089;
      
      public static const PT_DECLARATION_PUBLISH:uint = 9090;
      
      public static const ST_DECLARATION_PUBLISH:uint = 9091;
      
      public static const PT_GET_TEACHER_STUDENT_TASK_DATA:uint = 9092;
      
      public static const ST_GET_TEACHER_STUDENT_TASK_DATA:uint = 9093;
      
      public static const PT_GET_TEACHER_STUDENT_STATE:uint = 9094;
      
      public static const ST_GET_TEACHER_STUDENT_STATE:uint = 9095;
      
      public static const PT_GET_TEACHER_STUDENT_REWARD:uint = 9096;
      
      public static const ST_GET_TEACHER_STUDENT_REWARD:uint = 9097;
      
      public static const PT_GET_TEACHER_LIST:uint = 9098;
      
      public static const ST_GET_TEACHER_LIST:uint = 9099;
      
      public static const PT_TEACHER_STUDENT_APPLY:uint = 9100;
      
      public static const ST_TEACHER_STUDENT_APPLY:uint = 9101;
      
      public static const PT_GET_STUDENT_LIST:uint = 9102;
      
      public static const ST_GET_STUDENT_LIST:uint = 9103;
      
      public static const PT_TEACHER_STUDENT_APPLY_LSIT:uint = 9104;
      
      public static const ST_TEACHER_STUDENT_APPLY_LIST:uint = 9105;
      
      public static const PT_TEACHER_STUDENT_APPLY_OP:uint = 9106;
      
      public static const ST_TEACHER_STUDENT_APPLY_OP:uint = 9107;
      
      public static const PT_GET_PRESTIGE_EXCH:uint = 9108;
      
      public static const ST_GET_PRESTIGE_EXCH:uint = 9109;
      
      public static const PT_TEACHER_STUDENT_DISSOLVE:uint = 9110;
      
      public static const ST_TEACHER_STUDENT_DISSOLVE:uint = 9111;
      
      public static const PT_GET_PRESTIGE_EXCH_DATA:uint = 9112;
      
      public static const ST_GET_PRESTIGE_EXCH_DATA:uint = 9113;
      
      public static const PT_STUDENT_GRADUATION:uint = 9114;
      
      public static const ST_STUDENT_GRADUATION:uint = 9115;
      
      public static const ST_CHANGE_INTIMACY:uint = 9116;
      
      public static const PT_GET_RELATIONSHIP_DATA:uint = 9117;
      
      public static const ST_GET_RELATIONSHIP_DATA:uint = 9118;
      
      public static const PT_CHANGE_RELATIONSHIP_SHOW:uint = 9119;
      
      public static const ST_CHANGE_RELATIONSHIP_SHOW:uint = 9120;
      
      public static const PT_GET_RELATIONSHIP_MY_APPLY:uint = 9121;
      
      public static const ST_GET_RELATIONSHIP_MY_APPLY:uint = 9122;
      
      public static const PT_RELATIONSHIP_APPLY:uint = 9123;
      
      public static const ST_RELATIONSHIP_APPLY:uint = 9124;
      
      public static const PT_RELATIONSHIP_APPLY_OP:uint = 9125;
      
      public static const ST_RELATIONSHIP_APPLY_OP:uint = 9126;
      
      public static const PT_RELATIONSHIP_SEND_ITEM:uint = 9127;
      
      public static const ST_RELATIONSHIP_SEND_ITEM:uint = 9128;
      
      public static const ST_RELATIONSHIP_LEVEL_CHANGE:uint = 9129;
      
      public static const PT_RELATIONSHIP_APPLY_LIST:uint = 9130;
      
      public static const ST_RELATIONSHIP_APPLY_LIST:uint = 9131;
      
      public static const ST_RELATIONSHIP_SEND_ITEM_BROCAST:uint = 9132;
      
      public static const ST_RELATIONSHIP_ROOM_INFO:uint = 9133;
      
      public static const ST_CHANGE_PLAYER_SEX_RES:uint = 9134;
      
      public static const PT_SET_RELATIONSHIP_ROOM_INFO:uint = 9135;
      
      public static const ST_SET_RELATIONSHIP_ROOM_INFO:uint = 9136;
      
      public static const PT_GET_NATION_TODAY_DATA:uint = 9137;
      
      public static const ST_GET_NATION_TODAY_DATA:uint = 9138;
      
      public static const PT_SET_RELATIONSHIP_REWARD_DATA:uint = 9139;
      
      public static const ST_SET_RELATIONSHIP_REWARD_DATA:uint = 9140;
      
      public static const PT_SET_RELATIONSHIP_REWARD:uint = 9141;
      
      public static const ST_SET_RELATIONSHIP_REWARD:uint = 9142;
      
      public static const PT_GHOST_PRACTICE:uint = 8986;
      
      public static const ST_GHOST_PRACTICE:uint = 8987;
      
      public static const PT_GHOST_PRACTICE_TRANSFORM:uint = 8988;
      
      public static const ST_GHOST_PRACTICE_TRANSFORM:uint = 8989;
      
      public static const PT_GHOST_PRACTICE_SELECT:uint = 8990;
      
      public static const ST_GHOST_PRACTICE_SELECT:uint = 8991;
      
      public static const PT_MARK_FRIEND_NOTES:uint = 9164;
      
      public static const ST_MARK_FRIEND_NOTES:uint = 9165;
      
      public static const PT_GP_FASHION_NEXT_PAGE:uint = 9166;
      
      public static const ST_GP_FASHION_NEXT_PAGE:uint = 9167;
      
      public static const PT_SHOOT_EXCH:uint = 9238;
      
      public static const ST_SHOOT_EXCH:uint = 9239;
      
      public static const ST_CHARGE_LOG_DATE:uint = 9240;
      
      public static const PT_GET_MOON_REUNION_DATA:uint = 9318;
      
      public static const ST_GET_MOON_REUNION_DATA:uint = 9319;
      
      public static const PT_MOON_REUNION_SIGN_REWARD:uint = 9320;
      
      public static const ST_MOON_REUNION_SIGN_REWARD:uint = 9321;
      
      public static const PT_MOON_REUNION_DENGLONG:uint = 9322;
      
      public static const ST_MOON_REUNION_DENGLONG:uint = 9323;
      
      public static const PT_MOON_REUNION_ANSWER:uint = 9324;
      
      public static const ST_MOON_REUNION_ANSWER:uint = 9325;
      
      public static const PT_MOON_REUNION_EXCH:uint = 9326;
      
      public static const ST_MOON_REUNION_EXCH:uint = 9327;
      
      public static const PT_MOON_REUNION_FLIP:uint = 9474;
      
      public static const ST_MOON_REUNION_FLIP:uint = 9475;
      
      public static const PT_GET_RECOMMEND_SKILL:uint = 9481;
      
      public static const ST_GET_RECOMMEND_SKILL:uint = 9482;
      
      public static const PT_FIVE_YEAR_ACTUAL_ITEM_DATA:uint = 9350;
      
      public static const ST_FIVE_YEAR_ACTUAL_ITEM_DATA:uint = 9351;
      
      public static const PT_FIVE_YEAR_ACTUAL_ITEM:uint = 9352;
      
      public static const ST_FIVE_YEAR_ACTUAL_ITEM:uint = 9353;
      
      public static const PT_FIVE_YEAR_ACTUAL_ITEM_REWARD:uint = 9354;
      
      public static const ST_FIVE_YEAR_ACTUAL_ITEM_REWARD:uint = 9355;
      
      public static const PT_GET_CHARGE_GIFT_DATA:uint = 9428;
      
      public static const ST_GET_CHARGE_GIFT_DATA:uint = 9429;
      
      public static const PT_GET_CHARGE_GIFT_REWARD:uint = 9430;
      
      public static const ST_GET_CHARGE_GIFT_REWARD:uint = 9431;
      
      public static const PT_DOUBLE_PASS_SET:uint = 9472;
      
      public static const ST_DOUBLE_PASS_SET:uint = 9473;
      
      public static const PT_PLAYER_ATTACK:uint = 36864;
      
      public static const ST_PLAYER_ATTACK_MONSTER:uint = 36865;
      
      public static const ST_MONSTER_ATTACK_PLAYER:uint = 36866;
      
      public static const ST_PLAYER_ATTACK_PLAYER:uint = 36867;
      
      public static const PT_PLAYER_ATTACK_PREPARE:uint = 36868;
      
      public static const ST_PLAYER_ATTACK_PREPARE:uint = 36869;
      
      public static const ST_MONSTER_ATTACK_PREPARE:uint = 36870;
      
      public static const ST_SCENEITEM_ATTACK_PLAYER:uint = 36871;
      
      public static const ST_BULLET_ATTACK_DAMAGE:uint = 36872;
      
      public static const SPT_PING:uint = 36873;
      
      public static const PT_PING:uint = 36874;
      
      public static const ST_MONSTER_ATTACK_MONSTER:uint = 36875;
      
      public static const SPT_PKPING:uint = 36876;
      
      public static const PT_PKPING:uint = 36877;
      
      public static const PT_SVR_TIME:uint = 36878;
      
      public static const ST_SVR_TIME:uint = 36879;
      
      public static const ST_VIP_INFO:uint = 6912;
      
      public static const PT_VIP_BUY:uint = 6913;
      
      public static const ST_VIP_BUY:uint = 6914;
      
      public static const ST_VIP_LV_UP:uint = 6915;
      
      public static const ST_VIP_ABOUT_STOP:uint = 6916;
      
      public static const ST_VIP_STOP:uint = 6917;
      
      public static const ST_VIP_RESET:uint = 6918;
      
      public static const ST_VIP_POWER_OVER:uint = 6919;
      
      public static const PT_VIP_BROODING:uint = 6920;
      
      public static const ST_VIP_BROODING:uint = 6921;
      
      public static const PT_VIP_DAYS:uint = 6922;
      
      public static const ST_VIP_DAYS:uint = 6923;
      
      public static const PT_VIP_WEEK_REWARD:uint = 6924;
      
      public static const ST_VIP_WEEK_REWARD:uint = 6925;
      
      public static const PT_VIP_DAY_REWARD:uint = 6926;
      
      public static const ST_VIP_DAY_REWARD:uint = 6927;
      
      public static const PT_VIP_OPEN_DATA:uint = 6928;
      
      public static const ST_VIP_OPEN_DATA:uint = 6929;
      
      public static const PT_VIP_OPEN_REWARD:uint = 6930;
      
      public static const ST_VIP_OPEN_REWARD:uint = 6931;
      
      public static const PT_CREATE_ROOM:uint = 28672;
      
      public static const ST_CREATE_ROOM:uint = 28673;
      
      public static const PT_ROOM_LIST:uint = 28674;
      
      public static const ST_ROOM_LIST:uint = 28675;
      
      public static const PT_ENTER_ROOM:uint = 28676;
      
      public static const ST_ENTER_ROOM:uint = 28677;
      
      public static const ST_ENTER_ROOM_FAIL:uint = 28678;
      
      public static const ST_ENTER_ROOM_SUCCESS:uint = 28679;
      
      public static const PT_READY_STATE:uint = 28680;
      
      public static const ST_READY_STATE:uint = 28681;
      
      public static const PT_ROOM_START:uint = 28682;
      
      public static const ST_ROOM_START:uint = 28683;
      
      public static const PT_EXIT_ROOM:uint = 28684;
      
      public static const ST_EXIT_ROOM_RESULT:uint = 28685;
      
      public static const ST_EXIT_ROOM:uint = 28686;
      
      public static const PT_KICK_PLAYER_ROOM:uint = 28687;
      
      public static const ST_KICK_PLAYER_ROOM:uint = 28688;
      
      public static const PT_CONVERT_ROOM_HEAD:uint = 28689;
      
      public static const ST_CONVERT_ROOM_HEAD:uint = 28690;
      
      public static const PT_CONVERT_SITE:uint = 28691;
      
      public static const ST_CONVERT_SITE_RET:uint = 28692;
      
      public static const ST_CONVERT_SITE:uint = 28693;
      
      public static const PT_CHANGE_SITE:uint = 28694;
      
      public static const ST_CHANGE_SITE:uint = 28695;
      
      public static const PT_START_1V1:uint = 28696;
      
      public static const ST_WAIT_1V1:uint = 28697;
      
      public static const ST_START_1V1:uint = 28698;
      
      public static const PT_ENTERFS_1V1:uint = 28699;
      
      public static const ST_ENTERFS_1V1:uint = 28700;
      
      public static const ST_FS_1V1_START:uint = 28701;
      
      public static const PT_CANCEL_START1V1:uint = 28702;
      
      public static const ST_CANCEL_START1V1:uint = 28703;
      
      public static const PT_COMPETE_RES_OK:uint = 28704;
      
      public static const ST_COMPETE_RES_OK:uint = 28705;
      
      public static const ST_COMPETE_1V1_PREPARE:uint = 28706;
      
      public static const ST_COMPETE_1V1_START:uint = 28707;
      
      public static const ST_COMPETE_1V1_RESULT:uint = 28708;
      
      public static const ST_COMPETE_1V1_EXCEPTION:uint = 28709;
      
      public static const ST_COMPETE_1V1_OTHER_OFFLINE:uint = 28710;
      
      public static const PT_COMPETE_1V1_EXIT:uint = 28711;
      
      public static const ST_START_1v1_REWARD:uint = 28712;
      
      public static const PT_GET_1V1_REWARD:uint = 28713;
      
      public static const ST_GET_1V1_REWARD_FAIL:uint = 28714;
      
      public static const ST_PLAYER_1V1_REWARD:uint = 28715;
      
      public static const ST_1V1_BACK:uint = 28716;
      
      public static const PT_REENTER_1V1:uint = 28717;
      
      public static const ST_REENTER_1V1:uint = 28718;
      
      public static const ST_REENTER_FINISH:uint = 28719;
      
      public static const PT_START_ADVENTURE:uint = 28720;
      
      public static const ST_START_ADVENTURE:uint = 28721;
      
      public static const ST_PK_EVALUATE:uint = 28722;
      
      public static const ST_PK_LOADRES_FAIL:uint = 28723;
      
      public static const ST_ADVENTURE_NEXT_EXIT:uint = 28724;
      
      public static const PT_BUY_ADVENTURE_STUFF:uint = 28725;
      
      public static const ST_BUY_ADVENTURE_STUFF:uint = 28726;
      
      public static const ST_MATCH_CROSS_PK:uint = 28727;
      
      public static const PT_LOGIN_PK:uint = 28728;
      
      public static const ST_LOGIN_PK:uint = 28729;
      
      public static const ST_ON_OTHER_LOGIN_PK:uint = 28730;
      
      public static const ST_NTF_BACK_TO_GS:uint = 28731;
      
      public static const PT_BACK_TO_GS:uint = 28732;
      
      public static const ST_BACK_TO_GS:uint = 28733;
      
      public static const PT_IS_PK_OPEN:uint = 28734;
      
      public static const ST_IS_PK_OPEN:uint = 28735;
      
      public static const PT_DUEL_STATE:uint = 28736;
      
      public static const ST_DUEL_STATE:uint = 28737;
      
      public static const PT_EXCHANGE_STATE:uint = 28738;
      
      public static const ST_EXCHANGE_STATE:uint = 28739;
      
      public static const PT_EXCHANGE_PK_SCORE:uint = 28740;
      
      public static const ST_EXCHANGE_PK_SCORE:uint = 28741;
      
      public static const PT_START_SPEED_COMPETE:uint = 28742;
      
      public static const ST_START_SPEED_COMPETE:uint = 28743;
      
      public static const PT_SPEED_COMPETE_INFO:uint = 28744;
      
      public static const ST_SPEED_COMPETE_INFO:uint = 28745;
      
      public static const PT_SPEED_COMPETE_LIST:uint = 28746;
      
      public static const ST_SPEED_COMPETE_LIST:uint = 28747;
      
      public static const PT_SPEED_COMPETE_REWARD:uint = 28748;
      
      public static const ST_SPEED_COMPETE_REWARD:uint = 28749;
      
      public static const PT_SPEED_COMPETE_FINISH_COUNT:uint = 28750;
      
      public static const ST_SPEED_COMPETE_FINISH_COUNT:uint = 28751;
      
      public static const PT_ADVENTURE_ROOM_STATE:uint = 28752;
      
      public static const ST_ADVENTURE_ROOM_STATE:uint = 28753;
      
      public static const PT_PK_START_ACK:uint = 28754;
      
      public static const PT_SWITCH_ROOM:uint = 28755;
      
      public static const ST_SWITCH_ROOM:uint = 28756;
      
      public static const PT_RANK_BOARD_LIST:uint = 28757;
      
      public static const ST_RANK_BOARD_LIST:uint = 28758;
      
      public static const PT_HISTORY_RANK_LIST:uint = 28759;
      
      public static const ST_HISTORY_RANK_LIST:uint = 28760;
      
      public static const PT_RANK_BOARD_REWARD:uint = 28761;
      
      public static const ST_RANK_BOARD_REWARD:uint = 28762;
      
      public static const PT_RANK_BOARD_INFO:uint = 28763;
      
      public static const ST_RANK_BOARD_INFO:uint = 28764;
      
      public static const ST_COMPETE_1V1_SUCCESS_CNT:uint = 28765;
      
      public static const PT_GET_WHEEL_SPORT_HISTORY_TOTAL_LIST:uint = 28835;
      
      public static const ST_GET_WHEEL_SPORT_HISTORY_TOTAL_LIST:uint = 28836;
      
      public static const PT_GET_WHEEL_SPORT_HISTORY_LIST:uint = 28833;
      
      public static const ST_GET_WHEEL_SPORT_HISTORY_LIST:uint = 28834;
      
      public static const PT_EXCHANGE:uint = 28928;
      
      public static const ST_EXCHANGE:uint = 28929;
      
      public static const PT_EXCHANGE_4399:uint = 28930;
      
      public static const ST_EXCHANGE_4399:uint = 28931;
      
      public static const PT_SUGGEST_TO_GM:uint = 29184;
      
      public static const ST_SUGGEST_TO_GM:uint = 29185;
      
      public static const GW_SUGGEST_TO_GM:uint = 29186;
      
      public static const BW_SUGGEST_TO_GM:uint = 29187;
      
      public static const PT_GM_REPLY_MARK:uint = 29188;
      
      public static const PT_AIEDITOR_DUMP_AI_LIST:uint = 29189;
      
      public static const ST_MONSTER_AI_LIST:uint = 29190;
      
      public static const PT_AIEDITOR_UPDATE_AI_LIST:uint = 29191;
      
      public static const PT_AIEDITOR_SPAWN_MONSTER:uint = 29192;
      
      public static const ST_AIEDITOR_ERR_MSG:uint = 29193;
      
      public static const PT_CFG_CHECK:uint = 29696;
      
      public static const ST_CFG_CHECK:uint = 29697;
      
      public static const PT_SPORTS_ATTEND_DATA:uint = 30208;
      
      public static const PT_SPORTS_ATTEND_REWARD:uint = 30209;
      
      public static const PT_SPORTS_WARM_UP_DATA:uint = 30210;
      
      public static const PT_SPORTS_WARM_UP_REWARD:uint = 30211;
      
      public static const PT_SPORTS_TORCH_DATA:uint = 30212;
      
      public static const PT_SPORTS_TORCH_REWARD:uint = 30213;
      
      public static const PT_SPORTS_STARTING_TORCH:uint = 30214;
      
      public static const PT_SPORTS_COMPETITION_SCORE:uint = 30215;
      
      public static const PT_SPORTS_NATION_SCORE:uint = 30216;
      
      public static const PT_SPORTS_RANK:uint = 30217;
      
      public static const PT_SPORTS_RANK_TOTAL:uint = 30218;
      
      public static const PT_SPORTS_GROUP_GLOBAL_DATA:uint = 30219;
      
      public static const PT_SPORTS_GROUP_DATA:uint = 30220;
      
      public static const PT_SPORTS_ADVEN_GROUP_REWARD:uint = 30221;
      
      public static const ST_SPORTS_ATTEND_REWARD:uint = 30222;
      
      public static const ST_SPORTS_WARM_UP_REWARD:uint = 30223;
      
      public static const ST_SPORTS_TORCH_REWARD:uint = 30224;
      
      public static const ST_SPORTS_STARTING_TORCH:uint = 30225;
      
      public static const ST_SPORTS_ATTEND_DATA:uint = 30226;
      
      public static const ST_SPORTS_WARM_UP_DATA:uint = 30227;
      
      public static const ST_SPORTS_TORCH_DATA:uint = 30228;
      
      public static const ST_SPORTS_NOTIFY_GOT_TORCH:uint = 30229;
      
      public static const ST_SPORTS_NOTIFY_PASS_TORCH:uint = 30230;
      
      public static const ST_SPORTS_COMPETITION_DATA:uint = 30231;
      
      public static const ST_SPORTS_ADVEN_GROUP_GLOBAL_DATA:uint = 30232;
      
      public static const ST_SPORTS_ADVEN_GROUP_DATA:uint = 30233;
      
      public static const ST_SPORTS_RANK:uint = 30234;
      
      public static const ST_SPORTS_RANK_TOTAL:uint = 30235;
      
      public static const PT_SPORTS_TORCH_GLOBAL_DATA:uint = 30236;
      
      public static const ST_SPORTS_TORCH_GLOBAL_DATA:uint = 30237;
      
      public static const ST_SPORTS_NATION_SCORE:uint = 30238;
      
      public static const PT_SPORTS_RANK_CLOTH:uint = 30239;
      
      public static const ST_SPORTS_RANK_CLOTH:uint = 30240;
      
      public static const PT_SPORTS_RANK_TOTAL_CLOTH:uint = 30241;
      
      public static const ST_SPORTS_RANK_TOTAL_CLOTH:uint = 30242;
      
      public static const ST_SPORTS_ADVEN_GROUP_REWARD:uint = 30243;
      
      public static const PT_SPORTS_INFO_VIEW:uint = 30244;
      
      public static const ST_SPORTS_INFO_VIEW:uint = 30245;
      
      public static const ST_SPORTS_SCORE_CHANGE:uint = 30246;
      
      public static const PT_SPORTS_REWARD_DATA:uint = 30247;
      
      public static const ST_SPORTS_REWARD_DATA:uint = 30248;
      
      public static const PT_SPORTS_SCORE_REWARD:uint = 30249;
      
      public static const ST_SPORTS_SCORE_REWARD:uint = 30250;
      
      public static const PT_SPORTS_NATION_REWARD:uint = 30251;
      
      public static const ST_SPORTS_NATION_REWARD:uint = 30252;
      
      public static const PT_SPORTS_SCORE_BASE:uint = 30253;
      
      public static const ST_SPORTS_SCORE_BASE:uint = 30254;
      
      public static const PT_TAMBOUR_GLOBAL_DATA:uint = 30255;
      
      public static const ST_TAMBOUR_GLOBAL_DATA:uint = 30256;
      
      public static const PT_SPORTS_BASE_INFO:uint = 30274;
      
      public static const ST_SPORTS_BASE_INFO:uint = 30275;
      
      public static const PT_RANK_ACTIVITY_LIST:uint = 30276;
      
      public static const ST_RANK_ACTIVITY_LIST:uint = 30277;
      
      public static const PT_TAMBOUR_DATA:uint = 30257;
      
      public static const ST_TAMBOUR_DATA:uint = 30258;
      
      public static const PT_TAMBOUR_COMMIT:uint = 30259;
      
      public static const ST_TAMBOUR_COMMIT:uint = 30260;
      
      public static const PT_TAMBOUR_REWARD:uint = 30261;
      
      public static const ST_TAMBOUR_REWARD:uint = 30262;
      
      public static const PT_GET_SPORTS_COIN:uint = 30263;
      
      public static const ST_GET_SPORTS_COIN:uint = 30264;
      
      public static const ST_GET_SPORTS_SCORE:uint = 30265;
      
      public static const PT_SPORTS_SOUL_STAR_DATA:uint = 30266;
      
      public static const ST_SPORTS_SOUL_STAR_DATA:uint = 30267;
      
      public static const PT_SPORTS_SOUL_STAR_VOTE:uint = 30268;
      
      public static const ST_SPORTS_SOUL_STAR_VOTE:uint = 30269;
      
      public static const PT_GLOBAL_NATION_TITLE_DATA:uint = 30270;
      
      public static const ST_GLOBAL_NATION_TITLE_DATA:uint = 30271;
      
      public static const PT_GLOBAL_SPORTS_TITLE_DATA:uint = 30272;
      
      public static const ST_GLOBAL_SPORTS_TITLE_DATA:uint = 30273;
      
      public static const PT_ORDER_DISCOUNT_DATA:uint = 30286;
      
      public static const ST_ORDER_DISCOUNT_DATA:uint = 30287;
      
      public static const PT_ORDER_DISCOUNT_BOOK:uint = 30288;
      
      public static const ST_ORDER_DISCOUNT_BOOK:uint = 30289;
      
      public static const PT_ORDER_DISCOUNT_BUY:uint = 30290;
      
      public static const ST_ORDER_DISCOUNT_BUY:uint = 30291;
      
      public static const PT_SPORTS_SPY_BASE_DATA:uint = 30292;
      
      public static const ST_SPORTS_SPY_BASE_DATA:uint = 30293;
      
      public static const PT_SPORTS_SPY_POSITIOIN_DATA:uint = 30294;
      
      public static const ST_SPORTS_SPY_POSITIOIN_DATA:uint = 30295;
      
      public static const PT_SPORTS_SPY_RANK_DATA:uint = 30296;
      
      public static const ST_SPORTS_SPY_RANK_DATA:uint = 30297;
      
      public static const PT_SPORTS_SPY_NATION_LIST:uint = 30298;
      
      public static const ST_SPORTS_SPY_NATION_LIST:uint = 30299;
      
      public static const PT_SPORTS_SPY_POSITIOIN_RECALL:uint = 30300;
      
      public static const ST_SPORTS_SPY_POSITIOIN_RECALL:uint = 30301;
      
      public static const PT_SPORTS_SPY_SET_SPY:uint = 30302;
      
      public static const ST_SPORTS_SPY_SET_SPY:uint = 30303;
      
      public static const PT_SPORTS_SPY_RESP_SPY:uint = 30304;
      
      public static const ST_SPORTS_SPY_RESP_SPY:uint = 30305;
      
      public static const PT_SPORTS_SPY_CATCH_SPY:uint = 30306;
      
      public static const ST_SPORTS_SPY_CATCH_SPY:uint = 30307;
      
      public static const PT_SPORTS_SPY_CATCH_REWARD:uint = 30308;
      
      public static const ST_SPORTS_SPY_CATCH_REWARD:uint = 30309;
      
      public static const PT_SPORTS_SPY_CLUE_LIST:uint = 30310;
      
      public static const ST_SPORTS_SPY_CLUE_LIST:uint = 30311;
      
      public static const PT_SPORTS_SPY_EXCHANGE_CLUE:uint = 30312;
      
      public static const ST_SPORTS_SPY_EXCHANGE_CLUE:uint = 30313;
      
      public static const PT_SPORTS_SPY_HIDE:uint = 30314;
      
      public static const ST_SPORTS_SPY_HIDE:uint = 30315;
      
      public static const PT_SPORTS_SPY_COMMIT:uint = 30316;
      
      public static const ST_SPORTS_SPY_COMMIT:uint = 30317;
      
      public static const PT_SPORTS_SPY_COMMIT_REWARD:uint = 30318;
      
      public static const ST_SPORTS_SPY_COMMIT_REWARD:uint = 30319;
      
      public static const PT_SPORTS_RANDOM_NATION:uint = 30329;
      
      public static const ST_SPORTS_RANDOM_NATION:uint = 30330;
      
      public static const PT_SPORTS_CARD_REWARD:uint = 30331;
      
      public static const ST_SPORTS_CARD_REWARD:uint = 30332;
      
      public static const PT_SPORTS_SCORE_RANK:uint = 30333;
      
      public static const ST_SPORTS_SCORE_RANK:uint = 30334;
      
      public static const PT_CHIXUEZHENGFENG_GET_DATA:uint = 30335;
      
      public static const ST_CHIXUEZHENGFENG_GET_DATA:uint = 30336;
      
      public static const PT_CHIXUEZHENGFENG_GET_RANK:uint = 30337;
      
      public static const ST_CHIXUEZHENGFENG_GET_RANK:uint = 30338;
      
      public static const ST_CHIXUEZHENGFENG_PASS_DATA:uint = 30339;
      
      public static const ST_GET_BARRACKS_IMPEACH_LIST:uint = 30981;
      
      public static const PT_SET_BARRACKS_IMPEACH:uint = 30978;
      
      public static const ST_SET_BARRACKS_IMPEACH:uint = 30979;
      
      public static const PT_ROOM_HALL_LIST:uint = 30320;
      
      public static const ST_ROOM_HALL_LIST:uint = 30321;
      
      public static const PT_ROOM_HALL_LIST_PASSID:uint = 30322;
      
      public static const ST_ROOM_HALL_LIST_PASSID:uint = 30323;
      
      public static const PT_CHANGE_ROOM_ADVEN_ID:uint = 30324;
      
      public static const ST_CHANGE_ROOM_ADVEN_ID:uint = 30325;
      
      public static const PT_MATCH_TEAM_ROOM:uint = 30326;
      
      public static const ST_MATCH_TEAM_ROOM:uint = 30327;
      
      public static const PT_MATCH_TEAM_ROOM_QUICK:uint = 30328;
      
      public static const PT_DESPERATE_PASS_ROOM_LIST:uint = 30340;
      
      public static const ST_DESPERATE_PASS_ROOM_LIST:uint = 30341;
      
      public static const PT_DESPERATE_PASS_ROOM_MATCH:uint = 30342;
      
      public static const ST_DESPERATE_PASS_ROOM_MATCH:uint = 30343;
      
      public static const PT_DESPERATE_PASS_SELECT_SOUL:uint = 30344;
      
      public static const ST_DESPERATE_PASS_SELECT_SOUL:uint = 30345;
      
      public static const ST_DESPERATE_PASS_EXP:uint = 30346;
      
      public static const ST_DESPERATE_PASS_SKILL_LIST:uint = 30347;
      
      public static const PT_DESPERATE_PASS_SELECT_SKILL:uint = 30348;
      
      public static const ST_DESPERATE_PASS_SELECT_SKILL:uint = 30349;
      
      public static const PT_DESPERATE_PASS_RANK:uint = 30350;
      
      public static const ST_DESPERATE_PASS_RANK:uint = 30351;
      
      public static const PT_DESPERATE_PASS_EXCH_DATA:uint = 30352;
      
      public static const ST_DESPERATE_PASS_EXCH_DATA:uint = 30353;
      
      public static const PT_DESPERATE_PASS_EXCH:uint = 30354;
      
      public static const ST_DESPERATE_PASS_EXCH:uint = 30355;
      
      public static const ST_DESPERATE_PASS_AD_RESULT:uint = 30356;
      
      public static const PT_CHAOS_DEMON_PASS_ROOM_LIST:uint = 30357;
      
      public static const ST_CHAOS_DEMON_PASS_ROOM_LIST:uint = 30358;
      
      public static const PT_CHAOS_DEMON_PASS_ROOM_MATCH:uint = 30359;
      
      public static const ST_CHAOS_DEMON_PASS_ROOM_MATCH:uint = 30360;
      
      public static const ST_CHAOS_DEMON_PASS_GET_TIMES:uint = 30361;
      
      public static const PT_CHAOS_DEMON_PASS_GET_DATA:uint = 30362;
      
      public static const ST_CHAOS_DEMON_PASS_GET_DATA:uint = 30363;
      
      public static const ST_CHAOS_DEMON_PASS_AD_RESULT:uint = 30364;
      
      public static const PT_CHAOS_DEMON_PASS_RANK:uint = 30365;
      
      public static const ST_CHAOS_DEMON_PASS_RANK:uint = 30366;
      
      public static const PT_CHAOS_DEMON_PASS_REWEARD:uint = 30367;
      
      public static const ST_CHAOS_DEMON_PASS_REWEARD:uint = 30368;
      
      public static const PT_SPIRIT_RUINS_PASS_ROOM_LIST:uint = 30369;
      
      public static const ST_SPIRIT_RUINS_PASS_ROOM_LIST:uint = 30370;
      
      public static const PT_SPIRIT_RUINS_PASS_ROOM_MATCH:uint = 30371;
      
      public static const ST_SPIRIT_RUINS_PASS_ROOM_MATCH:uint = 30372;
      
      public static const ST_SPIRIT_RUINS_PASS_GET_TIMES:uint = 30373;
      
      public static const ST_SPIRIT_RUINS_PASS_AD_RESULT:uint = 30374;
      
      public static const PT_SPIRIT_RUINS_PASS_GET_DATA:uint = 30375;
      
      public static const ST_SPIRIT_RUINS_PASS_GET_DATA:uint = 30376;
      
      public static const PT_SPIRIT_RUINS_PASS_TASK_REWARD:uint = 30377;
      
      public static const ST_SPIRIT_RUINS_PASS_TASK_REWARD:uint = 30378;
      
      public static const PT_SPIRIT_RUINS_PASS_ROOM_CHANGE:uint = 30379;
      
      public static const ST_SPIRIT_RUINS_PASS_ROOM_CHANGE:uint = 30380;
      
      public static const PT_SPIRIT_SPLIT:uint = 1224;
      
      public static const ST_SPIRIT_SPLIT:uint = 1225;
      
      public static const PT_UNIFY_CREATE:uint = 30464;
      
      public static const ST_UNIFY_CREATE:uint = 30465;
      
      public static const PT_UNIFY_SHOW_DATA:uint = 30466;
      
      public static const ST_UNIFY_SHOW_DATA:uint = 30467;
      
      public static const PT_UNIFY_UP_BUILDING:uint = 30468;
      
      public static const ST_UNIFY_UP_BUILDING:uint = 30469;
      
      public static const PT_UNIFY_SET_PROD:uint = 30470;
      
      public static const ST_UNIFY_SET_PROD:uint = 30471;
      
      public static const PT_UNIFY_RETRIVE_PROD:uint = 30472;
      
      public static const ST_UNIFY_RETRIVE_PROD:uint = 30473;
      
      public static const ST_UNIFY_RES_DATA:uint = 30474;
      
      public static const ST_UNIFY_BUILDING_DATA:uint = 30475;
      
      public static const PT_UNIFY_LOCAL:uint = 30476;
      
      public static const ST_UNIFY_LOCAL:uint = 30477;
      
      public static const PT_UNIFY_EXPED_ADVEN:uint = 30478;
      
      public static const ST_UNIFY_EXPED_ADVEN:uint = 30479;
      
      public static const PT_UNIFY_DONATE_STONE:uint = 30480;
      
      public static const ST_UNIFY_DONATE_STONE:uint = 30481;
      
      public static const PT_UNIFY_SET_BG:uint = 30482;
      
      public static const ST_UNIFY_SET_BG:uint = 30483;
      
      public static const ST_UNIFY_BG_DATA:uint = 30484;
      
      public static const ST_UNIFY_MOONCAKE_DATA:uint = 30485;
      
      public static const PT_UNIFY_MOONCAKE_DONATE:uint = 30486;
      
      public static const ST_UNIFY_MOONCAKE_DONATE:uint = 30487;
      
      public static const PT_UNIFY_MOONCAKE_EXCHANGE:uint = 30488;
      
      public static const ST_UNIFY_MOONCAKE_EXCHANGE:uint = 30489;
      
      public static const PT_UNIFY_TRICK_DATA:uint = 30490;
      
      public static const ST_UNIFY_TRICK_DATA:uint = 30491;
      
      public static const ST_UNIFY_GIFT_DATA:uint = 30492;
      
      public static const ST_UNIFY_MAGICAL_TREE_DATA:uint = 30493;
      
      public static const ST_UNIFY_EXPEDITION_DATA:uint = 30494;
      
      public static const PT_UNIFY_EXPEDITION_SET_WALL_SOUL:uint = 30495;
      
      public static const ST_UNIFY_EXPEDITION_SET_WALL_SOUL:uint = 30496;
      
      public static const PT_UNIFY_EXPEDITION_BUY_WALL_SOLDIER:uint = 30497;
      
      public static const ST_UNIFY_EXPEDITION_BUY_WALL_SOLDIER:uint = 30498;
      
      public static const PT_UNIFY_EXPEDITION_EQUIP_WALL_SOLDIER:uint = 30499;
      
      public static const ST_UNIFY_EXPEDITION_EQUIP_WALL_SOLDIER:uint = 30500;
      
      public static const ST_UNIFY_RET_MSG:uint = 30501;
      
      public static const PT_UNIFY_EXPEDITION_START_MATCH:uint = 30502;
      
      public static const PT_UNIFY_EXPEDITION_GET_DEFENSE_REWARD:uint = 30503;
      
      public static const PT_UNIFY_EXPEDITION_QUIT_FIGHT:uint = 30504;
      
      public static const ST_UNIFY_EXPEDITION_QUIT_FIGHT:uint = 30505;
      
      public static const PT_UNIFY_EXPEDITION_TEST_DEFENSE:uint = 30506;
      
      public static const ST_UNIFY_EXPEDITION_GET_DEFENSE_REWARD:uint = 30507;
      
      public static const ST_UNIFY_EXPEDITION_FIGHT_RESULT:uint = 30508;
      
      public static const ST_UNIFY_EXPEDITION_MATCH_DATA:uint = 30509;
      
      public static const PT_UNIFY_EXPEDITION_UPDATE_PLAYER_INFO:uint = 30510;
      
      public static const PT_UNIFY_TOWER_MAKE_ARROW:uint = 30511;
      
      public static const PT_UNIFY_TOWER_GET_REWARD:uint = 30512;
      
      public static const ST_UNIFY_TOWER_DATA:uint = 30513;
      
      public static const PT_UNIFY_EXPEDITION_REVENGE:uint = 30514;
      
      public static const PT_RECOMMENDED_BARRACKS_LIST:uint = 30515;
      
      public static const ST_RECOMMENDED_BARRACKS_LIST:uint = 30516;
      
      public static const ST_BARRACKS_BASIC_DATA:uint = 30517;
      
      public static const ST_BARRACKS_MEMBER_DATA:uint = 30518;
      
      public static const ST_BARRACKS_ALL_MEMBERS:uint = 30519;
      
      public static const ST_BARRACKS_ALL_APPLICANTS:uint = 30520;
      
      public static const ST_BARRACKS_ONLINE_STATUS:uint = 30521;
      
      public static const ST_BARRACKS_NOTICE_DATA:uint = 30522;
      
      public static const ST_BARRACKS_RES_DATA:uint = 30523;
      
      public static const ST_BARRACKS_MISSION_DATA:uint = 30524;
      
      public static const ST_BARRACKS_OP_RET:uint = 30525;
      
      public static const ST_BARRACKS_OP_RESULT:uint = 30526;
      
      public static const PT_BARRACKS_DATA_LOCAL:uint = 30527;
      
      public static const ST_BARRACKS_DATA_LOCAL:uint = 30528;
      
      public static const PT_BARRACKS_DATA_REMOTE:uint = 30529;
      
      public static const ST_BARRACKS_DATA_REMOTE:uint = 30530;
      
      public static const PT_BARRACKS_RECRUIT_LIST:uint = 30531;
      
      public static const ST_BARRACKS_RECRUIT_LIST:uint = 30532;
      
      public static const PT_ENTER_BARRACKS_RECRUIT:uint = 30533;
      
      public static const ST_ENTER_BARRACKS_RECRUIT:uint = 30534;
      
      public static const PT_SOLDIER_REWARD:uint = 30535;
      
      public static const ST_SOLDIER_REWARD:uint = 30536;
      
      public static const PT_GENERAL_REWARD:uint = 30537;
      
      public static const ST_GENERAL_REWARD:uint = 30538;
      
      public static const PT_ASK_FOR_BARRACKS:uint = 30539;
      
      public static const ST_ASK_FOR_BARRACKS:uint = 30540;
      
      public static const PT_ANSWER_FOR_BARRACKS:uint = 30541;
      
      public static const ST_ANSWER_FOR_BARRACKS:uint = 30542;
      
      public static const PT_CREATE_BARRACKS:uint = 30543;
      
      public static const ST_CREATE_BARRACKS:uint = 30544;
      
      public static const PT_KICK_SOLDIER:uint = 30545;
      
      public static const ST_KICK_SOLDIER:uint = 30546;
      
      public static const PT_ENTER_BARRACKS:uint = 30547;
      
      public static const ST_ENTER_BARRACKS:uint = 30548;
      
      public static const PT_QUIT_BARRACKS:uint = 30549;
      
      public static const ST_QUIT_BARRACKS:uint = 30550;
      
      public static const PT_UPGRADE_BARRACKS:uint = 30551;
      
      public static const ST_UPGRADE_BARRACKS:uint = 30552;
      
      public static const PT_DONATE_BARRACKS_RES:uint = 30553;
      
      public static const ST_DONATE_BARRACKS_RES:uint = 30554;
      
      public static const PT_SEARCH_BARRACKS:uint = 30555;
      
      public static const ST_SEARCH_BARRACKS:uint = 30556;
      
      public static const PT_APPLICANT_JOIN_BARRACKS:uint = 30557;
      
      public static const ST_APPLICANT_JOIN_BARRACKS:uint = 30558;
      
      public static const PT_CANCEL_APPLICANT_BARRACKS:uint = 30559;
      
      public static const ST_CANCEL_APPLICANT_BARRACKS:uint = 30560;
      
      public static const PT_HANDLE_BARRACKS_APPLICANT:uint = 30561;
      
      public static const ST_HANDLE_BARRACKS_APPLICANT:uint = 30562;
      
      public static const PT_UPDATE_BARRACKS_NOTICE:uint = 30563;
      
      public static const ST_UPDATE_BARRACKS_NOTICE:uint = 30564;
      
      public static const PT_REFRESH_BARRACKS_MISSION:uint = 30565;
      
      public static const ST_REFRESH_BARRACKS_MISSION:uint = 30566;
      
      public static const PT_TAKE_BARRACKS_MISSION:uint = 30567;
      
      public static const ST_TAKE_BARRACKS_MISSION:uint = 30568;
      
      public static const PT_GET_BARRACKS_MISSION_REWARD:uint = 30569;
      
      public static const ST_GET_BARRACKS_MISSION_REWARD:uint = 30570;
      
      public static const PT_BARRACKS_CHANGE_MEMBER_TYPE:uint = 30571;
      
      public static const ST_BARRACKS_CHANGE_MEMBER_TYPE:uint = 30572;
      
      public static const PT_DISMISS_BARRACKS:uint = 30573;
      
      public static const ST_DISMISS_BARRACKS:uint = 30574;
      
      public static const PT_GET_BARRACKS_ENERGY:uint = 30575;
      
      public static const ST_GET_BARRACKS_ENERGY:uint = 30576;
      
      public static const PT_GET_BARRACKS_VITALITY:uint = 30577;
      
      public static const ST_GET_BARRACKS_VITALITY:uint = 30578;
      
      public static const PT_RENAME_BARRACKS:uint = 30579;
      
      public static const ST_RENAME_BARRACKS:uint = 30580;
      
      public static const ST_BARRACKS_2V2PK_REWARD:uint = 30581;
      
      public static const PT_TRANSFER_BARRACKS:uint = 30582;
      
      public static const ST_TRANSFER_BARRACKS:uint = 30583;
      
      public static const ST_BARRACKS_BLESSING_DATA:uint = 30584;
      
      public static const PT_BARRACKS_BLESS:uint = 30585;
      
      public static const ST_BARRACKS_BLESS:uint = 30586;
      
      public static const PT_UPGRADE_BARRACKS_BLESSING:uint = 30587;
      
      public static const ST_UPGRADE_BARRACKS_BLESSING:uint = 30588;
      
      public static const PT_BARRACKS_PRAY:uint = 30589;
      
      public static const ST_BARRACKS_PRAY:uint = 30590;
      
      public static const ST_BARRACKS_ICON_DATA:uint = 30591;
      
      public static const PT_BUY_BARRACKS_ICON:uint = 30592;
      
      public static const ST_BUY_BARRACKS_ICON:uint = 30593;
      
      public static const PT_SET_BARRACKS_ICON:uint = 30594;
      
      public static const ST_SET_BARRACKS_ICON:uint = 30595;
      
      public static const ST_UNIFY_DREAM_BAG_DATA:uint = 30596;
      
      public static const ST_UNIFY_FIX_SHIP_DATA:uint = 30597;
      
      public static const ST_UNIFY_OLD_BARRACK_DATA:uint = 30598;
      
      public static const ST_UNIFY_PINK_BAG_DATA:uint = 30599;
      
      public static const ST_UNIFY_BEAST_PROD_TIMES:uint = 30606;
      
      public static const PT_HIDDEN_TREASURE_DATA:uint = 30624;
      
      public static const ST_HIDDEN_TREASURE_DATA:uint = 30625;
      
      public static const PT_HIDDEN_TREASURE_EXCHANGE_RET:uint = 30626;
      
      public static const ST_HIDDEN_TREASURE_EXCHANGE_RET:uint = 30627;
      
      public static const PT_SOUL_ORBMENT_STONE_RECYCLE:uint = 30628;
      
      public static const ST_SOUL_ORBMENT_STONE_RECYCLE:uint = 30629;
      
      public static const PT_ASTROLOGY_MYSTERY_DATA:uint = 30630;
      
      public static const ST_ASTROLOGY_MYSTERY_DATA:uint = 30631;
      
      public static const PT_ASTROLOGY_MYSTERY_LG_REWARD:uint = 30632;
      
      public static const ST_ASTROLOGY_MYSTERY_LG_REWARD:uint = 30633;
      
      public static const PT_ASTROLOGY_MYSTERY_LOTTERY:uint = 30634;
      
      public static const ST_ASTROLOGY_MYSTERY_LOTTERY:uint = 30635;
      
      public static const PT_ASTROLOGY_MYSTERY_SUM_REWARD:uint = 30636;
      
      public static const ST_ASTROLOGY_MYSTERY_SUM_REWARD:uint = 30637;
      
      public static const PT_ASTROLOGY_MYSTERY_EXCHANGE:uint = 30638;
      
      public static const ST_ASTROLOGY_MYSTERY_EXCHANGE:uint = 30639;
      
      public static const PT_ASTROLOGY_MYSTERY_BUY:uint = 30646;
      
      public static const ST_ASTROLOGY_MYSTERY_BUY:uint = 30647;
      
      public static const PT_TREASURE_CAT_SHOW:uint = 30640;
      
      public static const ST_TREASURE_CAT_SHOW:uint = 30641;
      
      public static const PT_TREASURE_CAT_ADD_CAR:uint = 30642;
      
      public static const ST_TREASURE_CAT_ADD_CAR:uint = 30643;
      
      public static const PT_TREASURE_CAT_BUY:uint = 30644;
      
      public static const ST_TREASURE_CAT_BUY:uint = 30645;
      
      public static const PT_TREASURE_CAT_CLEAR:uint = 30648;
      
      public static const ST_TREASURE_CAT_CLEAR:uint = 30649;
      
      public static const PT_TREASURE_CAT_TAKE:uint = 30650;
      
      public static const ST_TREASURE_CAT_TAKE:uint = 30651;
      
      public static const PT_TREASURE_CAT_RESET:uint = 30912;
      
      public static const ST_TREASURE_CAT_RESET:uint = 30913;
      
      public static const PT_SET_PHONE_NUMBER:uint = 30914;
      
      public static const ST_SET_PHONE_NUMBER:uint = 30915;
      
      public static const PT_UPDATE_SOULSKIN_BAG:uint = 1154;
      
      public static const ST_UPDATE_SOULSKIN_BAG:uint = 1155;
      
      public static const PT_EQUIP_SOULSKIN:uint = 1156;
      
      public static const ST_EQUIP_SOULSKIN:uint = 1157;
      
      public static const PT_UNEQUIP_SOULSKIN:uint = 1158;
      
      public static const ST_UNEQUIP_SOULSKIN:uint = 1159;
      
      public static const PT_WALKER_ABILITY_RATE:uint = 5726;
      
      public static const ST_WALKER_ABILITY_RATE:uint = 5727;
      
      public static const PT_SOUL_EXTEND_ABILITY_UP_LEVEL:uint = 5796;
      
      public static const ST_SOUL_EXTEND_ABILITY_UP_LEVEL:uint = 5797;
      
      public static const PT_SOUL_EXTEND_ABILITY_EXCHANGE:uint = 5798;
      
      public static const ST_SOUL_EXTEND_ABILITY_EXCHANGE:uint = 5799;
      
      public static const ST_SOUL_EXTEND_ABILITY_GET_NUM:uint = 5800;
      
      public static const PT_1V1_UPDATE_WHEEL_SOUL:uint = 28766;
      
      public static const ST_1V1_UPDATE_WHEEL_SOUL:uint = 28767;
      
      public static const PT_1V1_GET_WHEEL_SOUL:uint = 28768;
      
      public static const ST_1V1_GET_WHEEL_SOUL:uint = 28769;
      
      public static const ST_1V1_GET_WHEEL_BOX:uint = 28770;
      
      public static const PT_1V1_GET_WHEEL_BAN_SOUL_IFNO:uint = 28771;
      
      public static const ST_1V1_GET_WHEEL_BAN_SOUL_IFNO:uint = 28772;
      
      public static const PT_1V1_UPDATE_WHEEL_SOUL_VOTE:uint = 28773;
      
      public static const ST_1V1_UPDATE_WHEEL_SOUL_VOTE:uint = 28774;
      
      public static const PT_GET_WHEEL_SPORT_BASE_INFO:uint = 28775;
      
      public static const ST_GET_WHEEL_SPORT_BASE_INFO:uint = 28776;
      
      public static const PT_UPDATE_WHEEL_SPORT_SIGN:uint = 28777;
      
      public static const ST_UPDATE_WHEEL_SPORT_SIGN:uint = 28778;
      
      public static const PT_GET_WHEEL_SPORT_RANK_INFO:uint = 28779;
      
      public static const ST_GET_WHEEL_SPORT_RANK_INFO:uint = 28780;
      
      public static const PT_UPDATE_WHEEL_SPORT_REWARD:uint = 28781;
      
      public static const ST_UPDATE_WHEEL_SPORT_REWARD:uint = 28782;
      
      public static const PT_GET_WHEEL_SPORT_MATCH_INFO:uint = 28783;
      
      public static const ST_GET_WHEEL_SPORT_MATCH_INFO:uint = 28784;
      
      public static const PT_GET_WHEEL_SPORT_GROUP_MATCH_INFO:uint = 28785;
      
      public static const ST_GET_WHEEL_SPORT_GROUP_MATCH_INFO:uint = 28786;
      
      public static const ST_SEND_WHEEL_SPORT_PK_RES:uint = 28787;
      
      public static const PT_SEND_WHEEL_SPORT_PK_RES:uint = 28788;
      
      public static const PT_1V1_GET_WHEEL_REWARD_INFO:uint = 28789;
      
      public static const ST_1V1_GET_WHEEL_REWARD_INFO:uint = 28790;
      
      public static const PT_WHEEL_SPORT_VOTE:uint = 28793;
      
      public static const ST_WHEEL_SPORT_VOTE:uint = 28800;
      
      public static const PT_1V1_SPORT_GET_WHEEL_BAN_SOUL_IFNO:uint = 28801;
      
      public static const ST_1V1_SPORT_GET_WHEEL_BAN_SOUL_IFNO:uint = 28802;
      
      public static const PT_1V1_SPORT_UPDATE_WHEEL_SOUL_VOTE:uint = 28803;
      
      public static const ST_1V1_SPORT_UPDATE_WHEEL_SOUL_VOTE:uint = 28804;
      
      public static const PT_ENTER_CROSS_PK_SPECTATE:uint = 28805;
      
      public static const ST_ENTER_CROSS_PK_SPECTATE:uint = 28806;
      
      public static const PT_CHANGE_NAME:uint = 28807;
      
      public static const ST_CHANGE_NAME:uint = 28808;
      
      public static const PT_SOULBALL_REBIRTH:uint = 5728;
      
      public static const ST_SOULBALL_REBIRTH:uint = 5729;
      
      public static const PT_SOULBALL_REBIRTH_SEAL:uint = 5730;
      
      public static const ST_SOULBALL_REBIRTH_SEAL:uint = 5731;
      
      public static const PT_SOULBALL_REBIRTH_ADD_POINT:uint = 5732;
      
      public static const ST_SOULBALL_REBIRTH_ADD_POINT:uint = 5733;
      
      public static const PT_GET_LAST_WHEEL_SPORT_FINAL_RANK:uint = 28791;
      
      public static const ST_GET_LAST_WHEEL_SPORT_FINAL_RANK:uint = 28792;
      
      public static const PT_SOULBALL_REBIRTH_GET_BUFF:uint = 5734;
      
      public static const ST_SOULBALL_REBIRTH_GET_BUFF:uint = 5735;
      
      public static const PT_REBIRTH_SEAL_DATA:uint = 30280;
      
      public static const ST_REBIRTH_SEAL_DATA:uint = 30281;
      
      public static const PT_REBIRTH_SEAL_LOTTERY:uint = 30282;
      
      public static const ST_REBIRTH_SEAL_LOTTERY:uint = 30283;
      
      public static const PT_REBIRTH_SEAL_EXCH:uint = 30284;
      
      public static const ST_REBIRTH_SEAL_EXCH:uint = 30285;
      
      public static const PT_SOULBALL_REBIRTH_RESET_ADD_POINT:uint = 5736;
      
      public static const ST_SOULBALL_REBIRTH_RESET_ADD_POINT:uint = 5737;
      
      public static const PT_GET_SPORT_SCORE_DATA:uint = 30278;
      
      public static const ST_GET_SPORT_SCORE_DATA:uint = 30279;
      
      public static const PT_UNIFY_BEAST_SET_PROD:uint = 30600;
      
      public static const ST_UNIFY_BEAST_SET_PROD:uint = 30601;
      
      public static const PT_UNIFY_BEAST_RETRIVE_PROD:uint = 30602;
      
      public static const ST_UNIFY_BEAST_RETRIVE_PROD:uint = 30603;
      
      public static const PT_UNIFY_BEAST_REDUCE_TIME_PROD:uint = 30604;
      
      public static const ST_UNIFY_BEAST_REDUCE_TIME_PROD:uint = 30605;
      
      public static const PT_THOUSAND_TOWER_ENTER:uint = 30607;
      
      public static const ST_THOUSAND_TOWER_ENTER:uint = 30608;
      
      public static const PT_GET_THOUSAND_TOWER_RANK_LIST:uint = 30609;
      
      public static const ST_GET_THOUSAND_TOWER_RANK_LIST:uint = 30610;
      
      public static const PT_GET_THOUSAND_TOWER_DATA:uint = 30611;
      
      public static const ST_GET_THOUSAND_TOWER_DATA:uint = 30612;
      
      public static const ST_LEAVE_THOUSAND_TOWER:uint = 30613;
      
      public static const PT_SOUL_DOWN_SKILL:uint = 5738;
      
      public static const ST_SOUL_DOWN_SKILL:uint = 5739;
      
      public static const PT_GAME_CREDIT_DATA:uint = 5740;
      
      public static const ST_GAME_CREDIT_DATA:uint = 5741;
      
      public static const PT_GAME_CREDIT_DEDUCT:uint = 5742;
      
      public static const ST_GAME_CREDIT_DEDUCT:uint = 5743;
      
      public static const PT_RECOMMEND_PLAN_DATA:uint = 5744;
      
      public static const ST_RECOMMEND_PLAN_DATA:uint = 5745;
      
      public static const PT_RECOMMEND_PLAN_START:uint = 5746;
      
      public static const ST_RECOMMEND_PLAN_START:uint = 5747;
      
      public static const PT_RECOMMEND_PLAN_EXCH:uint = 5748;
      
      public static const ST_RECOMMEND_PLAN_EXCH:uint = 5749;
      
      public static const PT_RECOMMEND_PLAN_RESET:uint = 8887;
      
      public static const ST_RECOMMEND_PLAN_RESET:uint = 8888;
      
      public static const PT_GET_ZHUGELIANG_DATA:uint = 5750;
      
      public static const ST_GET_ZHUGELIANG_DATA:uint = 5751;
      
      public static const PT_ZHUGELIANG_TASK_REWARD:uint = 5752;
      
      public static const ST_ZHUGELIANG_TASK_REWARD:uint = 5753;
      
      public static const PT_ZHUGELIANG_EXCH:uint = 5754;
      
      public static const ST_ZHUGELIANG_EXCH:uint = 5755;
      
      public static const PT_ZHUGELIANG_BIG_REWARD:uint = 5756;
      
      public static const ST_ZHUGELIANG_BIG_REWARD:uint = 5757;
      
      public static const PT_ZHUGELIANG_CHEERS_DATA:uint = 5758;
      
      public static const ST_ZHUGELIANG_CHEERS_DATA:uint = 5759;
      
      public static const PT_ZHUGELIANG_CHEERS:uint = 5760;
      
      public static const ST_ZHUGELIANG_CHEERS:uint = 5761;
      
      public static const PT_ZHUGELIANG_RESET:uint = 5762;
      
      public static const ST_ZHUGELIANG_RESET:uint = 5763;
      
      public static const PT_ZHUGELIANG_EXCH_BOX:uint = 5764;
      
      public static const ST_ZHUGELIANG_EXCH_BOX:uint = 5765;
      
      public static const PT_ZHUGELIANG_CHEERS_EXCH:uint = 5766;
      
      public static const ST_ZHUGELIANG_CHEERS_EXCH:uint = 5767;
      
      public static const PT_ZHUGELIANG_EXCH_ACTIVE:uint = 5768;
      
      public static const ST_ZHUGELIANG_EXCH_ACTIVE:uint = 5769;
      
      public static const PT_DESTINY_TRIAL_DATA:uint = 5770;
      
      public static const ST_DESTINY_TRIAL_DATA:uint = 5771;
      
      public static const PT_DESTINY_TRIAL_TASK_REWARD:uint = 5772;
      
      public static const ST_DESTINY_TRIAL_TASK_REWARD:uint = 5773;
      
      public static const PT_DESTINY_TRIAL_EXCH:uint = 5774;
      
      public static const ST_DESTINY_TRIAL_EXCH:uint = 5775;
      
      public static const PT_DESTINY_TRIAL_OPEN:uint = 5776;
      
      public static const ST_DESTINY_TRIAL_OPEN:uint = 5777;
      
      public static const PT_DESTINY_TRIAL_UPDATE:uint = 5786;
      
      public static const ST_DESTINY_TRIAL_UPDATE:uint = 5787;
      
      public static const PT_DESTINY_TRIAL_START:uint = 9223;
      
      public static const PT_IS_BAD_NAME:uint = 28809;
      
      public static const ST_IS_BAD_NAME:uint = 28810;
      
      public static const PT_SEND_EMOJI:uint = 8832;
      
      public static const ST_SEND_EMOJI:uint = 8833;
      
      public static const PT_SOUL_AWAKE_TYPE2_DATA:uint = 1164;
      
      public static const ST_SOUL_AWAKE_TYPE2_DATA:uint = 1165;
      
      public static const PT_SOUL_SET_AWAKE_TYPE2:uint = 1166;
      
      public static const ST_SOUL_SET_AWAKE_TYPE2:uint = 1167;
      
      public static const PT_SOUL_AWAKE_TYPE2_REDUCE_CD:uint = 1168;
      
      public static const ST_SOUL_AWAKE_TYPE2_REDUCE_CD:uint = 1169;
      
      public static const PT_SET_SOULBALL_H_KEY:uint = 5788;
      
      public static const ST_SET_SOULBALL_H_KEY:uint = 5789;
      
      public static const PT_SET_SOUL_MASK_STATUS:uint = 5790;
      
      public static const ST_SET_SOUL_MASK_STATUS:uint = 5791;
      
      public static const PT_CHECK_RISK_CONTROL:uint = 28811;
      
      public static const ST_CHECK_RISK_CONTROL:uint = 28812;
      
      public static const PT_ATTACK_FLYITEM_BY_FLYITEM:uint = 36880;
      
      public static const PT_GET_PLAYER_INDEBT_DATA:uint = 8903;
      
      public static const ST_GET_PLAYER_INDEBT_DATA:uint = 8904;
      
      public static const ST_SET_PLAYER_INDEBT:uint = 8905;
      
      public static const PT_GET_ASK_AWARD_DATA:uint = 8906;
      
      public static const ST_GET_ASK_AWARD_DATA:uint = 8907;
      
      public static const PT_GET_ASK_AWARD_ANSWER:uint = 8908;
      
      public static const ST_GET_ASK_AWARD_ANSWER:uint = 8909;
      
      public static const PT_SOUL_BEAST_LEVEL_UP:uint = 1174;
      
      public static const ST_SOUL_BEAST_LEVEL_UP:uint = 1175;
      
      public static const PT_SOUL_BEAST_LEVEL_BREAKTHROUGH:uint = 1176;
      
      public static const ST_SOUL_BEAST_LEVEL_BREAKTHROUGH:uint = 1177;
      
      public static const PT_UNEQUIP_SOUL_BEAST:uint = 1178;
      
      public static const ST_UNEQUIP_SOUL_BEAST:uint = 1179;
      
      public static const PT_UPDATE_DEITY_WEAPON_BAG:uint = 1192;
      
      public static const ST_UPDATE_DEITY_WEAPON_BAG:uint = 1193;
      
      public static const PT_EQUIP_DEITY_WEAPON:uint = 1194;
      
      public static const ST_EQUIP_DEITY_WEAPON:uint = 1195;
      
      public static const PT_DEITY_WEAPON_SELECT_SKILL:uint = 1196;
      
      public static const ST_DEITY_WEAPON_SELECT_SKILL:uint = 1197;
      
      public static const PT_DEITY_WEAPON_MAKE:uint = 1198;
      
      public static const ST_DEITY_WEAPON_MAKE:uint = 1199;
      
      public static const PT_DEITY_WEAPON_DECOMPOSE:uint = 1200;
      
      public static const ST_DEITY_WEAPON_DECOMPOSE:uint = 1201;
      
      public static const PT_DEITY_WEAPON_ALL_SKILL:uint = 1202;
      
      public static const ST_DEITY_WEAPON_ALL_SKILL:uint = 1203;
      
      public static const PT_UPDATE_DIY_BAG:uint = 1204;
      
      public static const ST_UPDATE_DIY_BAG:uint = 1205;
      
      public static const PT_EQUIP_DIY_ITEM:uint = 1206;
      
      public static const ST_EQUIP_DIY_ITEM:uint = 1207;
      
      public static const PT_DEITY_WEAPON_ORBMENT_OPEN:uint = 1208;
      
      public static const ST_DEITY_WEAPON_ORBMENT_OPEN:uint = 1209;
      
      public static const PT_DEITY_WEAPON_ORBMENT_EQUIP:uint = 1210;
      
      public static const ST_DEITY_WEAPON_ORBMENT_EQUIP:uint = 1211;
      
      public static const PT_DEITY_WEAPON_MAKE_PROTECT:uint = 1216;
      
      public static const ST_DEITY_WEAPON_MAKE_PROTECT:uint = 1217;
      
      public static const PT_DEITY_WEAPON_ORBMENT_UNEQUIP:uint = 1218;
      
      public static const ST_DEITY_WEAPON_ORBMENT_UNEQUIP:uint = 1219;
      
      public static const PT_FLYITEM_DISAPPEAR:uint = 36881;
      
      public static const PT_PLAYER_DOWN:uint = 36882;
      
      public static const PT_FLYITEM_APPEAR:uint = 36883;
      
      public static const PT_SYNC_ORIGIN_X_Y:uint = 36884;
      
      public static const PT_BUFF_DISAPPEAR:uint = 36885;
      
      public static const PT_FLYITEM_CTRL_LIFECYCLE:uint = 36886;
      
      public static const PT_FLYITEM_DISAPPEAR_AND_CREATE:uint = 36887;
      
      public static const PT_FLYITEM_HIT_FLYITEM_SHIFT:uint = 36888;
      
      public static const ST_NEW_ATTR_SHIELD_INFO:uint = 36889;
      
      public static const ST_SHOW_ROLE_EFFECT:uint = 36890;
      
      public static const PT_ATTACK_MOVE_2:uint = 36891;
      
      public static const PT_1V1_GET_BEAST_PK:uint = 28813;
      
      public static const ST_1V1_GET_BEAST_PK:uint = 28814;
      
      public static const PT_1V1_GET_BEAST_PK_REWATD:uint = 28815;
      
      public static const ST_1V1_GET_BEAST_PK_REWATD:uint = 28816;
      
      public static const ST_1V1_GET_BEAST_PK_BOX:uint = 28817;
      
      public static const PT_1V1_BEAST_PK_SEASON:uint = 28818;
      
      public static const ST_1V1_BEAST_PK_SEASON:uint = 28819;
      
      public static const PT_1V1_BEAST_PK_RANK:uint = 28820;
      
      public static const ST_1V1_BEAST_PK_RANK:uint = 28821;
      
      public static const PT_1V1_GET_BALANCE_PK:uint = 28822;
      
      public static const ST_1V1_GET_BALANCE_PK:uint = 28823;
      
      public static const PT_1V1_GET_BALANCE_PK_SKILL:uint = 28824;
      
      public static const ST_1V1_GET_BALANCE_PK_SKILL:uint = 28825;
      
      public static const PT_1V1_GET_BALANCE_PK_RANK:uint = 28826;
      
      public static const ST_1V1_GET_BALANCE_PK_RANK:uint = 28827;
      
      public static const PT_1V1_GET_BALANCE_PK_REWARD:uint = 28828;
      
      public static const ST_1V1_GET_BALANCE_PK_REWARD:uint = 28829;
      
      public static const PT_BALANCE_EXCHANGE_SHOP:uint = 28932;
      
      public static const ST_BALANCE_EXCHANGE_SHOP:uint = 28933;
      
      public static const PT_BALANCE_RECEIVE_REWARD:uint = 28934;
      
      public static const ST_BALANCE_RECEIVE_REWARD:uint = 28935;
      
      public static const ST_1V1_GET_BALANCE_PK_BOX:uint = 28830;
      
      public static const ST_1V1_SEND_PLAYER_TEMP_SKILL:uint = 28831;
      
      public static const ST_1V1_GET_BALANCE_PK_EVA:uint = 28832;
      
      public static const PT_BALANCE_UPDATE_SOUL_LIST:uint = 28936;
      
      public static const ST_BALANCE_UPDATE_SOUL_LIST:uint = 28937;
      
      public static const PT_WUDAO_DATA:uint = 30652;
      
      public static const ST_WUDAO_DATA:uint = 30653;
      
      public static const PT_WUDAO_EXCH:uint = 30654;
      
      public static const ST_WUDAO_EXCH:uint = 30655;
      
      public static const PT_WUDAO_GET_REWARD:uint = 30900;
      
      public static const ST_WUDAO_GET_REWARD:uint = 30901;
      
      public static const PT_ZHANGLIAO_DATA:uint = 30902;
      
      public static const ST_ZHANGLIAO_DATA:uint = 30903;
      
      public static const PT_ZHANGLIAO_GET_REWARD:uint = 30904;
      
      public static const ST_ZHANGLIAO_GET_REWARD:uint = 30905;
      
      public static const PT_ZHANGLIAO_ACTIVE:uint = 30906;
      
      public static const ST_ZHANGLIAO_ACTIVE:uint = 30907;
      
      public static const PT_ZHANGLIAO_EXCH:uint = 30976;
      
      public static const ST_ZHANGLIAO_EXCH:uint = 30977;
      
      public static const PT_ZHANGLIAO_HIT_REWARD:uint = 30992;
      
      public static const ST_ZHANGLIAO_HIT_REWARD:uint = 30993;
      
      public static const PT_SINGLE_CHARGE_DATA:uint = 30896;
      
      public static const ST_SINGLE_CHARGE_DATA:uint = 30897;
      
      public static const PT_SINGLE_CHARGE_REWARD:uint = 30898;
      
      public static const ST_SINGLE_CHARGE_REWARD:uint = 30899;
      
      public static const PT_NEW_SERVER_ORDER_GET_DATA:uint = 30908;
      
      public static const ST_NEW_SERVER_ORDER_GET_DATA:uint = 30909;
      
      public static const PT_NEW_SERVER_ORDER_SET:uint = 30910;
      
      public static const ST_NEW_SERVER_ORDER_SET:uint = 30911;
      
      public static const PT_NEW_SERVER_ORDER_SET_2:uint = 30916;
      
      public static const ST_NEW_SERVER_ORDER_SET_2:uint = 30917;
      
      public static const PT_NEW_SERVER_ORDER_TASK_REWARD:uint = 30918;
      
      public static const ST_NEW_SERVER_ORDER_TASK_REWARD:uint = 30919;
      
      public static const PT_NEW_SERVER_ORDER_PRO_REWARD:uint = 30920;
      
      public static const ST_NEW_SERVER_ORDER_PRO_REWARD:uint = 30921;
      
      public static const PT_PLAYER_DRAGON_START_MATCH:uint = 5574;
      
      public static const ST_PLAYER_DRAGON_START_MATCH:uint = 5575;
      
      public static const PT_PLAYER_DRAGON_EXIT_MATCH:uint = 5576;
      
      public static const ST_PLAYER_DRAGON_EXIT_MATCH:uint = 5577;
      
      public static const PT_DRAGON_SYNC:uint = 5578;
      
      public static const ST_DRAGON_SYNC:uint = 5579;
      
      public static const ST_PLAYER_DRAGON_LEFT_TIME:uint = 5580;
      
      public static const ST_PLAYER_DRAGON_RESULT:uint = 5581;
      
      public static const PT_PLAYER_DRAGON_EXIT:uint = 5582;
      
      public static const PT_GET_RANK_PASS_LIST:uint = 8928;
      
      public static const ST_GET_RANK_PASS_LIST:uint = 8929;
      
      public static const PT_GET_MONOPOLY_DATA:uint = 8930;
      
      public static const ST_GET_MONOPOLY_DATA:uint = 8931;
      
      public static const PT_THROW_MONOPOLY:uint = 8932;
      
      public static const ST_THROW_MONOPOLY:uint = 8933;
      
      public static const PT_MONOPOLY_PRO_REWARD:uint = 9464;
      
      public static const ST_MONOPOLY_PRO_REWARD:uint = 9465;
      
      public static const PT_MONOPOLY_EXCH:uint = 9466;
      
      public static const ST_MONOPOLY_EXCH:uint = 9467;
      
      public static const PT_MONOPOLY_SET_SKIP:uint = 9468;
      
      public static const ST_MONOPOLY_SET_SKIP:uint = 9469;
      
      public static const PT_SKILL_SLOT_ENCHANCE_LOTTERY:uint = 1614;
      
      public static const ST_SKILL_SLOT_ENCHANCE_LOTTERY:uint = 1615;
      
      public static const PT_SKILL_SLOT_ENCHANCE_SAVE:uint = 1616;
      
      public static const ST_SKILL_SLOT_ENCHANCE_SAVE:uint = 1617;
      
      public static const PT_SKILL_SLOT_ENCHANCE_TYPE:uint = 1618;
      
      public static const ST_SKILL_SLOT_ENCHANCE_TYPE:uint = 1619;
      
      public static const ST_SOUL_SKILL_SLOT_MP:uint = 1620;
      
      public static const ST_SOUL_PASS_LINE_CD:uint = 1621;
      
      public static const PT_GET_MALL_SPECIAL_9_DATA:uint = 2832;
      
      public static const ST_GET_MALL_SPECIAL_9_DATA:uint = 2833;
      
      public static const PT_EXTEND_ABILITY_2_OPEN:uint = 5802;
      
      public static const ST_EXTEND_ABILITY_2_OPEN:uint = 5803;
      
      public static const PT_EXTEND_ABILITY_SET:uint = 5804;
      
      public static const ST_EXTEND_ABILITY_SET:uint = 5805;
      
      public static const MSG_MAP:Object = {
         256:"PT_IP_CERTIFY",
         257:"PT_QUERY_LOGIN_QUEUE",
         258:"PT_CERTIFY",
         259:"PT_CREATE_PLAYER",
         260:"PT_DELETE_PLAYER",
         261:"PT_QUERYTICKCOUNT",
         262:"PT_REJOIN_GAME",
         263:"PT_LOGIN_QUEUE",
         264:"PT_GET_CLIENT_INFO",
         265:"PT_GET_PLAYERLIST",
         266:"PT_JOIN_GAME",
         267:"SPT_ALLOW_CREATE",
         268:"SPT_HINT_TEXT",
         269:"SPT_HINT_TEXTID",
         270:"SPT_HINT_TEXTID_ARG",
         271:"SPT_RELOGIN",
         272:"SPT_QUERY_LOGIN_QUEUE",
         273:"MAX_PACKETTYPE_BEFORE_LOGIN",
         274:"PT_LEAVE",
         275:"PT_GMCMD",
         276:"SPT_CERTIFYRESULT",
         277:"SPT_SNAPSHOT",
         278:"SPT_PLAYERSLOT",
         279:"SPT_CREATE_PLAYER_RESULT",
         280:"SPT_DELETE_PLAYER_RESULT",
         281:"SPT_JOIN_RIGHT",
         282:"SPT_JOIN_ERROR",
         283:"SPT_ERROR",
         284:"ST_EXP_INFO",
         285:"PT_GUEST_LOGIN",
         286:"ST_GUEST_LOGIN",
         287:"ST_PLAYER_TOO_MUCH",
         288:"ST_LOGIN_BAN",
         289:"SPT_FORBID_LOGIN",
         290:"ST_EXPLIMIT_UP",
         291:"PT_SWITCH_SVR",
         292:"ST_SWITCH_SVR",
         293:"PT_CONFIRM_SWITCH_SVR",
         294:"ST_SWITCH_FS",
         295:"PT_REFRESH_GSONLINE",
         296:"ST_REFRESH_GSONLINE",
         297:"ST_ENTER_FS",
         298:"ST_OTHER_ENTER_FS",
         299:"ST_FIGHTSVR_START",
         300:"ST_SWITCH_TO_GS",
         301:"ST_REENTER_ROOM",
         302:"PT_ENTER_FS",
         303:"ST_HUNTER_FS",
         304:"PT_ENTER_HUNTERFS",
         305:"ST_FRIEND_ONLINE_INFO",
         306:"SPT_FORBID_ENTERGS",
         307:"SPT_REINIT_CREATE",
         308:"PT_REINIT_PLAYER",
         309:"PT_SERVER_PLYAER_FULL",
         310:"ST_SERVER_PLYAER_FULL",
         311:"PT_NEW_PLAYER_REVIVE",
         312:"ST_NEW_PLAYER_REVIVE",
         313:"PT_GET_CONERT_STATE",
         314:"ST_GET_CONVERT_STATE",
         315:"PT_GET_CONVERT",
         316:"ST_GET_CONVERT",
         317:"ST_PK_EXP_INFO",
         512:"ST_GAMESTART",
         513:"ST_TEXT",
         514:"ST_TEXTID",
         515:"ST_TEXTID_ARG",
         516:"ST_MESSAGE",
         517:"ST_GUIDE_STEP",
         518:"PT_GUIDE_STEP",
         519:"ST_GUIDE_REWARD",
         520:"ST_SELECT_SVR",
         521:"PT_SELECT_SVR",
         522:"ST_RET_GAMESERKEY",
         523:"PT_ENTER_GAMESVR",
         524:"PT_GUIDE_REWARD",
         525:"LTC_GAMESVR_ONLINE",
         526:"LTC_GAMESVR_OFFLINE",
         527:"PT_COMMIT_PINGRESULT",
         528:"PT_GUIDE_SOUL_SELECT",
         529:"PT_CLIENT_ERROR",
         530:"ST_SYNC_COUNT",
         531:"ST_PREVENT_INDULGE",
         532:"PT_PREVENT_REGIST",
         533:"PT_LOADING",
         534:"ST_TEXT2",
         535:"PT_RECONN_GAMESVR",
         536:"PT_CMT_SYS_MARK",
         537:"PT_ENTER_GAMESVR_RECONN",
         538:"PT_FEATURES_OPEN",
         539:"ST_FEATURES_OPEN",
         540:"PT_COMMIT_PKPINGRESULT",
         541:"ST_HOST_MAP",
         542:"ST_TEXT_SPE",
         8970:"PT_RANDOM_PASS_DATA",
         8971:"ST_RANDOM_PASS_DATA",
         8972:"PT_RANDOM_PASS_SEARCH",
         8973:"ST_RANDOM_PASS_SEARCH",
         8828:"PT_GET_EMOJI_DATA",
         8829:"ST_GET_EMOJI_DATA",
         8830:"PT_SET_USING_EMOJI",
         8831:"ST_SET_USING_EMOJI",
         768:"ST_SCENE_START",
         769:"PT_PLAYER_MOVE",
         770:"PT_REQ_LEAVE_SCENE",
         771:"PT_REQ_TELEPORT",
         772:"PT_REQ_NPC_TELEPORT",
         773:"ST_PLAYER_ENTER_AOI",
         774:"ST_ENTER_SCENE",
         775:"ST_MONSTER_ENTER_AOI",
         776:"ST_ITEM_ENTER_AOI",
         777:"ST_AOI_PLAYER_LIST",
         778:"ST_RET_PLAYER_MOVE_ERROR",
         779:"ST_OBJ_MOVE",
         780:"ST_PLAYER_MOVE",
         781:"ST_MONSTER_MOVE",
         782:"ST_OBJ_LEAVE",
         783:"ST_PLAYER_LEAVE",
         784:"ST_MONSTER_LEAVE",
         785:"ST_RET_TELEPORT",
         786:"ST_RET_NPC_TELEPORT",
         787:"ST_NTF_NPC_TELEPORT",
         788:"ST_NTF_PRE_CLOSE_COPY_SCENE",
         789:"ST_NTF_CLOSE_COPY_SCENE",
         790:"ST_ALL_NPC",
         791:"ST_ALL_MONSTER",
         792:"ST_ALL_EXIT",
         793:"ST_NTF_TELEPORT",
         794:"ST_SCENE_PATH_MAP",
         795:"ST_FORCE_SYNC_POS",
         796:"PT_WORLD_MAP_SWITCH_CITY",
         797:"ST_NPC_ENTER_AOI",
         798:"ST_NPC_LEAVE_AOI",
         799:"ST_SCENEITEM_LIST",
         800:"ST_SCENEITEM_STATE",
         801:"ST_SCENEITEM_DROP",
         802:"ST_SCENEITEM_PICKUP",
         803:"ST_SCENEITEM_COUNT",
         804:"ST_BIO_SPAWN",
         805:"ST_BIO_INFO_LIST",
         806:"ST_ITEM_LEAVE_AOI",
         807:"ST_SYN_AI",
         808:"ST_ALL_MINE",
         809:"ST_MINE_LEAVE_AOI",
         810:"ST_DEBUG_MODE",
         811:"PT_REQ_TEL",
         812:"ST_RET_TEL",
         813:"ST_NEWSPAPER",
         814:"PT_NEWSPAPER",
         815:"PT_REQ_PLAYER_INFO",
         816:"ST_REQ_PLAYER_BASIC_INFO",
         817:"ST_REQ_PLAYER_SOUL_INFO",
         818:"ST_REQ_PLAYER_MEDAL_INFO",
         819:"ST_PLAYER_ENTER_AOI_EX",
         820:"ST_DEBUG_MONSTERMOVE",
         821:"ST_AI_DEBUG",
         822:"PT_REQ_HERO_TOKEN",
         823:"ST_REQ_HERO_TOKEN",
         824:"PT_RECIEVE_HERO_TOKEN",
         825:"ST_RECIEVE_HERO_TOKEN",
         826:"PT_GET_PK_SCORE_RANK",
         827:"ST_GET_PK_SCORE_RANK",
         828:"PT_SJNEWS_OPEN",
         829:"PT_SJNEWS_OPEN_TIME",
         830:"ST_SJNEWS_OPEN_TIME",
         831:"ST_MON_SURVIAL",
         832:"ST_REWARD_SURVIVE_PASS",
         833:"ST_CHAT_HOST",
         834:"PT_PARKOUR",
         835:"ST_PARKOUR",
         836:"ST_ADD_SCENEITEM",
         837:"ST_SYN_SOULBALL_SKIN",
         838:"ST_OBJ_SHIFT_MOVE",
         839:"ST_HELP_WAR_COUNT",
         1331:"PT_MONSTER_MOVE",
         1332:"PT_MONSTER_CAST_SKILL",
         1333:"ST_LEARN_TEMP_SKILL_LIST",
         1334:"ST_LEARN_TEMP_SKILL_CD",
         1335:"PT_SKILL_EVENT_TO_CD",
         1336:"ST_PASS_RANDOM_BUFF",
         1337:"PT_PASS_RANDOM_BUFF_SELECT",
         1338:"ST_PASS_RANDOM_BUFF_SELECT",
         1339:"PT_DELAY_BUFF",
         1340:"ST_BUFF_CHANGE",
         1341:"ST_PASS_RANDOM_SKILL",
         1342:"PT_PASS_RANDOM_SKILL_SELECT",
         1343:"ST_PASS_RANDOM_SKILL_SELECT",
         1344:"ST_SCENE_DELAY_TIME",
         1345:"PT_CHANGE_SOUL_BUFF",
         1346:"PT_ADD_BUFF_SKILL_CD",
         1347:"ST_DEATH_FAKE_RELIVE",
         1348:"PT_SET_FLYITEM_APPEAR",
         1024:"PT_GET_ITEM_BAG",
         1025:"PT_SWAP_ITEM",
         1026:"PT_DELETE_ITEM",
         1027:"PT_PICKUP_ITEM",
         1028:"PT_ADJUST_ITEM",
         1029:"PT_EQUIP_ITEM",
         1030:"PT_UNEQUIP_ITEM",
         1031:"PT_USE_ITEM",
         1032:"PT_SPLIT_ITEM",
         1033:"ST_ITEM_BAG",
         1034:"ST_SWAP_ITEM",
         1035:"ST_DELETE_ITEM",
         1036:"ST_CREATE_ITEM",
         1037:"ST_EQUIP_ITEM",
         1038:"ST_UNEQUIP_ITEM",
         1039:"ST_SET_ITEM",
         1040:"ST_BAG_VALID",
         1041:"ST_ITEM_BIND",
         1042:"PT_ITEMS_SHOW",
         1043:"PT_BUY_NPC_ITEM",
         1044:"ST_BUY_NPC",
         1045:"PT_BUYBACK_NPC_ITEM",
         1046:"PT_LOCK_ITEM",
         1047:"ST_LOCK_ITEM",
         1048:"PT_UNLOCK_ITEM",
         1049:"ST_UNLOCK_ITEM",
         1050:"ST_ITEM_CD",
         1051:"PT_TEXTMSG_ITEMS",
         1052:"PT_EXTEND_ADD_EXP",
         1053:"ST_EXTEND_ADD_EXP",
         1054:"PT_UPDATE_ORBMENT_BAG",
         1055:"ST_UPDATE_ORBMENT_BAG",
         1056:"PT_UPDATE_ORBMENT_REWARD",
         1057:"ST_UPDATE_ORBMENT_REWARD",
         1058:"PT_UPDATE_ORBMENT_SYNTH",
         1059:"ST_UPDATE_ORBMENT_SYNTH",
         1060:"ST_USE_ITEM",
         1061:"PT_EXTEND_BAG_INFO",
         1062:"ST_EXTEND_BAG_INFO",
         1063:"PT_EXTEND_BAG_UPGRADE",
         1064:"ST_EXTEND_BAG_UPGRADE",
         1065:"PT_EXTEND_BAG_TIME",
         1066:"ST_EXTEND_BAG_TIME",
         1067:"PT_RAW_BAG_INFO",
         1068:"ST_RAW_BAG_INFO",
         1069:"ST_RAW_BAG_ITEM_CHANGE",
         1070:"ST_RAW_BAG_ITEM_NUM_CHANGE",
         1071:"PT_HANDBOOK_SOUL_DATA",
         1072:"ST_HANDBOOK_SOUL_DATA",
         1073:"PT_HANDBOOK_SHOW_DATA",
         1074:"ST_HANDBOOK_SHOW_DATA",
         1075:"PT_HANDBOOK_PASS_DATA",
         1076:"ST_HANDBOOK_PASS_DATA",
         1077:"PT_ADD_SOULBALL2HANDBOOK",
         1078:"ST_ADD_SOULBALL2HANDBOOK",
         1079:"PT_ADD_SOULBALL2SHOW",
         1080:"ST_ADD_SOULBALL2SHOW",
         1081:"PT_HANDBOOK_PASS_REWARD",
         1082:"ST_HANDBOOK_PASS_REWARD",
         1083:"PT_HANDBOOK_SOUL_REWARD",
         1084:"ST_HANDBOOK_SOUL_REWARD",
         1085:"PT_HANDBOOK_SHOW_INFO_REQ",
         1086:"ST_HANDBOOK_SHOW_INFO_RES",
         1087:"ST_HANDBOOK_SOUL_CHANGED",
         1088:"ST_HANDBOOK_SHOW_CHANGED",
         1089:"ST_HANDBOOK_SOUL_TASK_CHANGED",
         1090:"ST_HANDBOOK_PASS_CHANGED",
         1091:"PT_RAW_BAG_BY_ITEM_ID",
         1092:"ST_RAW_BAG_BY_ITEM_ID",
         1093:"PT_ITEM_BAG",
         1094:"PT_MODIF_SOULBALL_QUALITY",
         1095:"ST_MODIF_SOULBALL_QUALITY",
         1096:"PT_UPDATE_AWAKE_BAG",
         1097:"ST_UPDATE_AWAKE_BAG",
         1098:"PT_SYNTH_AWAKE_BALL",
         1099:"ST_SYNTH_AWAKE_BALL",
         1100:"PT_SOUL_SET_AWAKE_BALL",
         1101:"ST_SOUL_SET_AWAKE_BALL",
         1102:"ST_SOUL_AWAKE_INFO",
         1103:"PT_PICKUP_AWAKE_ITEM",
         1104:"ST_PICKUP_AWAKE_ITEM",
         1105:"PT_SOUL_WEAPON_AWAKE",
         1106:"ST_SOUL_WEAPON_AWAKE",
         1107:"PT_SOUL_UP_AWAKE_LEVEL",
         1108:"ST_SOUL_UP_AWAKE_LEVEL",
         1109:"PT_SOUL_FRAG_SYNTH",
         1110:"ST_SOUL_FRAG_SYNTH",
         1111:"PT_SPIRIT_BAG",
         1112:"ST_SPIRIT_BAG",
         1113:"PT_SPIRIT_BAG_ADJUST",
         1114:"ST_SPIRIT_BAG_ADJUST",
         1115:"ST_SPIRIT_BAG_SET",
         1116:"PT_SPIRIT_EQUIP",
         1117:"ST_SPIRIT_EQUIP",
         1118:"PT_SPIRIT_MERGE",
         1119:"ST_SPIRIT_MERGE",
         1120:"PT_SPIRIT_UNEQUIP",
         1121:"ST_SPIRIT_UNEQUIP",
         1122:"PT_SPIRIT_SYNTH",
         1123:"ST_SPIRIT_SYNTH",
         1124:"PT_SPIRIT_SEEK",
         1125:"ST_SPIRIT_SEEK",
         1126:"PT_PLAYER_SPIRIT_DATA",
         1127:"ST_PLAYER_SPIRIT_DATA",
         1128:"PT_SPIRIT_CATCH_DATA",
         1129:"ST_SPIRIT_CATCH_DATA",
         1130:"PT_SPIRIT_CATCH_ENTER",
         1131:"ST_SPIRIT_CATCH_ENTER",
         1132:"PT_SPIRIT_CATCH",
         1133:"ST_SPIRIT_CATCH",
         1134:"PT_SPIRIT_BUY_CATCH_RES",
         1135:"ST_SPIRIT_BUY_CATCH_RES",
         1136:"PT_SPIRIT_APPRAISAL",
         1137:"ST_SPIRIT_APPRAISAL",
         1138:"PT_SPIRIT_EQUIP_SWAP",
         1139:"ST_SPIRIT_EQUIP_SWAP",
         1140:"PT_SPIRIT_DISCARD",
         1141:"ST_SPIRIT_DISCARD",
         1142:"PT_SPIRIT_DECOMPOSE",
         1143:"ST_SPIRIT_DECOMPOSE",
         1144:"PT_SPIRIT_BAG_SWAP",
         1145:"ST_SPIRIT_BAG_SWAP",
         1146:"PT_ITEM_EXCHANGE",
         1147:"ST_ITEM_EXCHANGE",
         1148:"PT_SOUL_TRANSFER",
         1149:"ST_SOUL_TRANSFER",
         1220:"PT_NEW_SOUL_TRANSFER",
         1221:"ST_NEW_SOUL_TRANSFER",
         1150:"PT_SPIRIT_COMPENSATE_DATA",
         1151:"ST_SPIRIT_COMPENSATE_DATA",
         1152:"PT_SPIRIT_COMPENSATE_GET",
         1153:"ST_SPIRIT_COMPENSATE_GET",
         1170:"PT_UPDATE_BEAST_BAG",
         1171:"ST_UPDATE_BEAST_BAG",
         1172:"PT_EQUIP_SOUL_BEAST",
         1173:"ST_EQUIP_SOUL_BEAST",
         1180:"PT_BEAST_BAG_ADJUST",
         1181:"ST_BEAST_BAG_ALL_DATA",
         1182:"PT_BEAST_BAG_ABANDON",
         1183:"ST_BEAST_BAG_ABANDON",
         1184:"PT_BEAST_GIVE_DATA",
         1185:"ST_BEAST_GIVE_DATA",
         1186:"PT_BEAST_GIVE_REWARD",
         1187:"ST_BEAST_GIVE_REWARD",
         1188:"PT_BEAST_QUALIFICATION_UP",
         1189:"ST_BEAST_QUALIFICATION_UP",
         1190:"PT_BEAST_SET_CUR_SLOT",
         1191:"ST_BEAST_SET_CUR_SLOT",
         1212:"PT_BEAST_SELECT_ABILITY",
         1213:"ST_BEAST_SELECT_ABILITY",
         1222:"PT_BEAST_ITEM_EXCHANGE",
         1223:"ST_BEAST_ITEM_EXCHANGE",
         1280:"ST_FIGHT_START",
         1281:"ST_SET_VAL",
         1282:"PT_CAST_SKILL",
         1283:"ST_CAST_SKILL",
         1284:"ST_DAM_RESULT",
         1285:"ST_LEVEL_UP",
         1286:"ST_OTHER_LEVEL_UP",
         1287:"ST_LEARN_SKILL_LIST",
         1288:"ST_SOUL_LEARN_SKILL",
         1289:"PT_REQ_LEARN_SKILL",
         1290:"ST_RET_LEARN_SKILL",
         1291:"PT_REQ_SKILL_LIST",
         1292:"ST_SET_NVAL",
         1293:"PT_CHANGE_QUICKSETTING",
         1294:"ST_CHANGE_QUICKSETTING",
         1295:"PT_REQ_OBJ_BUFF_LIST",
         1296:"ST_OBJ_BUFF_LIST",
         1297:"ST_ADD_BUFF",
         1298:"ST_OBJ_ADD_BUFF",
         1299:"ST_OBJ_REM_BUFF",
         1300:"PT_RELIVE",
         1301:"ST_RELIVE",
         1302:"ST_ADD_DROP_ITEM",
         1303:"ST_REMOVE_DROP_ITEM",
         1304:"PT_ATTACK_FLYITEM",
         1305:"ST_THROW_FLYITEM_WIN",
         1306:"ST_ATTACK_FLYITEM",
         1307:"ST_FLYITEM_DISAPPER",
         1308:"ST_BUFF_ALL_TO_ME",
         1309:"ST_BUFF_NEW_TO_ME",
         1310:"ST_OBJ_DIS_BUFF",
         1311:"ST_BUFF_ME_TO_ME",
         1312:"ST_NEW_ATTR",
         1313:"ST_PLAYER_DIE",
         1314:"ST_PLAYER_REVIVE",
         1315:"PT_GET_QUICKSETTING",
         1316:"ST_THROW_SUB_FLYITEM_WIN",
         1317:"ST_SPAWN_MONSTERS",
         1318:"PT_SKILL_CAST_FAIL",
         1319:"ST_SKILL_CAST_FAIL",
         1320:"PT_SKILL_RELEASE_TIME",
         1321:"PT_PLUG_IN_ADD_BUFF",
         1322:"ST_PLUG_IN_ADD_BUFF",
         1323:"ST_SERVER_CALL_USE_SKILL",
         1324:"PT_BUFF_SINGNAL",
         1325:"ST_ADD_CD_REDUCE",
         1326:"ST_TEST_HIT",
         1327:"PT_TEST_HIT_RES",
         1328:"ST_APPEAR_ACT",
         1329:"ST_SET_BDATA",
         1330:"ST_ADD_SKILL_CD_TIME",
         1536:"ST_QUEST_START",
         1537:"ST_QUEST_LIST",
         1538:"PT_NPC_QUESTS",
         1539:"ST_NPC_QUESTS",
         1540:"PT_QUEST_INFO",
         1541:"ST_QUEST_INFO",
         1542:"PT_ACCEPT_QUEST",
         1543:"ST_ACCEPT_QUEST",
         1544:"ST_QUEST_REFRESH",
         1545:"PT_CANCEL_QUEST",
         1546:"ST_CANCEL_QUEST",
         1547:"PT_COMPLETE_QUEST",
         1548:"ST_COMPLETE_QUEST",
         1549:"ST_QUEST_COMPLETE",
         1550:"ST_FOLLOWQUEST_RESET",
         1551:"ST_RESHOW_QUEST",
         1552:"PT_FAIL_QUEST",
         1553:"PT_QUEST_LIST",
         1554:"ST_SURVEY_STATE",
         1555:"PT_COMMIT_SURVEY",
         1556:"PT_OPEN_SURVEY",
         1557:"ST_NTF_DRUM",
         1558:"PT_DRUM",
         1559:"ST_DRUM",
         1560:"PT_DRUM_LIST",
         1561:"ST_DRUM_LIST",
         1562:"PT_GET_DRUM_REWARD",
         1563:"ST_GET_DRUM_REWARD",
         1564:"PT_CLOSE_DRUM",
         1565:"ST_NOTIFY_TASK_FINISH",
         1566:"ST_NOTIFY_TASK_NEW",
         1567:"ST_TASK_LIST",
         1568:"PT_ACCEPT_TASK",
         1569:"PT_COMMIT_TASK",
         1570:"PT_TASK_LIST",
         1571:"ST_MISSION_LIST",
         1572:"PT_COMMIT_MISSION",
         1573:"ST_COMMIT_MISSION",
         1584:"PT_NEW_PLAYER_SAVE",
         1585:"ST_NEW_PLAYER_SAVE",
         1586:"PT_GET_ONLINE_MIN_REWARD",
         1587:"ST_GET_ONLINE_MIN_REWARD",
         1588:"PT_NEW_PLAYER_SIGN",
         1589:"ST_NEW_PLAYER_SIGN",
         1590:"PT_GET_STAR_NIGHT_DANCE_DATA",
         1591:"ST_GET_STAR_NIGHT_DANCE_DATA",
         1592:"PT_MATCH_STAR_NIGHT_DANCE",
         1593:"ST_MATCH_STAR_NIGHT_DANCE",
         1594:"PT_GET_CHARGE_REWARD",
         1595:"ST_GET_CHARGE_REWARD",
         1596:"PT_GET_STAR_NIGHT_BIG_REWARD",
         1597:"ST_GET_STAR_NIGHT_BIG_REWARD",
         1598:"PT_GET_WEEKEND_BENEFITS_DATA",
         1599:"ST_GET_WEEKEND_BENEFITS_DATA",
         1600:"PT_GET_WEEKEND_CHALLENGE_REWARD",
         1601:"ST_GET_WEEKEND_CHALLENGE_REWARD",
         1602:"PT_GET_WEEKEND_BENEFITS_SIGN",
         1603:"ST_GET_WEEKEND_BENEFITS_SIGN",
         1604:"PT_WEEKEND_BENEFITS_LIMIT_BUY",
         1605:"ST_WEEKEND_BENEFITS_LIMIT_BUY",
         1606:"PT_STAR_NIGHT_DANCE_SUPPORT",
         1607:"ST_STAR_NIGHT_DANCE_SUPPORT",
         1608:"PT_GET_ORBMENT_CASTING_DATA",
         1609:"ST_GET_ORBMENT_CASTING_DATA",
         1610:"PT_ORBMENT_CASTING_OPEN_CRYSTAL",
         1611:"ST_ORBMENT_CASTING_OPEN_CRYSTAL",
         1612:"PT_ORBMENT_CASTING_GET_REWARD",
         1613:"ST_ORBMENT_CASTING_GET_REWARD",
         1622:"PT_NEW_PLAYER_REWARD",
         1623:"ST_NEW_PLAYER_REWARD",
         1624:"PT_NEW_PLAYER_LOTTERY",
         1625:"ST_NEW_PLAYER_LOTTERY",
         1626:"PT_NEW_PLAYER_LV_REWARD",
         1627:"ST_NEW_PLAYER_LV_REWARD",
         1628:"PT_NEW_PLAYER_TASK_REWARD",
         1629:"ST_NEW_PLAYER_TASK_REWARD",
         9209:"PT_MISSION_CHECK_BRANCH_LINE",
         9210:"PT_GET_CHARGE_RED_PACKET_DATA",
         9211:"ST_GET_CHARGE_RED_PACKET_DATA",
         9212:"PT_GET_CHARGE_RED_PACKET_MY_LIST",
         9213:"ST_GET_CHARGE_RED_PACKET_MY_LIST",
         9214:"PT_GET_CHARGE_RED_PACKET",
         9215:"ST_GET_CHARGE_RED_PACKET",
         9216:"ST_NOTICE_CHARGE_RED_PACKET_NEW",
         9217:"PT_GET_CHARGE_RED_PACKET_RANK",
         9218:"ST_GET_CHARGE_RED_PACKET_RANK",
         1574:"PT_MISSION_LIST",
         1575:"ST_OPEN_FUNCTION",
         1576:"PT_OPEN_PANEL",
         1577:"PT_GP_SURVEY",
         1578:"ST_GP_SURVEY",
         1579:"PT_MISSION_LINE_FINISH_LIST",
         1580:"ST_MISSION_LINE_FINISH_LIST",
         1581:"ST_MISSION_LINE_FINISH",
         1582:"PT_LOCK_SOUL_LEVEL",
         1583:"ST_LOCK_SOUL_LEVEL",
         1630:"PT_SKILL_SLOT_ENCHANCE_WISH_DATA",
         1631:"ST_SKILL_SLOT_ENCHANCE_WISH_DATA",
         1632:"PT_SKILL_SLOT_ENCHANCE_WISH_SET",
         1633:"ST_SKILL_SLOT_ENCHANCE_WISH_SET",
         1792:"PT_COLLECT_ITEM",
         1793:"ST_COLLECT_ITEM",
         1794:"ST_MINE_ENTER_AOI",
         1795:"PT_START_COLLECT",
         1796:"ST_START_COLLECT",
         1797:"PT_COMMIT_COLLECT",
         1798:"ST_COMMIT_COLLECT",
         1799:"ST_UPDATE_MINE",
         1800:"PT_CANCEL_COLLECT",
         1801:"ST_ONLINE_REWARD_STATE",
         1802:"PT_GET_ONLINE_REWARD",
         1803:"ST_GET_ONLINE_REWARD",
         1804:"PT_BIRD_OPENAT",
         1805:"ST_BIRD_OPENAT",
         1806:"PT_HIT_BIRD",
         1807:"ST_HIT_BIRD",
         1808:"PT_GET_BIRD_RESULT",
         1809:"ST_GET_BIRD_RESULT",
         1810:"PT_BIRD_LIST",
         1811:"ST_BIRD_LIST",
         1812:"PT_BIRD_EXCHANGE",
         1813:"ST_BIRD_EXCHANGE",
         1814:"PT_GET_FREEGP_STATE",
         1815:"ST_GET_FREEGP_STATE",
         1816:"ST_FREEGP_PROGRESS",
         1817:"ST_FREEGP_FINISH",
         1818:"PT_CHEST_DATA",
         1819:"ST_CHEST_DATA",
         1820:"PT_CHEST_LOTTERY",
         1821:"ST_CHEST_LOTTERY",
         1822:"PT_CHEST_PACKS",
         1823:"ST_CHEST_PACKS",
         1824:"PT_LOTTERY",
         1825:"ST_LOTTERY",
         1826:"PT_LOTTERY_STATE",
         1827:"ST_LOTTERY_STATE",
         1828:"PT_LOTTERY_EXCHANGE",
         1829:"ST_LOTTERY_EXCHANGE",
         1830:"PT_DAILY_ONLINE_TIME",
         1831:"ST_DAILY_ONLINE_TIME",
         1832:"PT_BARRACK_TRAIN_DATA",
         1833:"ST_BARRACK_TRAIN_DATA",
         1834:"PT_BARRACK_TRAIN_SOUL",
         1835:"ST_BARRACK_TRAIN_SOUL",
         1836:"PT_BARRACK_TRAIN_FINISH",
         1837:"ST_BARRACK_TRAIN_FINISH",
         1838:"PT_BARRACK_TRAIN_SPEED_UP",
         1839:"ST_BARRACK_TRAIN_SPEED_UP",
         1840:"PT_SOULBALL_TRAIN_LOCK_CHECK",
         1841:"PT_SOUL_TREASURE_DATA",
         1842:"ST_SOUL_TREASURE_DATA",
         1843:"PT_SOUL_TREASURE_SEARCH",
         1844:"ST_SOUL_TREASURE_SEARCH",
         1845:"PT_SOUL_TREASURE_OUT",
         1846:"ST_SOUL_TREASURE_OUT",
         1847:"PT_SOUL_TREASURE_SET_USEFUL",
         1848:"ST_SOUL_TREASURE_SET_USEFUL",
         1849:"PT_SOUL_TREASURE_LOGIN",
         1850:"ST_SOUL_TREASURE_LOGIN",
         1851:"PT_SOUL_TREASURE_SMELT",
         1852:"ST_SOUL_TREASURE_SMELT",
         1853:"PT_OLD_BARRACK_REWARD",
         1854:"ST_OLD_BARRACK_REWARD",
         1855:"ST_OLD_BARRACK_DATA",
         1856:"PT_SOUL_TREASURE_MAKE_GOD",
         1857:"ST_SOUL_TREASURE_MAKE_GOD",
         2048:"PT_NPC_DIALOG",
         2049:"ST_NPC_DIALOG",
         2304:"PT_PRIVATE_CHAT_BY_NAME",
         2305:"PT_PRIVATE_CHAT_BY_ID",
         2306:"ST_GOT_PRIVATE_CHAT",
         2307:"PT_SEND_PRIVATE_MSG",
         2308:"ST_GOT_PRIVATE_MSG",
         2309:"PT_CHAT",
         2310:"ST_CHAT",
         2311:"ST_NOTICE_CHAT_ERR",
         2312:"ST_CHAT_TOKEN",
         2313:"PT_VERIFY_PLAYER",
         2314:"ST_VERIFY_PLAYER",
         2315:"ST_UP_SOUNA_NUM",
         2316:"ST_TEXTITEMS",
         2317:"PT_BARRACKS_GROUP",
         2318:"PT_VERIFY_PLAYER_RECONN",
         2319:"ST_ANNIVERSARY_BLESSING_BROADCAST",
         2320:"PT_SPORTS_BROADCAST",
         2321:"PT_SPORTS_BROADCAST_DATA",
         2322:"ST_SPORTS_BROADCAST_DATA",
         2323:"PT_SPORTS_NATION_MEMBER_COUNT",
         2324:"ST_SPORTS_NATION_MEMBER_COUNT",
         2325:"PT_SPORTS_BLESSING",
         2326:"ST_SPORTS_BLESSING",
         2327:"PT_SPORTS_SOUL_VOTE",
         2328:"ST_SPORTS_SOUL_VOTE",
         2329:"PT_SPORTS_SOUL_VOTE_DATA",
         2330:"ST_SPORTS_SOUL_VOTE_DATA",
         2331:"PT_BAN_CHAT_DATA",
         2332:"ST_BAN_CHAT_DATA",
         2816:"PT_SEND_MAIL",
         2817:"PT_GET_MAIL_LIST",
         2818:"PT_GET_MAIL_INFO",
         2819:"PT_DELETE_MAIL",
         2831:"PT_GET_MAIL_ITEM_LIST",
         2820:"PT_MARK_READ",
         2821:"PT_LOCK_MAIL",
         2822:"PT_GET_MAIL_ITEM",
         2823:"ST_SEND_MAIL",
         2824:"ST_MAIL_LIST",
         2825:"ST_MAIL_INFO",
         2826:"ST_DELETE_MAIL",
         2827:"ST_UPDATE_MAIL_LOCK",
         2828:"ST_MARK_READED_LIST",
         2829:"ST_MAIL_ITEM",
         2830:"ST_NOTIFY_NEW_MAIL",
         3072:"PT_TEAM_RECRUIT_GET_INFO",
         3073:"ST_TEAM_RECRUIT_GET_INFO",
         3074:"PT_TEAM_RECRUIT_JOIN",
         3075:"PT_TEAM_RECRUIT_QUICK_JOIN",
         3076:"PT_TEAM_RECRUIT_DELETE",
         3077:"PT_TEAM_RECRUIT_ADD",
         3078:"ST_TEAM_RECRUIT_ADD",
         3079:"ST_TEAM_RECRUIT_CHANGE_NUM",
         3080:"ST_TEAM_RECRUIT_ADD_ONE",
         3081:"ST_TEAM_RECRUIT_DELETE_ONE",
         3082:"PT_TEAM_RECRUIT_DEL_LISTENER",
         3083:"ST_TEAM_RECRUIT_CHANGE_JOIN",
         3084:"GTC_TEAM_RECRUIT_BROCAST",
         3085:"GTC_PLAYER_CHANGE_NATION",
         3086:"GTC_GROUP_CHAT_OPEN",
         3328:"PT_GET_FRIEND_LIST",
         3329:"ST_GET_FRIEND_LIST",
         3330:"ST_GET_ONLINE_FRIEND_LIST",
         3331:"PT_ADD_FRIEND_REQ",
         3332:"ST_GOT_ADD_FRIEND_REQ",
         3333:"ST_ADD_FRIEND_RESP",
         3334:"PT_RESP_ADD_FRIEND",
         3335:"PT_DELETE_RELATIONSHIP",
         3336:"ST_DELETE_RELATIONSHIP",
         3337:"ST_MODIFY_FRIEND_LEVEL",
         3338:"ST_MODIFY_RELATIONSHIP_LEVEL",
         3339:"PT_MODIFY_FRIEND_GROUP",
         3340:"ST_MODIFY_FRIEND_GROUP",
         3341:"PT_ADD_BLACKLIST",
         3342:"ST_ADD_BLACKLIST",
         3343:"ST_ADD_ENEMY",
         3344:"ST_ADD_RECENT",
         3345:"PT_ADD_GROUP",
         3346:"ST_ADD_GROUP",
         3347:"PT_MODIFY_GROUP",
         3348:"ST_MODIFY_GROUP",
         3349:"PT_DELETE_GROUP",
         3350:"ST_DELETE_GROUP",
         3351:"PT_GET_FRIENDS_STATUS",
         3352:"ST_GET_FRIENDS_STATUS",
         3353:"PT_ADD_AUTOREPLY",
         3354:"ST_ADD_AUTOREPLY",
         3355:"ST_REMIND_FRIEND",
         3356:"PT_SEARCH_FRIEND",
         3357:"ST_SEARCH_FRIEND",
         3358:"ST_FRIEND_ONLINE",
         3359:"ST_FRIEND_OFFLINE",
         3360:"ST_FRIEND_VIP_CHANGE",
         3361:"PT_RELAY_TORCH_REQ",
         3362:"ST_RELAY_TORCH_REQ",
         3363:"PT_RELAY_TORCH_RESP",
         3364:"ST_RELAY_TORCH_RESP",
         3365:"PT_LINGQU",
         3366:"ST_LINGQU",
         3367:"ST_FRIEND_TOR_CHANGE",
         3368:"ST_FRIEND_LIST_READY",
         3369:"PT_SEND_RELAY_REQ",
         3370:"ST_SEND_RELAY_REQ",
         3371:"PT_GET_SELF_INFO",
         3372:"ST_GET_SELF_INFO",
         3373:"PT_GET_RELAY_REWARD",
         3374:"ST_GET_RELAY_REWARD",
         3375:"ST_INVITE_REWARD",
         3376:"PT_INVITE_REWARD",
         3377:"PT_GET_INVITE_REWARD",
         3378:"ST_GET_INVITE_REWARD",
         3379:"PT_PLAYER_REGISTER",
         3380:"ST_PLAYER_REGISTER",
         3381:"ST_FINISH_GUIDE",
         3382:"ST_SOUL_LEVEL_UP",
         3383:"WTG_UPDATE_INVITER",
         3384:"GTW_UPDATE_INVITER",
         3385:"WTG_UPDATE_INVITER_FLAGS",
         3386:"GTW_UPDATE_INVITER_FLAGS",
         3387:"GTD_ADD_FRIEND_OFFLINE",
         3388:"DTG_ADD_FRIEND_OFFLINE",
         3389:"ST_NEWPLAYER_REWARD",
         3390:"PT_NEWPLAYER_REWARD",
         3391:"ST_INFO_NEW_INVITEE",
         3392:"PT_INVITE_ROOM",
         3393:"ST_INVITE_ROOM",
         2333:"ST_INVITE_ROOM_INFO",
         3394:"PT_INVITE_ROOM_RESULT",
         3395:"ST_INVITE_ROOM_RESULT",
         3396:"WTG_NOTIFY_GAME_ONE_CARD_INFO",
         3397:"PT_ROOM_INVITE_LIST",
         3398:"ST_ROOM_INVITE_LIST",
         3399:"GTW_SPORTS_UPDATE_TO_CENTER",
         3400:"WTG_SPORTS_UPDATE_TO_GAME",
         3401:"GTW_ITEMMNG_SOUL_STAT",
         3402:"PT_DELETE_RELATIONSHIP_BAD_NAME",
         3403:"ST_DELETE_RELATIONSHIP_BAD_NAME",
         3840:"PT_MALL_BUY_ITEM",
         3841:"ST_MALL_BUY_ITEM",
         3842:"PT_MALL_ITEM_RANK",
         3843:"ST_MALL_ITEM_RANK",
         3844:"PT_MALL_OPEN",
         3845:"PT_MALL_LABEL_CLICK",
         3846:"PT_MALL_CHARGE_CLICK",
         3847:"PT_MALL_BUY_USE_ITEM",
         3848:"PT_MALL_BUY_MULTIPLE_ITEM",
         3849:"ST_MALL_BUY_MULTIPLE_ITEM",
         3850:"PT_UPDATE_BUTTON_CLICK",
         3851:"PT_MALL_SPECIAL_DATA",
         3852:"ST_MALL_SPECIAL_DATA",
         3854:"PT_MALL_COUNT_DATA",
         3855:"ST_MALL_COUNT_DATA",
         4352:"PT_GET_ACHIEVE_LIST",
         4353:"ST_ACHIEVE_LIST",
         4354:"ST_NOTIFY_ACHIEVE_FINISH",
         4355:"ST_NOTIFY_ACHIEVE_PROGRESS",
         4356:"PT_GET_ACHIEVE_REWARD",
         4357:"ST_NOTIFY_ACHIEVE_REWARD_INFO",
         4358:"PT_GET_REWARDED_ACHIEVE_LEVEL_LIST",
         4359:"ST_REWARDED_ACHIEVE_LEVEL_LIST",
         4360:"PT_GET_ACHIEVE_LEVEL_REWARD",
         4361:"ST_NOTIFY_ACHIEVE_LEVEL_REWARD_INFO",
         4362:"PT_MEDAL_LIST",
         4363:"ST_MEDAL_LIST",
         4364:"PT_GET_ACHIEVE_PASS_REMAINING",
         4365:"ST_ACHIEVE_PASS_REMAINING",
         4366:"ST_NOTIFY_ACHIEVE_PASS_REMAINING",
         4367:"ST_NOTIFY_ACHIEVE_PASS_OPEN",
         4368:"PT_GET_ACHIEVE_DEGREE",
         4369:"ST_ACHIEVE_DEGREE",
         4370:"ST_NOTIFY_ACHIEVE_DEGREE_FINISH",
         4371:"ST_NOTIFY_ACHIEVE_DEGREE_PROGRESS",
         4372:"PT_GET_ACHIEVE_DEGREE_REWARD",
         4373:"ST_NOTIFY_ACHIEVE_DEGREE_REWARD_INFO",
         4374:"ST_NOTIFY_NEW_MEDAL",
         4375:"ST_ACHIEVE_DEGREE_CHANGED",
         4608:"PT_RANK_PLAYER_INFO",
         4609:"ST_RANK_PLAYER_INFO",
         4610:"PT_RANK_ITEM_INFO",
         4611:"ST_RANK_ITEM_INFO",
         4612:"PT_RANK_SINGLE_PLAYER",
         4613:"ST_RANK_SINGLE_PLAYER",
         4614:"PT_RANK_PASSTOWER_INFO",
         4615:"ST_RANK_PASSTOWER_INFO",
         4616:"PT_RANK_HERO_CAMP_INFO",
         4617:"ST_RANK_HERO_CAMP_INFO",
         4618:"PT_RANK_PLAYER_SCORE_INFO",
         4619:"ST_RANK_PLAYER_SCORE_INFO",
         4620:"PT_RANK_WIN_COUNT_INFO",
         4621:"ST_RANK_WIN_COUNT_INFO",
         4622:"PT_RANK_PK_COUNT_INFO",
         4623:"ST_RANK_PK_COUNT_INFO",
         5376:"PT_GET_PASSLIST",
         5377:"ST_PASSLIST",
         5378:"PT_ENTER_PASS",
         5379:"ST_ENTER_PASS",
         5380:"PT_NEXT_SCENE",
         5381:"PT_SREVIVE_PASS",
         5382:"PT_PASS_SOS",
         5383:"ST_PASS_SOS",
         5384:"PT_AGREE_PASSSOS",
         5385:"ST_AGREE_PASSSOS",
         5386:"ST_REMOVE_SOS_PANEL",
         5387:"ST_PASS_RESULT",
         5388:"PT_PASS_REWARD",
         5389:"ST_PASS_REWARD",
         5390:"PT_VIPPASS_REWARD",
         5391:"ST_VIPPASS_REWARD",
         5392:"PT_LEAVE_PASS",
         5393:"ST_LEAVE_PASS",
         5394:"ST_SDEATH_PASS",
         5395:"ST_INIT_PASSDATA",
         5396:"ST_OTHER_REWARD",
         5397:"ST_KILL_COUNT",
         5398:"PT_GET_PASSREWARD",
         5399:"ST_MEMBER_LEAVE",
         5400:"PT_BUY_GAMEPOINT",
         5401:"ST_UPDATE_GAMEPOINT",
         5402:"ST_BUY_GAMEPOINT",
         5403:"PT_GET_HITNUM",
         5404:"ST_GET_HITNUM",
         5405:"ST_PASS_REWARDERR",
         5406:"ST_INFORM_MEMBER_DEAD",
         5407:"PT_VIP_REVIVE",
         5408:"PT_PASS_STATE",
         5409:"ST_PASS_STATE",
         5410:"PT_RESEL_PASS",
         5411:"ST_UPRESEL_PASS",
         5412:"ST_INIT_TOWERPASSDATA",
         5413:"ST_UPDATA_TOWERPASSDATA",
         5414:"ST_PASS_TOWER_SUCESS",
         5415:"PT_PASS_TOWER_REQUEST_REWARD",
         5416:"ST_PASS_TOWER_REQUEST_REWARD",
         5417:"PT_SWITCH_GHOST",
         5418:"ST_SWITCH_GHOST",
         5419:"PT_ENTER_HUNTER",
         5420:"ST_ENTER_HUNTER",
         5421:"PT_GET_HUNTER_RES",
         5422:"ST_GET_HUNTER_RES",
         5423:"PT_SEL_SOUL_INPASS",
         5424:"ST_SEL_SOUL_INPASS",
         5425:"PT_SEL_HUNTER",
         5426:"ST_SEL_HUNTER",
         5427:"PT_ENTER_CROSS",
         5428:"PT_CATCH_SOUL",
         5429:"ST_CATCH_SOUL",
         5430:"ST_PASS_SUBPASS_SUCCESS",
         5431:"PT_GET_CATCH_SOULLIST",
         5432:"ST_GET_CATCH_SOULLIST",
         5433:"ST_TIMEOUT_TEL_TO_NEXT_SCENE",
         5434:"ST_PASS_CROSS_RESULT",
         5435:"PT_REQUEST_CROSS_REWARD",
         5436:"ST_REQUEST_CROSS_REWARD",
         5437:"PT_SEL_SOUL_CATCH",
         5438:"ST_SEL_SOUL_CATCH",
         5439:"PT_BUY_WINE",
         5440:"ST_BUY_WINE",
         5441:"PT_CROSS_SCORE",
         5442:"ST_CROSS_SCORE",
         5443:"PT_CROSS_MON_NUM",
         5444:"ST_CROSS_MON_NUM",
         5445:"ST_OPEN_HUNTER",
         5446:"PT_ADVENTURE_LIST",
         5447:"ST_ADVENTURE_LIST",
         5448:"PT_GET_ADVENTURE_REWARD",
         5449:"ST_GET_ADVENTURE_REWARD",
         5450:"ST_ADVENTURE_BACK",
         5451:"ST_ADVENTURE_FINISH",
         5452:"ST_PRE_HIDEBOSS",
         5453:"ST_START_HIDEBOSS",
         5454:"ST_FINISH_HIDEBOSS",
         5455:"PT_PASS_PRELOAD",
         5456:"ST_PASS_PRELOAD",
         5457:"PT_PASS_LOADOVER",
         5458:"ST_PASS_LOADOVER",
         5459:"PT_PASS_AI_START",
         5460:"PT_EXTRACT_EXP",
         5461:"ST_EXTRACT_EXP",
         5462:"PT_EXTRACT_REWARD",
         5463:"ST_EXTRACT_REWARD",
         5464:"PT_ENTER_GHOST_VILLAGE",
         5465:"ST_ENTER_GHOST_VILLAGE",
         5466:"PT_GHOST_TIME",
         5467:"ST_GHOST_TIME",
         5468:"PT_BOSS_APPEAR_TIME",
         5469:"ST_BOSS_APPEAR_TIME",
         5470:"PT_ENTER_BOSS_SCENE",
         5471:"ST_ENTER_BOSS_SCENE",
         5472:"PT_WORLD_BOSS_DEAD",
         5473:"ST_WORLD_BOSS_DEAD",
         5474:"PT_GET_WORLD_BOSS_REWARD",
         5475:"ST_GET_WORLD_BOSS_REWARD",
         5476:"PT_MAGPIE_EXCHANGE",
         5477:"ST_MAGPIE_EXCHANGE",
         5478:"PT_BUY_MAGPIE",
         5479:"ST_BUY_MAGPIE",
         5480:"PT_NEXT_ENTER_BOSS_TIME",
         5481:"ST_NEXT_ENTER_BOSS_TIME",
         5482:"ST_SHOW_REWARD",
         5483:"PT_GET_WORLD_BOSS_REWARD_END",
         5484:"ST_GET_WORLD_BOSS_REWARD_END",
         5485:"PT_HIDE_SUGGEST",
         5486:"ST_HIDE_SUGGEST",
         5487:"ST_ADVENTURE_TIME_LIMIT",
         5488:"PT_GHOST_BOSS_REWARD_INFO",
         5489:"ST_GHOST_BOSS_REWARD_INFO",
         5490:"PT_GHOST_BOSS_REWARD",
         5491:"ST_GHOST_BOSS_REWARD",
         5492:"ST_PASS_EVENT",
         5493:"PT_START_HUNTER_ROOM",
         5494:"ST_START_HUNTER_ROOM",
         5495:"PT_PF_STATICS",
         5496:"ST_PF_STATICS",
         5497:"ST_BB_M_S_UPDATE",
         5498:"ST_BB_SWITCH_FSM",
         5499:"ST_NEXT_SCENE",
         5500:"PT_NEW_TOWER_DATA",
         5501:"ST_NEW_TOWER_DATA",
         5502:"ST_NEW_TOWER_SUCCESS",
         5503:"PT_NEW_TOWER_YEST_REWARD",
         5504:"ST_NEW_TOWER_YEST_REWARD",
         5505:"PT_NEW_TOWER_ENTER",
         5506:"PT_NEW_TOWER_CLUE_REWARD",
         5507:"ST_NEW_TOWER_CLUE_REWARD",
         5508:"PT_NEW_TOWER_OPEN_DOOR",
         5509:"ST_NEW_TOWER_OPEN_DOOR",
         5510:"PT_NEW_TOWER_RESTART",
         5511:"ST_NEW_TOWER_RESTART",
         5512:"ST_PASS_TIME2DEL",
         5513:"PT_SPECIAL_PASS_INFO",
         5514:"ST_SPECIAL_PASS_INFO",
         5515:"PT_ADVENTURE_GOLD_REWARDED_LIST",
         5516:"ST_ADVENTURE_GOLD_REWARDED_LIST",
         5517:"ST_ADVENTURE_PASS_REWARD_GOLD",
         5518:"PT_PLAYER_FREEZE_DATA",
         5519:"ST_PLAYER_FREEZE_DATA",
         5520:"PT_PLAYER_FREEZE_START_MATCH",
         5521:"ST_PLAYER_FREEZE_START_MATCH",
         5522:"PT_PLAYER_FREEZE_EXIT_MATCH",
         5523:"ST_PLAYER_FREEZE_EXIT_MATCH",
         5524:"ST_PASS_FREEZE_BEGIN",
         5525:"ST_PASS_FREEZE_END",
         5526:"ST_PASS_FREEZE_DATA",
         5527:"PT_ADVEN_MATCH_START",
         5528:"ST_ADVEN_MATCH_START",
         5529:"PT_ADVEN_MATCH_STOP",
         5530:"ST_ADVEN_MATCH_STOP",
         5531:"PT_NEW_TOWER_CLEAN_OUT",
         5532:"ST_NEW_TOWER_CLEAN_OUT",
         5533:"PT_PASS_TITLE_DATA",
         5534:"ST_PASS_TITLE_DATA",
         5535:"PT_RECIEVE_PASS_TITLE",
         5536:"ST_RECIEVE_PASS_TITLE",
         5537:"PT_SET_CURR_PASS_TITLE",
         5538:"ST_SET_CURR_PASS_TITLE",
         5539:"ST_YECHA_EXCHANGE_DATA",
         5540:"PT_YECHA_EXCHANGE_ITEM",
         5541:"ST_YECHA_EXCHANGE_ITEM",
         5542:"PT_YECHA_GP_REWARD",
         5543:"ST_YECHA_GP_REWARD",
         5544:"PT_YECHA_EXCHANGE_DATA",
         5545:"PT_FIX_SHIP_DATA",
         5546:"ST_FIX_SHIP_DATA",
         5547:"PT_FIX_SHIP_CUT_TREE",
         5548:"ST_FIX_SHIP_CUT_TREE",
         5549:"PT_FIX_SHIP_FIX",
         5550:"ST_FIX_SHIP_FIX",
         5551:"PT_FIX_SHIP_GET_AXE",
         5552:"ST_FIX_SHIP_GET_AXE",
         5553:"ST_FIX_SHIP_CUT_SELF_REWARD",
         5554:"PT_CHEST_PASS_ENTER",
         5555:"ST_CHEST_PASS_ENTER",
         5556:"PT_CHEST_PASS_PICK",
         5557:"ST_CHEST_PASS_PICK",
         5558:"ST_CHEST_PASS_NOTIFY_PICK",
         5559:"ST_CHEST_PASS_REWARD",
         5560:"PT_CAMPAIGN_DATA",
         5561:"ST_CAMPAIGN_DATA",
         5562:"PT_CAMPAIGN_REWARD",
         5563:"ST_CAMPAIGN_REWARD",
         5564:"PT_CAMPAIGN_SET_SOUL",
         5565:"ST_CAMPAIGN_SET_SOUL",
         5566:"ST_CAMPAIGN_FAILED",
         5567:"ST_TITLE_OCCUPIED",
         5568:"ST_RACE_PASS_REWARD",
         5569:"PT_GET_SYSTEM_TITLE_DATA",
         5570:"ST_GET_SYSTEM_TITLE_DATA",
         5571:"PT_PUT_ON_SYSTEM_TITLE",
         5572:"ST_PUT_ON_SYSTEM_TITLE",
         5573:"PT_PUT_OFF_SYSTEM_TITLE",
         5574:"ST_PUT_OFF_SYSTEM_TITLE",
         5575:"PT_PASS_SWEEP",
         5576:"ST_PASS_SWEEP",
         5583:"ST_ADVENTRUE_REWARD_PROTECT_LIST",
         5584:"ST_AET_DEITY_WEAPON_PASS_COUNT",
         5585:"PT_GET_DEITY_WEAPON_PASS_REWARD",
         5586:"ST_GET_DEITY_WEAPON_PASS_REWARD",
         5587:"ST_NEXT_SCENE_FAIL",
         6144:"PT_JOIN_TOWERDEFENSE",
         6145:"PT_LEAVE_TOWERDEFENSE",
         6146:"ST_JOIN_TOWERDEFENSE",
         6147:"ST_LEAVE_TOWERDEFENSE",
         6148:"ST_NEXT_WAVE_INFO",
         6149:"ST_TD_RESULT",
         6150:"ST_ADVENTURE_FAIL",
         5632:"ST_SOUL_CUR",
         5633:"PT_REQ_SOUL_LIST",
         5634:"ST_SOUL_LIST",
         5635:"PT_EQUIP_SOULBALL",
         5636:"ST_EQUIP_SOULBALL",
         5637:"PT_SWITCH_SOUL",
         5638:"ST_SWITCH_SOUL",
         5639:"PT_SWITCH_SOUL_IN_MULTISOUL_SCENE",
         5640:"ST_SWITCH_SOUL_IN_MULTISOUL_SCENE",
         5641:"ST_SOUL_UPDATE_SKILL",
         5642:"ST_SOUL_ADD_EXP",
         5643:"ST_SOUL_LV_UP",
         5644:"PT_SOUL_UP_SKILL",
         5645:"ST_SOUL_FEED",
         5646:"PT_SOUL_FEED_ID",
         5647:"ST_UPDATE_SOULBALL",
         5648:"PT_LOCK_SWITCH_SOUL",
         5649:"ST_LOCK_SWITCH_SOUL",
         5650:"PT_UNLOCK_SWITCH_SOUL",
         5651:"ST_UNLOCK_SWITCH_SOUL",
         5652:"ST_SWITCH_SOUL_LOCKED",
         5653:"PT_LOCK_EQUIP_SOULBALL",
         5654:"ST_LOCK_EQUIP_SOULBALL",
         5655:"PT_UNLOCK_EQUIP_SOULBALL",
         5656:"ST_UNLOCK_EQUIP_SOULBALL",
         5657:"ST_SET_CUR_SOUL_FAILED",
         5658:"PT_SEAL_SOULBALL",
         5659:"ST_SEAL_SOULBALL",
         5660:"PT_SOUL_UP_INT",
         5661:"ST_SOUL_UP_INT",
         5662:"PT_SOUL_SKILL_QUICK",
         5663:"PT_EXTEND_SOUL_ABILIT",
         5664:"ST_EXTEND_SOUL_ABILIT",
         5665:"PT_EXTEND_SOUL_ABILIT_AHEAD",
         5666:"ST_EXTEND_SOUL_ABILIT_AHEAD",
         5667:"PT_CHANGE_SOUL_ABILIT",
         5668:"ST_CHANGE_SOUL_ABILIT",
         5669:"PT_CAN_EXTEND_ABILITY",
         5670:"ST_CAN_EXTEND_ABILITY",
         5671:"PT_REQUEST_CLEAR_ABILITY",
         5672:"ST_REQUEST_CLEAR_ABILITY",
         5673:"PT_REQUEST_CLEAR_ABILITY_OFFLINE",
         5674:"ST_REQUEST_CLEAR_ABILITY_OFFLINE",
         5675:"PT_REQUEST_CLOSE_CLEAR_ABILITY",
         5676:"ST_REQUEST_CLOSE_CLEAR_ABILITY",
         5677:"PT_CHOOSE_CHANGE_ABILITY",
         5678:"ST_CHOOSE_CHANGE_ABILITY",
         5679:"PT_SOUL_EXCHANGE_INFO",
         5680:"ST_SOUL_EXCHANGE_INFO",
         5681:"PT_SOUL_ORBMENT_INFO",
         5682:"ST_SOUL_ORBMENT_INFO",
         5683:"PT_SOUL_ORBMENT_UPGRADE",
         5684:"ST_SOUL_ORBMENT_UPGRADE",
         5685:"PT_SOUL_ORBMENT_SET_ITEM",
         5686:"ST_SOUL_ORBMENT_SET_ITEM",
         5687:"PT_SOUL_ORBMENT_ACTIVE_SKILL",
         5688:"ST_SOUL_ORBMENT_ACTIVE_SKILL",
         5689:"PT_SOUL_ORBMENT_STONE_RECORD",
         5690:"ST_SOUL_ORBMENT_STONE_RECORD",
         5691:"PT_SOUL_ORBMENT_SKILL_RECORD",
         5692:"ST_SOUL_ORBMENT_SkILL_RECORD",
         5801:"ST_SOUL_ORBMENT_SKILL_STONE",
         5693:"PT_SOUL_ORBMENT_GUIDE",
         5694:"ST_SOUL_ORBMENT_GUIDE",
         5695:"PT_TABU_SOUL_BY_UID",
         5696:"ST_TABU_SOUL_BY_UID",
         5697:"PT_MOUNT_SOUL_OF_TABU",
         5698:"ST_MOUNT_SOUL_OF_TABU",
         5699:"PT_UNMOUNT_SOUL_OF_TABU",
         5700:"ST_UNMOUNT_SOUL_OF_TABU",
         5701:"ST_TABU_SOUL_LOCK_INFO",
         5702:"PT_PLAYER_EVOL_DATA",
         5703:"ST_PLAYER_EVOL_DATA",
         5704:"ST_EVOL_PLAYER_DATA",
         5705:"PT_EVOL_SOUL",
         5706:"ST_EVOL_SOUL",
         5707:"ST_NOTIFY_AWAKE_SKILL",
         5708:"PT_WALKER_CHOOSE_BRANCH",
         5709:"ST_WALKER_CHOOSE_BRANCH",
         5710:"PT_WALKER_SHIELD_ACTIVE",
         5711:"PT_WALKER_REVENGE_ACTIVE",
         5712:"PT_WALKER_SYNTH_ITEM",
         5713:"ST_WALKER_SYNTH_ITEM",
         5714:"PT_WEAPON_SOUL_UNLOCK",
         5715:"ST_WEAPON_SOUL_UNLOCK",
         5716:"PT_WEAPON_SOUL_LEVEL_UP",
         5717:"ST_WEAPON_SOUL_LEVEL_UP",
         5718:"PT_INSCRIPTION_ADD_HOLE",
         5719:"ST_INSCRIPTION_ADD_HOLE",
         5720:"PT_INSCRIPTION_OPEN",
         5721:"ST_INSCRIPTION_OPEN",
         5722:"PT_SOUL_TREASURE_USE",
         5723:"ST_SOUL_TREASURE_USE",
         5724:"PT_SOUL_TREASURE_LEVEL_UP",
         5725:"ST_SOUL_TREASURE_LEVEL_UP",
         5778:"PT_HELL_SEVEN_GOD_DATA",
         5779:"ST_HELL_SEVEN_GOD_DATA",
         5780:"PT_HELL_SEVEN_GOD_ACTIVE",
         5781:"ST_HELL_SEVEN_GOD_ACTIVE",
         5782:"PT_HELL_SEVEN_GOD_BIG_REWARD",
         5783:"ST_HELL_SEVEN_GOD_BIG_REWARD",
         5784:"PT_HELL_SEVEN_GOD_TASK_REWARD",
         5785:"ST_HELL_SEVEN_GOD_TASK_REWARD",
         5794:"PT_HELL_SEVEN_GOD_LOTTERY",
         5795:"ST_HELL_SEVEN_GOD_LOTTERY",
         5943:"PT_GOD_WEAPON_RISE_DATA",
         5944:"ST_GOD_WEAPON_RISE_DATA",
         5945:"PT_GOD_WEAPON_RISE_LOTTERY",
         5946:"ST_GOD_WEAPON_RISE_LOTTERY",
         5947:"PT_GOD_WEAPON_RISE_TASK_REWARD",
         5948:"ST_GOD_WEAPON_RISE_TASK_REWARD",
         9205:"PT_ACTUAL_ITEM_GET_INFO",
         9206:"ST_ACTUAL_ITEM_GET_INFO",
         9207:"PT_ACTUAL_ITEM_SET_INFO",
         9208:"ST_ACTUAL_ITEM_SET_INFO",
         5792:"PT_SOUL_TYPE_GUIDE",
         5793:"ST_SOUL_TYPE_GUIDE",
         5888:"PT_INVITE_PK",
         5889:"ST_INVITE_PK",
         5890:"PT_ANSWER_PK",
         5891:"ST_REFUSE_PK",
         5892:"ST_INVITE_PK_TIMEOUT",
         5893:"ST_RAND_GENERAL",
         5894:"ST_OHTER_GENERAL",
         5895:"PT_SURE_GENERAL",
         5896:"ST_ENTER_PK",
         5897:"ST_PREPARE_PHRASE",
         5898:"ST_FIGHT_PHRASE",
         5899:"ST_PRESENT_PHRASE",
         5900:"ST_FIGHT_RES",
         5901:"ST_PK_KILL_TWO",
         5902:"ST_PK_KILL_THREE",
         5903:"ST_PK_RES",
         5904:"ST_LEAVE_PK",
         5905:"ST_PK_EXCEPTION",
         5906:"ST_PK_OTHER_OFFLINE",
         5907:"PT_PK_LOAD_RES_OK",
         5908:"ST_PK_LOAD_RES_OK",
         5909:"ST_NTF_PK_UP",
         5910:"ST_PK2_ENTER",
         5911:"ST_PK2_LOADRES",
         5912:"ST_PK2_START",
         5913:"ST_PK2_END",
         5914:"ST_PK2_EXCEPTION",
         5915:"PT_PK2_MATCH_START",
         5916:"ST_PK2_MATCH_START",
         5917:"PT_PK2_MATCH_STOP",
         5918:"ST_PK2_MATCH_STOP",
         5919:"PT_GROUP_SWITCH_BEGIN",
         5920:"ST_GROUP_SWITCH_BEGIN",
         5921:"ST_ROOM_SWITCH",
         5922:"PT_PK2_LOADRES",
         5923:"ST_PK2_KILL_CNT",
         5924:"ST_PK2_REWARD",
         5925:"PT_PK2_LOGIN_PK",
         5926:"PT_PK2_BACK_TO_GS",
         5927:"PT_GROUP_SWITCH_CALC",
         5928:"ST_GROUP_SWITCH_CALC",
         5929:"ST_PK2_REBIRTH",
         5930:"PT_GROUP_SWITCH_END",
         5931:"ST_GROUP_SWITCH_END",
         5932:"ST_PK2_DEATH_CNT",
         5933:"ST_PK2_DAM_OUTPUT",
         5934:"PT_PK1V1_SPECIFIED_START",
         5935:"ST_PK1V1_SPECIFIED_START",
         5936:"PT_PK_DAN_DATA",
         5937:"ST_PK_DAN_DATA",
         5938:"PT_PK_DAN_REWARD",
         5939:"ST_PK_DAN_REWARD",
         5940:"PT_SOUL_TREASURE_USE_QUICK",
         5941:"ST_SOUL_TREASURE_USE_QUICK",
         5942:"ST_PK_DAN_USE_PROTECT_ITEM",
         8192:"PT_GET_SOUL_COLLECT_INFO",
         8193:"PT_GET_SOUL_COLLECT_REWARD",
         8194:"ST_SOUL_COLLECT_INFO",
         8195:"ST_SOUL_COLLECT_REWARD",
         8196:"PT_GET_SPRING_ITEM",
         8197:"ST_SPRING_ACTIVITY_FLAG",
         8198:"ST_ACTIVITY_COMPLETE",
         8199:"ST_SUMMER_REWARD",
         8200:"ST_GET_HIDE_LIST",
         8201:"PT_GET_DAILY_REWARD",
         8202:"PT_GET_MONTHLY_REWARD",
         8203:"ST_GET_MONTHLY_REWARD",
         8204:"PT_HIDE_ACCEPT",
         8205:"PT_HIDE_BUY",
         8206:"PT_HIDE_COLLECT_ITEM",
         8207:"ST_HIDE_STATE",
         8208:"ST_HIDE_FINISH_COUNT",
         8209:"PT_MALL_ACTIVITY_INFO",
         8210:"ST_MALL_ACTIVITY_INFO",
         8211:"PT_MALL_ACTIVITY_NEXT_ROUND",
         8212:"ST_MALL_ACTIVITY_NEXT_ROUND",
         8213:"PT_MALL_ACTIVITY_GET_REWARD",
         8214:"ST_MALL_ACTIVITY_GET_REWARD",
         8215:"PT_CHARGE_ACTIVITY_STATUS",
         8216:"ST_CHARGE_ACTIVITY_STATUS",
         8217:"PT_GET_CHARGE_ACTIVITY_REWARD",
         8218:"ST_GET_CHARGE_ACTIVITY_REWARD",
         8219:"PT_UPDATE_ORBMENT_TASK",
         8220:"ST_UPDATE_ORBMENT_TASK",
         8221:"PT_GET_ORBMENT_TASK_REWARD",
         8222:"ST_GET_ORBMENT_TASK_REWARD",
         8223:"PT_ENTER_ORBMENT_TASK",
         8224:"ST_ENTER_ORBMENT_TASK",
         8225:"ST_HIDE_BUY",
         8226:"PT_NOTIFY_MEMBER",
         8227:"ST_NOTIFY_MEMBER",
         8228:"PT_SPRING_ACT_STATE",
         8229:"ST_SPRING_ACT_STATE",
         8230:"PT_GET_SPRING_ACT_REWARD",
         8231:"ST_GET_SPRING_ACT_REWARD",
         8232:"PT_SPRING_BONUS",
         8233:"PT_SPRING_BONUS_STATE",
         8234:"ST_SPRING_BONUS_STATE",
         8235:"ST_SPRING_BONUS_REWARD",
         8236:"PT_NATION_INFO_PRIVY",
         8237:"ST_NATION_INFO_PRIVY",
         8238:"PT_NATION_INFO_TOTAL",
         8239:"ST_NATION_INFO_TOTAL",
         8240:"PT_NATION_ENTER",
         8241:"ST_NATION_ENTER",
         8242:"PT_NATION_LEVEL_REWARD",
         8243:"ST_NATION_LEVEL_REWARD",
         8244:"PT_NATION_DONATE",
         8245:"ST_NATION_DONATE",
         8246:"PT_NATION_CONTRIBUTE",
         8247:"ST_NATION_CONTRIBUTE",
         8248:"PT_NATION_BUY",
         8249:"ST_NATION_BUY",
         8250:"PT_NATION_DONATE_INFO",
         8251:"ST_NATION_DONATE_INFO",
         8252:"PT_NATION_LOTTERY",
         8253:"ST_NATION_LOTTERY",
         8254:"PT_NATION_RANK_INFO",
         8255:"ST_NATION_RANK_INFO",
         8256:"PT_NATION_LAST_RANK_INFO",
         8257:"ST_NATION_LAST_RANK_INFO",
         8258:"PT_NATION_RANK_REWAD",
         8259:"ST_NATION_RANK_REWAD",
         8260:"PT_NATION_INVEST_INFO",
         8261:"ST_NATION_INVEST_INFO",
         8262:"PT_NATION_INVEST_SET",
         8263:"ST_NATION_INVEST_SET",
         8264:"PT_NATION_INVEST_GET",
         8265:"ST_NATION_INVEST_GET",
         8266:"PT_CHARGE_INVEST_INFO",
         8267:"ST_CHARGE_INVEST_INFO",
         8268:"PT_CHARGE_INVEST_GET",
         8269:"ST_CHARGE_INVEST_GET",
         8270:"PT_MINIGAME_DEMOND_SCORE",
         8271:"ST_MINIGAME_DEMOND_SCORE",
         8272:"PT_MINIGAME_DEMOND_EXCHANGE",
         8273:"ST_MINIGAME_DEMOND_EXCHANGE",
         8274:"PT_MINIGAME_DEMOND_EXCHANGE_INFO",
         8275:"ST_MINIGAME_DEMOND_EXCHANGE_INFO",
         8276:"PT_GP_SUNCE_DATA",
         8277:"ST_GP_SUNCE_DATA",
         8278:"PT_GP_SUNCE_REWARD",
         8279:"ST_GP_SUNCE_REWARD",
         8280:"PT_MINIGAME_RANK_LIST",
         8281:"ST_MINIGAME_RANK_LIST",
         8282:"PT_UPDATE_MINIGAME_TIME",
         8283:"PT_GP_GIFT_INFO",
         8284:"ST_GP_GIFT_INFO",
         8285:"PT_GP_GIFT_REWARD",
         8286:"ST_GP_GIFT_REWARD",
         8287:"PT_SCRATCH_DATA",
         8288:"ST_SCRATCH_DATA",
         8289:"PT_SCRATCH_SOUL",
         8290:"ST_SCRATCH_SOUL",
         8291:"PT_SCRATCH_GOLD2LORD",
         8292:"ST_SCRATCH_GOLD2LORD",
         8293:"PT_SCRATCH_EXCHANGE",
         8294:"ST_SCRATCH_EXCHANGE",
         8295:"PT_SCRATCH_EXTEND_ABILITY",
         8296:"ST_SCRATCH_EXTEND_ABILITY",
         8297:"PT_DRAGON_BALL_DATA",
         8298:"ST_DRAGON_BALL_DATA",
         8299:"PT_DRAGON_BALL_RECOVER",
         8300:"ST_DRAGON_BALL_RECOVER",
         8301:"PT_DRAGON_BALL_REWARD",
         8302:"ST_DRAGON_BALL_REWARD",
         8303:"PT_DRAGON_BALL_ALL_REWARD",
         8304:"ST_DRAGON_BALL_ALL_REWARD",
         8305:"PT_ZFEI_TEST_DATA",
         8306:"ST_ZFEI_TEST_DATA",
         8307:"PT_ZFEI_TEST_DEPOSIT",
         8308:"ST_ZFEI_TEST_DEPOSIT",
         8309:"PT_ZFEI_TEST_ANSWER",
         8310:"ST_ZFEI_TEST_ANSWER",
         8311:"PT_GP_DISCOUNT_BUY",
         8312:"ST_GP_DISCOUNT_BUY",
         8313:"PT_BLSUP_DATA",
         8314:"ST_BLSUP_DATA",
         8315:"PT_BLSUP_REWARD",
         8316:"ST_BLSUP_REWARD",
         8317:"PT_MOONCAKE_DATA",
         8318:"ST_MOONCAKE_DATA",
         8319:"PT_MOONCAKE_GET_TENGU",
         8320:"ST_MOONCAKE_GET_TENGU",
         8321:"PT_UNTAKE_CRYSTAL",
         8322:"ST_UNTAKE_CRYSTAL",
         8323:"PT_TAKE_CRYSTAL",
         8324:"ST_TAKE_CRYSTAL",
         8325:"PT_MASS_CHANGE_ADV",
         8326:"PT_MASS_EXPLORE",
         8327:"PT_MASS_EXCHANEGE",
         8328:"PT_MASS_DATA",
         8329:"ST_MASS_DATA",
         8330:"ST_MASS_RESULT",
         8331:"PT_MASS_RIGHT_POS",
         8332:"PT_MOONWAR_DATA",
         8333:"ST_MOONWAR_DATA",
         8334:"PT_MOONWAR_EXPLOIT_REWARD",
         8335:"ST_MOONWAR_EXPLOIT_REWARD",
         8336:"PT_MOONWAR_FINAL_REWARD",
         8337:"ST_MOONWAR_FINAL_REWARD",
         8338:"ST_NOTIFY_MOONWAR_EXPLOIT",
         8339:"PT_INVADE_DATA",
         8340:"ST_INVADE_DATA",
         8341:"PT_INVADE_DEFEAT",
         8342:"ST_INVADE_DEFEAT",
         8343:"ST_INVADE_LOSS",
         8344:"PT_HUNTER_DATA",
         8345:"ST_HUNTER_DATA",
         8346:"PT_JOIN_HUNTER_CAMP",
         8347:"ST_JOIN_HUNTER_CAMP",
         8348:"PT_HUNTER_UNTAKE_COIN",
         8349:"ST_HUNTER_UNTAKE_COIN",
         8350:"PT_HUNTER_TAKE_COIN",
         8351:"ST_HUNTER_TAKE_COIN",
         8352:"PT_HUNTER_EARN_COIN",
         8353:"ST_HUNTER_EARN_COIN",
         8354:"PT_HUNTER_EXCHANGE",
         8355:"ST_HUNTER_EXCHANGE",
         8356:"PT_LOG_ACT_BODY",
         8357:"PT_ACTIVITY_REWARD",
         8358:"ST_ACTIVITY_REWARD",
         8359:"PT_TAKE_ACTIVITY_REWARD",
         8360:"ST_TAKE_ACTIVITY_REWARD",
         8361:"PT_GM_GIVE_CON_DATA",
         8362:"ST_GM_GIVE_CON_DATA",
         8363:"PT_GM_GIVE_CON_REWARD",
         8364:"ST_GM_GIVE_CON_REWARD",
         8365:"ST_ACTIVITY_CONDITION_FAILED",
         8366:"PT_MAGIC_GUANFENG_DATA",
         8367:"ST_MAGIC_GUANFENG_DATA",
         8368:"PT_MAGIC_REAP_SOUL",
         8369:"ST_MAGIC_REAP_SOUL",
         8370:"PT_GET_MAGIC_REWARD",
         8371:"ST_GET_MAGIC_REWARD",
         8372:"ST_TAKE_GUANFENG_JADE",
         8373:"PT_TAKE_GUANFENG_JADE",
         8374:"ST_MAGIC_FWJT_RANK",
         8375:"PT_TAKE_MAGIC_GUANFENG",
         8376:"ST_TAKE_MAGIC_GUANFENG",
         8377:"PT_RETURN_DATA",
         8378:"ST_RETURN_DATA",
         8379:"PT_RETURN_REWARD",
         8380:"ST_RETURN_REWARD",
         8381:"PT_WATER_DATA",
         8382:"ST_WATER_DATA",
         8383:"PT_WATER_EXCH",
         8384:"ST_WATER_EXCH",
         8385:"PT_TUBO_SOULUP_DATA",
         8386:"ST_TUBO_SOULUP_DATA",
         8387:"PT_TUBO_SOULUP_GET",
         8388:"ST_TUBO_SOULUP_GET",
         8389:"PT_GP_FASHION_DATA",
         8390:"ST_GP_FASHION_DATA",
         8391:"PT_GET_GP_FASHION_REWARD",
         8392:"ST_GET_GP_FASHION_REWARD",
         8393:"PT_SEAL_DATA",
         8394:"ST_SEAL_DATA",
         8395:"PT_SEAL_ROLL",
         8396:"ST_SEAL_ROLL",
         8397:"PT_SEAL_EXCH",
         8398:"ST_SEAL_EXCH",
         8399:"PT_CAPTURE_STAR_DATA",
         8400:"ST_CAPTURE_STAR_DATA",
         8401:"PT_GET_CAPTURE_STAR_REWARD",
         8402:"ST_GET_CAPTURE_STAR_REWARD",
         8403:"ST_CAPTURE_STAR_FINISH_CONDS",
         8404:"PT_PICK_SEAL",
         8405:"ST_PICK_SEAL",
         8406:"PT_CLICK_BUBBLE_REWARD",
         8407:"ST_CLICK_BUBBLE_REWARD",
         8408:"PT_CLICK_BUBBLE_DATA",
         8409:"ST_CLICK_BUBBLE_DATA",
         8410:"PT_HM_DATA",
         8411:"ST_HM_DATA",
         8412:"PT_HM_ROLL",
         8413:"ST_HM_ROLL",
         8414:"PT_MALL_ACTIVITY_EXTEND_ABILITY",
         8415:"ST_MALL_ACTIVITY_EXTEND_ABILITY",
         8416:"PT_FISHING_DATA",
         8417:"ST_FISHING_DATA",
         8418:"PT_BUY_FISHING_TOOLS",
         8419:"ST_BUY_FISHING_TOOLS",
         8420:"PT_FISHING_FINISH_PASS",
         8421:"ST_FISHING_FINISH_PASS",
         8422:"PT_PASS_EXTRA_REWAED",
         8423:"ST_PASS_EXTRA_REWAED",
         8424:"PT_GUESS_RIDDLES_DATA",
         8425:"ST_GUESS_RIDDLES_DATA",
         8426:"PT_RIDDLES_SET_QUESTION",
         8427:"ST_RIDDLES_SET_QUESTION",
         8428:"PT_RIDDLES_GET_QUESTION",
         8429:"ST_RIDDLES_GET_QUESTION",
         8430:"PT_RIDDLES_ANS_QUESTION",
         8431:"ST_RIDDLES_ANS_QUESTION",
         8432:"PT_RIDDLES_MAKE_LANTERN",
         8433:"ST_RIDDLES_MAKE_LANTERN",
         8434:"PT_RIDDLES_EXCHANGE",
         8435:"ST_RIDDLES_EXCHANGE",
         8436:"PT_RIDDLES_REWARD",
         8437:"ST_RIDDLES_REWARD",
         8438:"PT_NATION_INVEST_OLD_REWARD",
         8439:"ST_NATION_INVEST_OLD_REWARD",
         8440:"PT_MAGICAL_TREE_DATA",
         8441:"ST_MAGICAL_TREE_DATA",
         8442:"PT_GET_MAGICAL_TREE",
         8443:"ST_GET_MAGICAL_TREE",
         8444:"PT_REAP_MAGICAL_TREE",
         8445:"ST_REAP_MAGICAL_TREE",
         8446:"PT_FALSE_TOWER_DATA",
         8447:"ST_FALSE_TOWER_DATA",
         8448:"PT_FALSE_TOWER_GET_REWARD",
         8449:"ST_FALSE_TOWER_GET_REWARD",
         8450:"PT_ZHOUTAI_PKKING_DATA",
         8451:"ST_ZHOUTAI_PKKING_DATA",
         8452:"ST_ZHOUTAI_FIGHT_WILL_ADD",
         8453:"PT_ZHOUTAI_PKKING_GET_REWARD",
         8454:"ST_ZHOUTAI_PKKING_GET_REWARD",
         8455:"PT_RETRIEVE_WEAPON_DATA",
         8456:"ST_RETRIEVE_WEAPON_DATA",
         8457:"PT_RETRIEVE_WEAPON_FORGING",
         8458:"ST_RETRIEVE_WEAPON_FORGING",
         8459:"PT_RETRIEVE_WEAPON_HAMMER",
         8460:"ST_RETRIEVE_WEAPON_HAMMER",
         8461:"PT_RETRIEVE_WEAPON_REWARD",
         8462:"ST_RETRIEVE_WEAPON_REWARD",
         8463:"ST_RETRIEVE_WEAPON_HAMMER_REWARD",
         8464:"PT_LUCKY_DATA",
         8465:"ST_LUCKY_DATA",
         8466:"PT_LUCKY_START",
         8467:"ST_LUCKY_START",
         8468:"PT_LUCKY_REWARD",
         8469:"ST_LUCKY_REWARD",
         8470:"PT_FOOL_DATA",
         8471:"ST_FOOL_DATA",
         8472:"PT_FOOL_EXCH",
         8473:"ST_FOOL_EXCH",
         8474:"PT_FOOL_TASK_REWARD",
         8475:"ST_FOOL_TASK_REWARD",
         8476:"ST_FOOL_CNT_GET",
         8477:"PT_CATCH_GHOST_DATA",
         8478:"ST_CATCH_GHOST_DATA",
         9154:"PT_CATCH_GHOST_DEL_BOMB",
         9155:"ST_CATCH_GHOST_DEL_BOMB",
         9156:"PT_GET_CATCH_GHOST_PASS_ID",
         9157:"ST_GET_CATCH_GHOST_PASS_ID",
         9158:"PT_GET_CATCH_GHOST_PASS_ITEM",
         9159:"ST_GET_CATCH_GHOST_PASS_ITEM",
         9160:"PT_GET_CATCH_GHOST_BIG_REWARD",
         9161:"ST_GET_CATCH_GHOST_BIG_REWARD",
         9162:"PT_CATCH_GHOST_BOMB_SYNTH",
         9163:"ST_CATCH_GHOST_BOMB_SYNTH",
         8479:"ST_CATCH_GHOST_PRESENT_CHARM",
         8480:"ST_CATCH_GHOST_AREA_DATA",
         8481:"PT_CATCH_GHOST_ENTER_AREA",
         8482:"ST_CATCH_GHOST_ENTER_AREA",
         8483:"PT_CATCH_GHOST_CATCH",
         8484:"ST_CATCH_GHOST_CATCH",
         8485:"PT_CATCH_GHOST_EXCHANGE",
         8486:"ST_CATCH_GHOST_EXCHANGE",
         8487:"PT_ALPACA_DATA",
         8488:"ST_ALPACA_DATA",
         8489:"PT_ALPACA_OPS",
         8490:"ST_ALPACA_OPS",
         8491:"PT_ALPACA_REWARD",
         8492:"ST_ALPACA_REWARD",
         8493:"PT_TAOYUAN_ENCOUNTER_DATA",
         8494:"ST_TAOYUAN_ENCOUNTER_DATA",
         8495:"ST_TAOYUAN_ENCOUNTER_START",
         8496:"ST_TAOYUAN_ENCOUNTER_END",
         8497:"PT_TAOYUAN_ENCOUNTER_COND_REWARD",
         8498:"ST_TAOYUAN_ENCOUNTER_COND_REWARD",
         8499:"PT_TAOYUAN_ENCOUNTER_FINAL_REWARD",
         8500:"ST_TAOYUAN_ENCOUNTER_FINAL_REWARD",
         8501:"PT_AWAKE_SUNRU_DATA",
         8502:"ST_AWAKE_SUNRU_DATA",
         8503:"PT_AWAKE_SUNRU_COMPLETE",
         8504:"ST_AWAKE_SUNRU_COMPLETE",
         8505:"PT_AWAKE_SUNRU_REWARD",
         8506:"ST_AWAKE_SUNRU_REWARD",
         8507:"PT_AWAKE_SUNRU_SECOND_DATA",
         8508:"ST_AWAKE_SUNRU_SECOND_DATA",
         8509:"PT_AWAKE_SUNRU_SECOND_AWAKE",
         8510:"ST_AWAKE_SUNRU_SECOND_AWAKE",
         8511:"PT_AWAKE_SUNRU_SECOND_ACC",
         8512:"ST_AWAKE_SUNRU_SECOND_ACC",
         8513:"PT_AWAKE_SUNRU_SECOND_REWARD",
         8514:"ST_AWAKE_SUNRU_SECOND_REWARD",
         8515:"PT_EXPED_TREE_DATA",
         8516:"ST_EXPED_TREE_DATA",
         8517:"PT_EXPED_TREE_TASK_REWARD",
         8518:"ST_EXPED_TREE_TASK_REWARD",
         8519:"PT_EXPED_TREE_TOTAL_REWARD",
         8520:"ST_EXPED_TREE_TOTAL_REWARD",
         8521:"PT_EXPED_TREE_EXCH",
         8522:"ST_EXPED_TREE_EXCH",
         8523:"PT_MYSTERIOUS_TRADER_DATA",
         8524:"ST_MYSTERIOUS_TRADER_DATA",
         8525:"PT_MYSTERIOUS_TRADER_REFRESH",
         8526:"ST_MYSTERIOUS_TRADER_REFRESH",
         8527:"PT_MYSTERIOUS_TRADER_BUY",
         8528:"ST_MYSTERIOUS_TRADER_BUY",
         8529:"PT_RECOUP_DATA",
         8530:"ST_RECOUP_DATA",
         8531:"PT_RECOUP_REWARD",
         8532:"ST_RECOUP_REWARD",
         8533:"PT_AWAKE_SUNRU_THIRD_DATA",
         8534:"ST_AWAKE_SUNRU_THIRD_DATA",
         8535:"PT_AWAKE_SUNRU_THIRD_REWARD",
         8536:"ST_AWAKE_SUNRU_THIRD_REWARD",
         8537:"PT_DIAOCHAN_LOTTERY_DATA",
         8538:"ST_DIAOCHAN_LOTTERY_DATA",
         8539:"PT_DIAOCHAN_LOTTERY_GET_KEYS",
         8540:"ST_DIAOCHAN_LOTTERY_GET_KEYS",
         8541:"PT_DIAOCHAN_LOTTERY_LOTTERY",
         8542:"ST_DIAOCHAN_LOTTERY_LOTTERY",
         8543:"PT_DIAOCHAN_LOTTERY_MALL_BUY",
         8544:"ST_DIAOCHAN_LOTTERY_MALL_BUY",
         8545:"PT_MYSTERIOUS_TRADER_PRESENT",
         8546:"ST_MYSTERIOUS_TRADER_PRESENT",
         8547:"PT_ARENA_VOTE_DATA",
         8548:"ST_ARENA_VOTE_DATA",
         8549:"PT_ARENA_VOTE_VOTE",
         8550:"ST_ARENA_VOTE_VOTE",
         8551:"PT_SWIMMER_TRIALS_DATA",
         8552:"ST_SWIMMER_TRIALS_DATA",
         8553:"PT_SWIMMER_TRIALS_GET_REWARD",
         8554:"ST_SWIMMER_TRIALS_GET_REWARD",
         8555:"PT_DRAGON_BOAT_DATA",
         8556:"ST_DRAGON_BOAT_DATA",
         8557:"PT_DRAGON_BOAT_REWARD",
         8558:"ST_DRAGON_BOAT_REWARD",
         8559:"PT_DRAGON_BOAT_SET",
         8560:"ST_DRAGON_BOAT_SET",
         8561:"PT_ANNIVERSARY_DATA",
         8562:"ST_ANNIVERSARY_DATA",
         8563:"PT_ANNIVERSARY_VOTE_INFO",
         8564:"ST_ANNIVERSARY_VOTE_INFO",
         8565:"PT_ANNIVERSARY_VOTE",
         8566:"ST_ANNIVERSARY_VOTE",
         8567:"PT_ANNIVERSARY_BLESSING_COMMIT",
         8568:"ST_ANNIVERSARY_BLESSING_COMMIT",
         8569:"PT_ANNIVERSARY_BLESSING_REWARD",
         8570:"ST_ANNIVERSARY_BLESSING_REWARD",
         8571:"PT_ANNIVERSARY_TASK_REWARD",
         8572:"ST_ANNIVERSARY_TASK_REWARD",
         8573:"PT_ANNIVERSARY_JIGSAW_SOLVED",
         8574:"ST_ANNIVERSARY_JIGSAW_SOLVED",
         8575:"PT_ANNIVERSARY_BLESSING_RECORD",
         8576:"ST_ANNIVERSARY_BLESSING_RECORD",
         8577:"PT_ANNIVERSARY_MISSION_DATA",
         8578:"ST_ANNIVERSARY_MISSION_DATA",
         8579:"PT_ANNIVERSARY_MISSION_REWARD",
         8580:"ST_ANNIVERSARY_MISSION_REWARD",
         8581:"PT_ANNIVERSARY_MISSION_TOTAL_REWARD",
         8582:"ST_ANNIVERSARY_MISSION_TOTAL_REWARD",
         8583:"PT_KONGMING_DATA",
         8584:"ST_KONGMING_DATA",
         8585:"PT_KONGMING_FIRST",
         8586:"ST_KONGMING_FIRST",
         8587:"PT_KONGMING_WISH",
         8588:"ST_KONGMING_WISH",
         8589:"PT_KONGMING_REWARD",
         8590:"ST_KONGMING_REWARD",
         8591:"PT_KONGMING_CONFIRM",
         8592:"ST_KONGMING_CONFIRM",
         8593:"PT_ARENA_COMPETITION_DATA",
         8594:"ST_ARENA_COMPETITION_DATA",
         8595:"PT_ENTER_ARENA_COMPETITION",
         8596:"ST_ENTER_ARENA_COMPETITION",
         8597:"ST_ARENA_COMPTITION_PROCESS",
         8598:"PT_ARENA_COMPETITION_APPLY_FIGHT",
         8599:"ST_ARENA_COMPETITION_APPLY_FIGHT",
         8600:"ST_ARENA_COMPETITION_REWARD",
         8601:"PT_ARENA_COMPETITION_SUCCESSION",
         8602:"ST_ARENA_COMPETITION_SUCCESSION",
         8603:"PT_OLD_PLAYER_BACK_DATA",
         8604:"ST_OLD_PLAYER_BACK_DATA",
         8605:"PT_OLD_PLAYER_BACK_REWARD",
         8606:"ST_OLD_PLAYER_BACK_REWARD",
         8607:"PT_OLD_PLAYER_BACK_SIGNIN",
         8608:"ST_OLD_PLAYER_BACK_SIGNIN",
         8609:"PT_STRENGTHEN_CHENGONG_DATA",
         8610:"ST_STRENGTHEN_CHENGONG_DATA",
         8611:"PT_STRENGTHEN_CHENGONG_REWARD",
         8612:"ST_STRENGTHEN_CHENGONG_REWARD",
         8613:"PT_STRENGTHEN_CHENGONG_PUZZLE",
         8614:"ST_STRENGTHEN_CHENGONG_PUZZLE",
         8615:"PT_MONEY_TREE_DATA",
         8616:"ST_MONEY_TREE_DATA",
         8617:"PT_MONEY_TREE_ROLL",
         8618:"ST_MONEY_TREE_ROLL",
         8619:"PT_ALPACA_FINAL_REWARD",
         8620:"ST_ALPACA_FINAL_REWARD",
         8621:"PT_HELLDOOR_DATA",
         8622:"ST_HELLDOOR_DATA",
         8623:"PT_HELLDOOR_TASK_TAKE",
         8624:"ST_HELLDOOR_TASK_TAKE",
         8625:"PT_HELLDOOR_TASK_REWARD",
         8626:"ST_HELLDOOR_TASK_REWARD",
         8627:"PT_HELLDOOR_RESTORE",
         8628:"ST_HELLDOOR_RESTORE",
         8629:"PT_HELL_MAP_DATA",
         8630:"ST_HELL_MAP_DATA",
         8631:"PT_HELL_MAP_SUGGEST_CAMP",
         8632:"ST_HELL_MAP_SUGGEST_CAMP",
         8633:"PT_HELL_MAP_SELECT_CAMP",
         8634:"ST_HELL_MAP_SELECT_CAMP",
         8635:"PT_HELL_MAP_GET_TASK",
         8636:"ST_HELL_MAP_GET_TASK",
         8637:"PT_HELL_MAP_REFRESH_TASK",
         8638:"ST_HELL_MAP_REFRESH_TASK",
         8639:"PT_HELL_MAP_GET_TASK_REWARD",
         8640:"ST_HELL_MAP_GET_TASK_REWARD",
         8641:"PT_HELL_MAP_EXCHANGE",
         8642:"ST_HELL_MAP_EXCHANGE",
         8643:"PT_HELL_MAP_REPUTATION_REWARD",
         8644:"ST_HELL_MAP_REPUTATION_REWARD",
         8645:"PT_COLLECT_DONGZHUO_DATA",
         8646:"ST_COLLECT_DONGZHUO_DATA",
         8647:"PT_COLLECT_DONGZHUO_EXCHANGE",
         8648:"ST_COLLECT_DONGZHUO_EXCHANGE",
         8649:"PT_ACTIVITY_UNEQUIP_SPIRIT_DATA",
         8650:"ST_ACTIVITY_UNEQUIP_SPIRIT_DATA",
         8651:"PT_ACTIVITY_UNEQUIP_SPIRIT_REWARD",
         8652:"ST_ACTIVITY_UNEQUIP_SPIRIT_REWARD",
         8653:"PT_LOTTERY_DATA",
         8654:"ST_LOTTERY_DATA",
         8655:"PT_SALE_FASHION_BUY",
         8656:"ST_SALE_FASHION_BUY",
         8657:"PT_SALE_FASHION_DATA",
         8658:"ST_SALE_FASHION_DATA",
         8659:"PT_GP_OPEN_DATA",
         8660:"ST_GP_OPEN_DATA",
         8661:"PT_GP_OPEN_REWARD",
         8662:"ST_GP_OPEN_REWARD",
         8663:"PT_GP_CLOTH_EXCH_DATA",
         8664:"ST_GP_CLOTH_EXCH_DATA",
         8665:"PT_GP_CLOTH_EXCH",
         8666:"ST_GP_CLOTH_EXCH",
         8667:"PT_CATCH_GHOST_BUY_STEP",
         8668:"ST_CATCH_GHOST_BUY_STEP",
         8669:"PT_FLIP_CARD_DATA",
         8670:"ST_FLIP_CARD_DATA",
         8671:"PT_FLIP_CARD_START",
         8672:"ST_FLIP_CARD_START",
         8673:"PT_FLIP_CARD_CHANGE",
         8674:"ST_FLIP_CARD_CHANGE",
         8675:"PT_FLIP_CARD_REWARD",
         8676:"ST_FLIP_CARD_REWARD",
         8677:"PT_FLIP_CARD_STAR_BUY",
         8678:"ST_FLIP_CARD_STAR_BUY",
         8679:"PT_FLIP_CARD_STAR_REWARD",
         8680:"ST_FLIP_CARD_STAR_REWARD",
         8681:"PT_ZHOUTAI_PKKING_EXCHANGE",
         8682:"ST_ZHOUTAI_PKKING_EXCHANGE",
         8683:"PT_HALLOWMAS_DATA",
         8684:"ST_HALLOWMAS_DATA",
         8685:"PT_HALLOWMAS_VOTE",
         8686:"ST_HALLOWMAS_VOTE",
         8687:"PT_HALLOWMAS_EXCHANGE",
         8688:"ST_HALLOWMAS_EXCHANGE",
         8689:"PT_HALLOWMAS_GET_REWARD",
         8690:"ST_HALLOWMAS_GET_REWARD",
         8691:"PT_TRICK_DATA",
         8692:"ST_TRICK_DATA",
         8693:"PT_TRICK_CHANGE_ADV",
         8694:"ST_TRICK_CHANGE_ADV",
         8695:"PT_TRICK_SCARE",
         8696:"ST_TRICK_SCARE",
         8697:"PT_TRICK_PACIFY_HOUSEKEEPER",
         8698:"ST_TRICK_PACIFY_HOUSEKEEPER",
         8699:"PT_TRICK_GET_REWARD",
         8700:"ST_TRICK_GET_REWARD",
         8701:"ST_TRICK_RESULT",
         8702:"PT_SHOOT_DATA",
         8703:"ST_SHOOT_DATA",
         8704:"PT_SHOOT_RET",
         8705:"ST_SHOOT_RET",
         8706:"PT_SHOOT_REWARD_RECORD",
         8707:"ST_SHOOT_REWARD_RECORD",
         8708:"PT_FOODIE_DATA",
         8709:"ST_FOODIE_DATA",
         8710:"PT_FOODIE_FISHING",
         8711:"ST_FOODIE_FISHING",
         8712:"PT_FOODIE_EXCH",
         8713:"ST_FOODIE_EXCH",
         9144:"PT_FOODIE_STORY_REWARD",
         9145:"ST_FOODIE_STORY_REWARD",
         9146:"PT_FOODIE_SYNTH",
         9147:"ST_FOODIE_SYNTH",
         9148:"PT_FOODIE_PROGRESS",
         9149:"ST_FOODIE_PROGRESS",
         9150:"PT_FOODIE_PROGRESS_REWARD",
         9151:"ST_FOODIE_PROGRESS_REWARD",
         9152:"PT_FOODIE_PASS_DATA",
         9153:"ST_FOODIE_PASS_DATA",
         9168:"PT_GET_PLAYER_SECT_DATA_LIST",
         9169:"ST_GET_PLAYER_SECT_DATA_LIST",
         9170:"PT_SET_PLAYER_SECT_SOUL",
         9171:"ST_SET_PLAYER_SECT_SOUL",
         9172:"PT_SET_PLAYER_SECT_ACTIVE",
         9173:"ST_SET_PLAYER_SECT_ACTIVE",
         9174:"PT_GET_PLAYER_SECT_VAL_REWARD_DATA",
         9175:"ST_GET_PLAYER_SECT_VAL_REWARD_DATA",
         9176:"PT_GET_PLAYER_SECT_VAL_REWARD",
         9177:"ST_GET_PLAYER_SECT_VAL_REWARD",
         3414:"PT_SET_PLAYER_PRIVATE_CHAT",
         3415:"ST_SET_PLAYER_PRIVATE_CHAT",
         3416:"PT_GET_PLAYER_PRIVATE_CHAT_LIST",
         3417:"ST_GET_PLAYER_PRIVATE_CHAT_LIST",
         8714:"PT_DREAM_BAG_DATA",
         8715:"ST_DREAM_BAG_DATA",
         8716:"PT_DREAM_BAG_RECIEVE_GP",
         8717:"ST_DREAM_BAG_RECIEVE_GP",
         8718:"PT_DREAM_BAG_RECIEVE_BAG",
         8719:"ST_DREAM_BAG_RECIEVE_BAG",
         8720:"PT_DREAM_BAG_GIVE_BAG",
         8721:"ST_DREAM_BAG_GIVE_BAG",
         8722:"PT_DREAM_BAG_GET_BAG_REWARD",
         8723:"ST_DREAM_BAG_GET_BAG_REWARD",
         8724:"PT_NIGHTMARE_REWARD",
         8725:"ST_NIGHTMARE_REWARD",
         8726:"PT_DREAM_BATTLEFIELD_DATA",
         8727:"ST_DREAM_BATTLEFIELD_DATA",
         8728:"PT_DREAM_BATTLEFIELD_REWARD",
         8729:"ST_DREAM_BATTLEFIELD_REWARD",
         8730:"ST_NIGHTMARE_RESULT",
         8731:"PT_CLUE_DATA",
         8732:"ST_CLUE_DATA",
         8733:"PT_CLUE_FIND",
         8734:"ST_CLUE_FIND",
         8735:"PT_CLUE_REWARD",
         8736:"ST_CLUE_REWARD",
         8737:"PT_DINOSAUR_DATA",
         8738:"ST_DINOSAUR_DATA",
         8739:"PT_ADD_DINOSAUR_EGG",
         8740:"ST_ADD_DINOSAUR_EGG",
         8741:"PT_PICK_DINOSAUR_EGG",
         8742:"ST_PICK_DINOSAUR_EGG",
         8743:"PT_ENTER_DINOSAUR_COPY",
         8744:"ST_ENTER_DINOSAUR_COPY",
         8745:"PT_CRACK_DINOSAUR_EGG",
         8746:"ST_CRACK_DINOSAUR_EGG",
         8747:"PT_TAME_DINOSAUR_SOLDIER",
         8748:"ST_TAME_DINOSAUR_SOLDIER",
         8749:"PT_DINOSAUR_COPY_OUTPUT",
         8750:"ST_DINOSAUR_COPY_OUTPUT",
         8751:"ST_CRACK_DINOSAUR_EGG_ERR",
         8752:"ST_TAME_DINOSAUR_SOLDIER_ERR",
         8753:"PT_DINOSAUR_BUILD_CITY",
         8754:"ST_DINOSAUR_BUILD_CITY",
         8755:"PT_GET_BUILD_CITY_REWARD",
         8756:"ST_GET_BUILD_CITY_REWARD",
         8757:"PT_CATCH_DATA",
         8758:"ST_CATCH_DATA",
         8759:"PT_CATCH_COMMIT",
         8760:"ST_CATCH_COMMIT",
         8761:"PT_RECURRENCE_DATA",
         8762:"ST_RECURRENCE_DATA",
         8763:"PT_RECURRENCE_REWARD",
         8764:"ST_RECURRENCE_REWARD",
         8765:"PT_EGGS_DATA",
         8766:"ST_EGGS_DATA",
         8767:"PT_EGGS_CRACK",
         8768:"ST_EGGS_CRACK",
         8769:"PT_EGGS_EXCH",
         8770:"ST_EGGS_EXCH",
         8771:"PT_CLUE_NEXT_STEP",
         8772:"ST_CLUE_NEXT_STEP",
         8773:"PT_ORBMENT_BADGE_DATA",
         8774:"ST_ORBMENT_BADGE_DATA",
         8775:"PT_ORBMENT_BADGE_COND_REWARD",
         8776:"ST_ORBMENT_BADGE_COND_REWARD",
         8777:"PT_ORBMENT_BADGE_NUM_REWARD",
         8778:"ST_ORBMENT_BADGE_NUM_REWARD",
         8779:"PT_ORBMENT_BADGE_LOTTERY",
         8780:"ST_ORBMENT_BADGE_LOTTERY",
         8781:"PT_NATION_COMPENSATE_POP_DATA",
         8782:"ST_NATION_COMPENSATE_POP_DATA",
         30614:"PT_GET_BARBARIAN_CITY_DATA",
         30615:"ST_GET_BARBARIAN_CITY_DATA",
         30616:"PT_GET_BARBARIAN_CITY_EXCH",
         30617:"ST_GET_BARBARIAN_CITY_EXCH",
         30618:"PT_GET_BARBARIAN_CITY_TASK_REWARD",
         30619:"ST_GET_BARBARIAN_CITY_TASK_REWARD",
         30620:"PT_GET_BARBARIAN_CITY_PROGRESS_REWARD",
         30621:"ST_GET_BARBARIAN_CITY_PROGRESS_REWARD",
         30622:"PT_BARBARIAN_CITY_LOTTERY",
         30623:"ST_BARBARIAN_CITY_LOTTERY",
         8783:"PT_NATION_COMPENSATE_POP_GET",
         8784:"ST_NATION_COMPENSATE_POP_GET",
         8785:"PT_PINK_BAG_DATA",
         8786:"ST_PINK_BAG_DATA",
         8787:"PT_PINK_BAG_HANG",
         8788:"ST_PINK_BAG_HANG",
         8789:"PT_PINK_BAG_GET_REWARD",
         8790:"ST_PINK_BAG_GET_REWARD",
         8791:"PT_PINK_BAG_GET_DAY",
         8792:"ST_PINK_BAG_GET_DAY",
         8793:"ST_DRAGON_SHIP_DATA",
         8800:"PT_LOGIN_DRAGON_DATA",
         8801:"ST_LOGIN_61_REWARD",
         8802:"PT_LOGIN_61_REWARD",
         8803:"PT_MAKE_DUMPLING",
         8804:"ST_MAKE_DUMPLING",
         8805:"ST_PLAY_DRAGON_SHIP",
         8806:"PT_PLAY_DRAGON_SHIP",
         8807:"ST__DRAGON_SHIP_RESULT",
         8808:"ST_WASTE_FOR_DRAGON_SHIP",
         8809:"PT_WASTE_FOR_DRAGON_SHIP",
         8816:"PT_DUMPLING_PRPDUCT",
         8817:"ST_DUMPLING_PRPDUCT",
         8818:"PT_THROW_DUMPLING",
         8819:"ST_THROW_DUMPLING",
         8820:"PT_THROW_DUMPLING_REWARD",
         8821:"ST_THROW_DUMPLING_REWARD",
         8822:"PT_THROW_DUMPLING_INFO",
         8823:"ST_THROW_DUMPLING_INFO",
         8824:"PT_WEEK_CHARGE_ACTIVITY_STATUS",
         8825:"ST_WEEK_CHARGE_ACTIVITY_STATUS",
         8826:"PT_WEEK_GET_CHARGE_ACTIVITY_REWARD",
         8827:"ST_WEEK_GET_CHARGE_ACTIVITY_REWARD",
         8834:"PT_SOLA_TERM_GIFT_BAG_DATA",
         8835:"ST_SOLA_TERM_GIFT_BAG_DATA",
         8836:"ST_ITEM_MONITOR_DATA",
         8837:"PT_GET_FIX_GUN_DATA",
         8838:"ST_GET_FIX_GUN_DATA",
         8839:"PT_FIX_GUN_LOTTERY",
         8840:"ST_FIX_GUN_LOTTERY",
         8841:"PT_FIX_GUN_EXCH",
         8842:"ST_FIX_GUN_EXCH",
         8843:"PT_FIX_GUN_EXCH_REMAINING_SOUL",
         8844:"ST_FIX_GUN_EXCH_REMAINING_SOUL",
         8845:"PT_FIX_GUN_BIG_REWARD",
         8846:"ST_FIX_GUN_BIG_REWARD",
         8847:"PT_GET_VETERAN_RETURN_DATA",
         8848:"ST_GET_VETERAN_RETURN_DATA",
         8849:"PT_GET_VETERAN_RETURN_REWARD",
         8850:"ST_GET_VETERAN_RETURN_REWARD",
         9178:"PT_GET_VETERAN_RETURN_LONG_DATA",
         9179:"ST_GET_VETERAN_RETURN_LONG_DATA",
         9180:"PT_GET_VETERAN_RETURN_LONG_REWARD",
         9181:"ST_GET_VETERAN_RETURN_LONG_REWARD",
         9182:"PT_GET_VETERAN_RETURN_LONG_SOUL",
         9183:"ST_GET_VETERAN_RETURN_LONG_SOUL",
         9184:"PT_GET_VETERAN_RETURN_LONG_MISSION_REWARD",
         9185:"ST_GET_VETERAN_RETURN_LONG_MISSION_REWARD",
         9410:"PT_VETERAN_RETURN_LONG_SIGN",
         9411:"ST_VETERAN_RETURN_LONG_SIGN",
         9412:"PT_VETERAN_RETURN_LONG_SCORE",
         9413:"ST_VETERAN_RETURN_LONG_SCORE",
         9414:"PT_VETERAN_RETURN_LONG_FUND",
         9415:"ST_VETERAN_RETURN_LONG_FUND",
         8851:"PT_GET_DRIVE_YEAR_BEAST_DATA",
         8852:"ST_GET_DRIVE_YEAR_BEAST_DATA",
         8853:"PT_DRIVE_YEAR_BEAST_TASK_REWARD",
         8854:"ST_DRIVE_YEAR_BEAST_TASK_REWARD",
         8855:"PT_DRIVE_YEAR_BEAST_TASK_REFRESH",
         8856:"ST_DRIVE_YEAR_BEAST_TASK_REFRESH",
         8857:"PT_DRIVE_YEAR_BEAST_EXCH",
         8858:"ST_DRIVE_YEAR_BEAST_EXCH",
         8859:"PT_DRIVE_YEAR_BEAST_BEAST",
         8860:"ST_DRIVE_YEAR_BEAST_BEAST",
         8861:"PT_DRIVE_YEAR_BEAST_BEAST_REWARD",
         8862:"ST_DRIVE_YEAR_BEAST_BEAST_REWARD",
         8863:"PT_DRIVE_YEAR_BEAST_BEAST_RESET",
         8864:"ST_DRIVE_YEAR_BEAST_BEAST_RESET",
         9186:"PT_GET_FURNACE_FIRE",
         9187:"ST_GET_FURNACE_FIRE",
         9188:"PT_GET_FURNACE_FASTER",
         9189:"ST_GET_FURNACE_FASTER",
         9226:"PT_DRIVE_YEAR_BEAST_EXPLORE_CANCEL",
         9227:"ST_DRIVE_YEAR_BEAST_EXPLORE_CANCEL",
         9228:"PT_UPDATE_SOUL_CASTING_BAG",
         9229:"ST_UPDATE_SOUL_CASTING_BAG",
         9230:"PT_SOUL_CASTING_UP",
         9231:"ST_SOUL_CASTING_UP",
         9232:"PT_SOUL_CASTING_LOTTERY",
         9233:"ST_SOUL_CASTING_LOTTERY",
         9234:"PT_SOUL_CASTING_EXCHANGE",
         9235:"ST_SOUL_CASTING_EXCHANGE",
         9236:"PT_GET_PLAYER_SOUL_CASTING_DATA",
         9237:"ST_GET_PLAYER_SOUL_CASTING_DATA",
         9288:"PT_TAOYUAN_BENEFIT_GET_DATA",
         9289:"ST_TAOYUAN_BENEFIT_GET_DATA",
         9290:"PT_TAOYUAN_BENEFIT_ONLINE_REWARD",
         9291:"ST_TAOYUAN_BENEFIT_ONLINE_REWARD",
         9292:"PT_TAOYUAN_BENEFIT_DAY_REWARD",
         9293:"ST_TAOYUAN_BENEFIT_DAY_REWARD",
         9294:"PT_TAOYUAN_BENEFIT_UP",
         9295:"ST_TAOYUAN_BENEFIT_UP",
         9296:"PT_TAOYUAN_BENEFIT_RETRO",
         9297:"ST_TAOYUAN_BENEFIT_RETRO",
         9308:"PT_GET_CHANGCHENG_DATA",
         9309:"ST_GET_CHANGCHENG_DATA",
         9310:"PT_CHANGCHENG_ONLINE_REWARD",
         9311:"ST_CHANGCHENG_ONLINE_REWARD",
         9312:"PT_CHANGCHENG_DODATE",
         9313:"ST_CHANGCHENG_DODATE",
         9314:"PT_CHANGCHENG_PRO_REWARD",
         9315:"ST_CHANGCHENG_PRO_REWARD",
         9316:"PT_CHANGCHENG_GEZI",
         9317:"ST_CHANGCHENG_GEZI",
         9477:"PT_CHANGCHENG_SIGN_REWARD",
         9478:"ST_CHANGCHENG_SIGN_REWARD",
         9479:"PT_CHANGCHENG_SIGN_RETRO",
         9480:"ST_CHANGCHENG_SIGN_RETRO",
         9328:"PT_GET_ENHANCE_TREASURE_DATA",
         9329:"ST_GET_ENHANCE_TREASURE_DATA",
         9330:"PT_GET_ENHANCE_TREASURE_REWARD",
         9331:"ST_GET_ENHANCE_TREASURE_REWARD",
         9446:"PT_PLATFORM_COMMANDER_DATA",
         9447:"ST_PLATFORM_COMMANDER_DATA",
         9448:"PT_PLATFORM_COMMANDER_SELECT_BIG",
         9449:"ST_PLATFORM_COMMANDER_SELECT_BIG",
         9450:"PT_PLATFORM_COMMANDER_LOTTERY",
         9451:"ST_PLATFORM_COMMANDER_LOTTERY",
         9452:"PT_PLATFORM_COMMANDER_TASK_REWARD",
         9453:"ST_PLATFORM_COMMANDER_TASK_REWARD",
         9454:"PT_PLATFORM_COMMANDER_B_REWARD",
         9455:"ST_PLATFORM_COMMANDER_B_REWARD",
         9456:"PT_GET_DOUBLE_PASS_DATA",
         9457:"ST_GET_DOUBLE_PASS_DATA",
         9458:"PT_DOUBLE_PASS_REWARD",
         9459:"ST_DOUBLE_PASS_REWARD",
         9238:"PT_SHOOT_EXCH",
         9239:"ST_SHOOT_EXCH",
         9240:"ST_CHARGE_LOG_DATE",
         9318:"PT_GET_MOON_REUNION_DATA",
         9319:"ST_GET_MOON_REUNION_DATA",
         9320:"PT_MOON_REUNION_SIGN_REWARD",
         9321:"ST_MOON_REUNION_SIGN_REWARD",
         9322:"PT_MOON_REUNION_DENGLONG",
         9323:"ST_MOON_REUNION_DENGLONG",
         9324:"PT_MOON_REUNION_ANSWER",
         9325:"ST_MOON_REUNION_ANSWER",
         9326:"PT_MOON_REUNION_EXCH",
         9327:"ST_MOON_REUNION_EXCH",
         9474:"PT_MOON_REUNION_FLIP",
         9475:"ST_MOON_REUNION_FLIP",
         9481:"PT_GET_RECOMMEND_SKILL",
         9482:"ST_GET_RECOMMEND_SKILL",
         9350:"PT_FIVE_YEAR_ACTUAL_ITEM_DATA",
         9351:"ST_FIVE_YEAR_ACTUAL_ITEM_DATA",
         9352:"PT_FIVE_YEAR_ACTUAL_ITEM",
         9353:"ST_FIVE_YEAR_ACTUAL_ITEM",
         9354:"PT_FIVE_YEAR_ACTUAL_ITEM_REWARD",
         9355:"ST_FIVE_YEAR_ACTUAL_ITEM_REWARD",
         9428:"PT_GET_CHARGE_GIFT_DATA",
         9429:"ST_GET_CHARGE_GIFT_DATA",
         9430:"PT_GET_CHARGE_GIFT_REWARD",
         9431:"ST_GET_CHARGE_GIFT_REWARD",
         9472:"PT_DOUBLE_PASS_SET",
         9473:"ST_DOUBLE_PASS_SET",
         8865:"PT_GET_VETERAN_RETURN_CHIVALROUS_REWARD",
         8866:"ST_GET_VETERAN_RETURN_CHIVALROUS_REWARD",
         8867:"PT_LOTTERY_PROGRESS_REWARD",
         8868:"ST_LOTTERY_PROGRESS_REWARD",
         8869:"PT_GET_OLD_ITEM_EXCHANGE_DATA",
         8870:"ST_GET_OLD_ITEM_EXCHANGE_DATA",
         8871:"PT_OLD_ITEM_EXCHANGE",
         8872:"ST_OLD_ITEM_EXCHANGE",
         8873:"PT_GET_BUILD_PLATFORM_DATA",
         8874:"ST_GET_BUILD_PLATFORM_DATA",
         8875:"PT_BUILD_PLATFORM",
         8876:"ST_BUILD_PLATFORM",
         8877:"PT_BUILD_PLATFORM_REDUCE_TIME",
         8878:"ST_BUILD_PLATFORM_REDUCE_TIME",
         8879:"PT_GET_BUILD_PLATFORM_REWARD",
         8880:"ST_GET_BUILD_PLATFORM_REWARD",
         8881:"PT_BUILD_PLATFORM_EXCH",
         8882:"ST_BUILD_PLATFORM_EXCH",
         8883:"PT_BUILD_PLATFORM_TOAST",
         8884:"ST_BUILD_PLATFORM_TOAST",
         8885:"PT_BUILD_PLATFORM_TOAST_REWARD",
         8886:"ST_BUILD_PLATFORM_TOAST_REWARD",
         8889:"PT_GET_WEEK_CARD_DATA",
         8890:"ST_GET_WEEK_CARD_DATA",
         8891:"PT_GET_WEEK_CARD_REWARD",
         8892:"ST_GET_WEEK_CARD_REWARD",
         8893:"PT_WEEK_CARD_RETRO",
         8894:"ST_WEEK_CARD_RETRO",
         8895:"PT_WEEK_CARD_OPEN",
         8896:"ST_WEEK_CARD_OPEN",
         9201:"PT_SET_WEEK_CARD_WINDOW_STATE",
         9202:"ST_SET_WEEK_CARD_WINDOW_STATE",
         9190:"PT_GET_CRYSTAL_CARD_DATA",
         9191:"ST_GET_CRYSTAL_CARD_DATA",
         9192:"PT_GET_CRYSTAL_CARD_REWARD",
         9193:"ST_GET_CRYSTAL_CARD_REWARD",
         9194:"PT_CRYSTAL_CARD_RETRO",
         9195:"ST_CRYSTAL_CARD_RETRO",
         9196:"PT_CRYSTAL_CARD_OPEN",
         9197:"ST_CRYSTAL_CARD_OPEN",
         9198:"PT_SET_CRYSTAL_WINDOW_STATE",
         8891:"PT_GET_CLOUD_CITY_TRIAL_DATA",
         8892:"ST_GET_CLOUD_CITY_TRIAL_DATA",
         8893:"PT_CLOUD_CITY_TRIAL",
         8894:"ST_CLOUD_CITY_TRIAL",
         8895:"PT_GET_CLOUD_CITY_TRIAL_REWARD",
         8896:"ST_GET_CLOUD_CITY_TRIAL_REWARD",
         9199:"PT_GET_CLOUD_CITY_REWARD",
         9200:"ST_GET_CLOUD_CITY_REWARD",
         3404:"PT_GET_RETURN_INVITES_DATA",
         3405:"ST_GET_RETURN_INVITES_DATA",
         3406:"PT_GET_RETURN_INVITES_TASK_REWARD",
         3407:"ST_GET_RETURN_INVITES_TASK_REWARD",
         3408:"PT_GET_RETURN_INVITES_REWARD",
         3409:"ST_GET_RETURN_INVITES_REWARD",
         3410:"PT_GET_RETURN_INVITES_CANCLE",
         3411:"ST_GET_RETURN_INVITES_CANCLE",
         3412:"PT_GET_INVITE_CHARGE_REWARD",
         3413:"ST_GET_INVITE_CHARGE_REWARD",
         8903:"ST_GET_PK_KING_SUSPECT_LIST",
         8904:"ST_GET_TOTAOL_MONITOR_DATA",
         8910:"ST_GET_ACTIVITY_DATA",
         8911:"PT_KONGMING_EXTRA_REWARD",
         8912:"ST_KONGMING_EXTRA_REWARD",
         8913:"PT_LANGLIANG_STORY_REWARD",
         8914:"ST_LANGLIANG_STORY_REWARD",
         8915:"PT_SPRING_BONUS_RETRO_FREE",
         8916:"ST_SPRING_BONUS_RETRO_FREE",
         8917:"ST_DIE_OF_PAST_TIME",
         8918:"PT_GET_RED_LINE_DATA",
         8919:"ST_GET_RED_LINE_DATA",
         8920:"PT_RED_LINE_WEAVE",
         8921:"ST_RED_LINE_WEAVE",
         8922:"PT_RED_LINE_WEAVE_REWARD",
         8923:"ST_RED_LINE_WEAVE_REWARD",
         8924:"PT_RED_LINE_LINK",
         8925:"ST_RED_LINE_LINK",
         8926:"PT_RED_LINE_LINK_REWARD",
         8927:"ST_RED_LINE_LINK_REWARD",
         8933:"PT_GET_AUTUMN_HARVEST_FRUIT_TASK_DATA",
         8934:"ST_GET_AUTUMN_HARVEST_FRUIT_TASK_DATA",
         8935:"PT_GET_AUTUMN_HARVEST_FRUIT_TASK_REWARD",
         8936:"ST_GET_AUTUMN_HARVEST_FRUIT_TASK_REWARD",
         8937:"PT_GET_AUTUMN_HARVEST_FRUIT_EXCH_DATA",
         8938:"ST_GET_AUTUMN_HARVEST_FRUIT_EXCH_DATA",
         8939:"PT_GET_AUTUMN_HARVEST_FRUIT_EXCH",
         8940:"ST_GET_AUTUMN_HARVEST_FRUIT_EXCH",
         8941:"PT_SOUL_STAGE_PAY_DATA",
         8942:"ST_SOUL_STAGE_PAY_DATA",
         8943:"PT_SOUL_STAGE_PAY",
         8944:"ST_SOUL_STAGE_PAY",
         8945:"PT_SOUL_STAGE_PAY_RENEWAL",
         8946:"ST_SOUL_STAGE_PAY_RENEWAL",
         8947:"PT_GET_RESCUE_GHOST_DATA",
         8948:"ST_GET_RESCUE_GHOST_DATA",
         8949:"PT_GET_RESCUE_GHOST_GO",
         8950:"ST_GET_RESCUE_GHOST_GO",
         8951:"PT_GET_RESCUE_GHOST_RANDOM",
         8952:"ST_GET_RESCUE_GHOST_RANDOM",
         8953:"PT_GET_RESCUE_GHOST_RANDOM_REWARD",
         8954:"ST_GET_RESCUE_GHOST_RANDOM_REWARD",
         8955:"PT_SET_NEW_CITY_TYPE",
         8956:"PT_GET_BEAST_RANK_LIST",
         8957:"ST_GET_BEAST_RANK_LIST",
         8958:"PT_GET_BEAST_RANK_DATA",
         8959:"ST_GET_BEAST_RANK_DATA",
         8960:"PT_BEAST_RANK_TASK_REWARD",
         8961:"ST_BEAST_RANK_TASK_REWARD",
         8962:"PT_BEAST_RANK_EXCH",
         8963:"ST_BEAST_RANK_EXCH",
         8964:"PT_GET_DEITY_WEAPON_LOTTERY_DATA",
         8965:"ST_GET_DEITY_WEAPON_LOTTERY_DATA",
         8966:"PT_DEITY_WEAPON_LOTTERY_SELECT",
         8967:"ST_DEITY_WEAPON_LOTTERY_SELECT",
         8968:"PT_DEITY_WEAPON_LOTTERY",
         8969:"ST_DEITY_WEAPON_LOTTERY",
         8974:"PT_GET_RESCUE_GHOST_RESET",
         8975:"ST_GET_RESCUE_GHOST_RESET",
         8976:"PT_DESTINY_TRIAL_FRIEND_DATA",
         8977:"ST_DESTINY_TRIAL_FRIEND_DATA",
         8978:"PT_DESTINY_TRIAL_FRIEND_GIVE",
         8979:"ST_DESTINY_TRIAL_FRIEND_GIVE",
         8980:"PT_DESTINY_TRIAL_FRIEND_EXP",
         8981:"ST_DESTINY_TRIAL_FRIEND_EXP",
         8982:"PT_DEITY_WEAPON_LOTTERY_EXCH",
         8983:"ST_DEITY_WEAPON_LOTTERY_EXCH",
         8984:"PT_GHOST_PRACTICE_DATA",
         8985:"ST_GHOST_PRACTICE_DATA",
         8986:"PT_GHOST_PRACTICE",
         8987:"ST_GHOST_PRACTICE",
         8988:"PT_GHOST_PRACTICE_TRANSFORM",
         8989:"ST_GHOST_PRACTICE_TRANSFORM",
         8990:"PT_GHOST_PRACTICE_SELECT",
         8991:"ST_GHOST_PRACTICE_SELECT",
         9164:"PT_MARK_FRIEND_NOTES",
         9165:"ST_MARK_FRIEND_NOTES",
         9166:"PT_GP_FASHION_NEXT_PAGE",
         9167:"ST_GP_FASHION_NEXT_PAGE",
         8992:"ST_FIREWORDS_BROCAST",
         8993:"PT_NEW_YEAR_GREETING",
         8994:"ST_NEW_YEAR_GREETING",
         8995:"ST_NEW_YEAR_RED_PACKET_START",
         8996:"PT_NEW_YEAR_RED_PACKET_PICK",
         8997:"ST_NEW_YEAR_RED_PACKET_PICK",
         8998:"PT_AUTUMN_HARVEST_FRUIT_RANDOM",
         8999:"ST_AUTUMN_HARVEST_FRUIT_RANDOM",
         9000:"PT_AUTUMN_HARVEST_FRUIT_RANDOM_REWARD",
         9001:"ST_AUTUMN_HARVEST_FRUIT_RANDOM_REWARD",
         9002:"ST_CITY_BONFIRE_WINE_STATUS",
         9003:"ST_CITY_BONFIRE_WINE_PROGRESS",
         9004:"PT_CITY_BONFIRE_WINE_REWARD",
         9005:"ST_CITY_BONFIRE_WINE_REWARD",
         9006:"PT_CITY_BONFIRE_ASK_DATA",
         9007:"ST_CITY_BONFIRE_ASK_DATA",
         9008:"PT_CITY_BONFIRE_ASK_ANSWER",
         9009:"ST_CITY_BONFIRE_ASK_ANSWER",
         9010:"PT_CITY_BONFIRE_ASK_RANK",
         9011:"ST_CITY_BONFIRE_ASK_RANK",
         9012:"PT_CITY_BONFIRE_TOAST_DATA",
         9013:"ST_CITY_BONFIRE_TOAST_DATA",
         9014:"PT_CITY_BONFIRE_TOAST_REWARD",
         9015:"ST_CITY_BONFIRE_TOAST_REWARD",
         9016:"PT_CITY_BONFIRE_TOAST",
         9017:"ST_CITY_BONFIRE_TOAST",
         9018:"PT_SOUL_STAGE_PAY_NORMAL_DATA",
         9019:"ST_SOUL_STAGE_PAY_NORMAL_DATA",
         6671:"PT_SOUL_STAGE_BUY_QUALITY",
         6672:"ST_SOUL_STAGE_BUY_QUALITY",
         9020:"PT_SOUL_STAGE_PAY_NORMAL",
         9021:"ST_SOUL_STAGE_PAY_NORMAL",
         9022:"PT_PLAYER_BIND_PHONE",
         9023:"PT_PLAYER_BIND_PHONE_REWARD",
         9024:"ST_PLAYER_BIND_PHONE_REWARD",
         9025:"PT_GET_PASS_MISS_DATA",
         9026:"ST_GET_PASS_MISS_DATA",
         9027:"PT_PASS_MISS_RETRIEVE",
         9028:"ST_PASS_MISS_RETRIEVE",
         9029:"ST_MARK_PK_SOUL_INFO",
         9030:"PT_GET_MENTAL_METHOD_BAG",
         9031:"ST_GET_MENTAL_METHOD_BAG",
         9032:"PT_MENTAL_METHOD_LEARN",
         9033:"ST_MENTAL_METHOD_LEARN",
         9034:"PT_MENTAL_METHOD_CHANGE",
         9035:"ST_MENTAL_METHOD_CHANGE",
         9036:"PT_MENTAL_METHOD_STRONG",
         9037:"ST_MENTAL_METHOD_STRONG",
         9038:"PT_MENTAL_METHOD_DECOMPOSE",
         9039:"ST_MENTAL_METHOD_DECOMPOSE",
         9040:"PT_MENTAL_METHOD_EXPLOIT",
         9041:"ST_MENTAL_METHOD_EXPLOIT",
         9042:"PT_GET_MENTAL_METHOD_MATERIAL_BAG",
         9043:"ST_GET_MENTAL_METHOD_MATERIAL_BAG",
         9044:"PT_GET_MENTAL_METHOD_DATA",
         9045:"ST_GET_MENTAL_METHOD_DATA",
         9203:"PT_MENTAL_METHOD_UNEQUIP",
         9204:"ST_MENTAL_METHOD_UNEQUIP",
         9046:"PT_COLLECT_DONGZHUO_GET_REWARD",
         9047:"ST_COLLECT_DONGZHUO_GET_REWARD",
         9048:"PT_GET_ACTIVITY_OPEN_DATA",
         9049:"ST_GET_ACTIVITY_OPEN_DATA",
         9050:"PT_SET_ACTIVITY_OPEN",
         9051:"PT_MENTAL_METHOD_MATERIAL_COMPOSE",
         9052:"ST_MENTAL_METHOD_MATERIAL_COMPOSE",
         9224:"PT_MENTAL_METHOD_MATERAL_SPLIT",
         9225:"ST_MENTAL_METHOD_MATERAL_SPLIT",
         9432:"PT_SET_MENTAL_METHOD_AUTO",
         9433:"ST_SET_MENTAL_METHOD_AUTO",
         9053:"PT_GET_TRAINING_CAMP_DATA",
         9054:"ST_GET_TRAINING_CAMP_DATA",
         9055:"PT_GET_TRAINING_CAMP_TASK_REWARD",
         9056:"ST_GET_TRAINING_CAMP_TASK_REWARD",
         9057:"PT_GET_TRAINING_CAMP_SCORE_REWARD",
         9058:"ST_GET_TRAINING_CAMP_SCORE_REWARD",
         9219:"PT_GET_WOMAN_DAY_DATA",
         9220:"ST_GET_WOMAN_DAY_DATA",
         9221:"PT_GET_WOMAN_DAY_BUFF",
         9222:"ST_GET_WOMAN_DAY_BUFF",
         9247:"PT_AUTUMN_HARVEST_FRUIT_SIGN_REWARED",
         9248:"ST_AUTUMN_HARVEST_FRUIT_SIGN_REWARED",
         9249:"PT_PASS_LINE_NEXT_POINT",
         9250:"ST_PASS_LINE_NEXT_POINT",
         9251:"PT_PASS_LINE_SET_SOUL",
         9252:"ST_PASS_LINE_SET_SOUL",
         9253:"PT_PASS_LINE_SELECT_BUFF",
         9254:"ST_PASS_LINE_SELECT_BUFF",
         9255:"PT_PASS_LINE_RECOVER",
         9256:"ST_PASS_LINE_RECOVER",
         9257:"PT_PASS_LINE_RESET",
         9258:"ST_PASS_LINE_RESET",
         9259:"PT_TAOBAO_PLAN_GET_DATA",
         9260:"ST_TAOBAO_PLAN_GET_DATA",
         9261:"PT_TAOBAO_PLAN_PLANT",
         9262:"ST_TAOBAO_PLAN_PLANT",
         9263:"PT_TAOBAO_PLAN_PRO_REWARD",
         9264:"ST_TAOBAO_PLAN_PRO_REWARD",
         9265:"PT_TAOBAO_PLAN_HARVEST",
         9266:"ST_TAOBAO_PLAN_HARVEST",
         9267:"PT_TAOBAO_PLAN_FEED",
         9268:"ST_TAOBAO_PLAN_FEED",
         9269:"PT_TAOBAO_PLAN_REFRESH_TASK",
         9270:"ST_TAOBAO_PLAN_REFRESH_TASK",
         9271:"PT_TAOBAO_PLAN_DISPATCH_SOUL",
         9272:"ST_TAOBAO_PLAN_DISPATCH_SOUL",
         9273:"PT_TAOBAO_PLAN_TASK_REWARD",
         9274:"ST_TAOBAO_PLAN_TASK_REWARD",
         9275:"PT_TAOBAO_PLAN_WISH",
         9276:"ST_TAOBAO_PLAN_WISH",
         9278:"PT_TAOBAO_PLAN_LOTTERY",
         9279:"ST_TAOBAO_PLAN_LOTTERY",
         9280:"PT_TAOBAO_PLAN_DRAW_EXCH",
         9281:"ST_TAOBAO_PLAN_DRAW_EXCH",
         9282:"PT_TAOBAO_PLAN_DRAW_REWARD",
         9283:"ST_TAOBAO_PLAN_DRAW_REWARD",
         9284:"PT_DRIFT_BOTTLE_GET_DATA",
         9285:"ST_DRIFT_BOTTLE_GET_DATA",
         9286:"PT_DRIFT_BOTTLE_REWARD",
         9287:"ST_DRIFT_BOTTLE_REWARD",
         9298:"PT_SEVEN_SIGN_GET_DATA",
         9299:"ST_SEVEN_SIGN_GET_DATA",
         9300:"PT_SEVEN_SIGN_BUY",
         9301:"ST_SEVEN_SIGN_BUY",
         9302:"PT_SEVEN_SIGN_REWARD",
         9303:"ST_SEVEN_SIGN_REWARD",
         9304:"PT_GET_MAOXIANQIYUE_DATA",
         9305:"ST_GET_MAOXIANQIYUE_DATA",
         9306:"PT_MAOXIANQIYUE_REWARD",
         9307:"ST_MAOXIANQIYUE_REWARD",
         9332:"PT_GET_FIVE_YEAR_FIRE_DATA",
         9333:"ST_GET_FIVE_YEAR_FIRE_DATA",
         9334:"PT_FIVE_YEAR_FIRE_ONLINE_REWARD",
         9335:"ST_FIVE_YEAR_FIRE_ONLINE_REWARD",
         9336:"PT_FIVE_YEAR_FIRE_ONLINE_DONATE",
         9337:"ST_FIVE_YEAR_FIRE_ONLINE_DONATE",
         9338:"PT_FIVE_YEAR_FIRE_PROGRESS_REWARD",
         9339:"ST_FIVE_YEAR_FIRE_PROGRESS_REWARD",
         9340:"PT_FIVE_YEAR_FIRE_TASK_DISPATCH",
         9341:"ST_FIVE_YEAR_FIRE_TASK_DISPATCH",
         9342:"PT_FIVE_YEAR_FIRE_TASK_REWARD",
         9343:"ST_FIVE_YEAR_FIRE_TASK_REWARD",
         9344:"PT_FIVE_YEAR_FIRE_LOTTERY",
         9345:"ST_FIVE_YEAR_FIRE_LOTTERY",
         9346:"PT_FIVE_YEAR_ADVENTURE_GET_DATA",
         9347:"ST_FIVE_YEAR_ADVENTURE_GET_DATA",
         9348:"PT_FIVE_YEAR_ADVENTURE_REWARD",
         9349:"ST_FIVE_YEAR_ADVENTURE_REWARD",
         9356:"PT_PEERLESS_SOUL_AD_DATA",
         9357:"ST_PEERLESS_SOUL_AD_DATA",
         9358:"PT_PEERLESS_SOUL_AD_CHECK",
         9359:"ST_PEERLESS_SOUL_AD_CHECK",
         9360:"PT_GET_WILD_HUNTER_DATA",
         9361:"ST_GET_WILD_HUNTER_DATA",
         9362:"PT_WILD_HUNTER_CALL",
         9363:"ST_WILD_HUNTER_CALL",
         9364:"PT_WILD_HUNTER_ABANDON",
         9365:"ST_WILD_HUNTER_ABANDON",
         9366:"PT_WILD_HUNTER_ENTER_PASS",
         9367:"ST_WILD_HUNTER_ENTER_PASS",
         9368:"PT_WILD_HUNTER_SHARE",
         9369:"ST_WILD_HUNTER_SHARE",
         9370:"PT_WILD_HUNTER_SHARE_LIST",
         9371:"ST_WILD_HUNTER_SHARE_LIST",
         9372:"PT_WILD_HUNTER_RANK",
         9373:"ST_WILD_HUNTER_RANK",
         9374:"PT_WILD_HUNTER_EXCH",
         9375:"ST_WILD_HUNTER_EXCH",
         9376:"PT_WILD_HUNTER_FRIEND_LIST",
         9377:"ST_WILD_HUNTER_FRIEND_LIST",
         9378:"PT_GET_SIGN_GIFT_DATA",
         9379:"ST_GET_SIGN_GIFT_DATA",
         9380:"PT_SIGN_GIFT_REWARD",
         9381:"ST_SIGN_GIFT_REWARD",
         9382:"PT_SIGN_GIFT_RETRO",
         9383:"ST_SIGN_GIFT_RETRO",
         9392:"PT_DRAW_LOTS_PRO_REWARD",
         9393:"ST_DRAW_LOTS_PRO_REWARD",
         9394:"PT_NEW_YEAR_GET_DATA",
         9395:"ST_NEW_YEAR_GET_DATA",
         9396:"PT_NEW_YEAR_SIGN_REWARD",
         9397:"ST_NEW_YEAR_SIGN_REWARD",
         9398:"PT_NEW_YEAR_SIGN_RETRO",
         9399:"ST_NEW_YEAR_SIGN_RETRO",
         9400:"PT_NEW_YEAR_LOTTERY",
         9401:"ST_NEW_YEAR_LOTTERY",
         9402:"PT_NEW_YEAR_PRO_REWARD",
         9403:"ST_NEW_YEAR_PRO_REWARD",
         9404:"PT_NEW_YEAR_FRIEND_LIST",
         9405:"ST_NEW_YEAR_FRIEND_LIST",
         9406:"PT_NEW_YEAR_FRIEND_SEND",
         9407:"ST_NEW_YEAR_FRIEND_SEND",
         9408:"PT_NEW_YEAR_FRIEND_SHARED_LIST",
         9409:"ST_NEW_YEAR_FRIEND_SHARED_LIST",
         9416:"PT_GET_LANTERN_FESTIVAL_DATA",
         9417:"ST_GET_LANTERN_FESTIVAL_DATA",
         9418:"PT_GET_LANTERN_FESTIVAL_SIGN_REWARD",
         9419:"ST_GET_LANTERN_FESTIVAL_SIGN_REWARD",
         9420:"PT_GET_LANTERN_FESTIVAL_SIGN_RETRO",
         9421:"ST_GET_LANTERN_FESTIVAL_SIGN_RETRO",
         9422:"PT_GET_LANTERN_FESTIVAL_TASK_REWARD",
         9423:"ST_GET_LANTERN_FESTIVAL_TASK_REWARD",
         9424:"PT_GET_LANTERN_FESTIVAL_SYNTH",
         9425:"ST_GET_LANTERN_FESTIVAL_SYNTH",
         9426:"PT_GET_LANTERN_FESTIVAL_LOTTERY",
         9427:"ST_GET_LANTERN_FESTIVAL_LOTTERY",
         9434:"PT_GET_FULI_CENTER_DATA",
         9435:"ST_GET_FULI_CENTER_DATA",
         9436:"PT_FULI_CENTER_SIGN_REWARD",
         9437:"ST_FULI_CENTER_SIGN_REWARD",
         9438:"PT_FULI_CENTER_SIGN_RETRO",
         9439:"ST_FULI_CENTER_SIGN_RETRO",
         9440:"PT_FULI_CENTER_ONLINE_REWARD",
         9441:"ST_FULI_CENTER_ONLINE_REWARD",
         9442:"PT_FULI_CENTER_LOTTERY",
         9443:"ST_FULI_CENTER_LOTTERY",
         9444:"PT_FULI_CENTER_LOTTERY_REWARD",
         9445:"ST_FULI_CENTER_LOTTERY_REWARD",
         9460:"PT_WEEK_CARD_HALL_DATA",
         9461:"ST_WEEK_CARD_HALL_DATA",
         9462:"PT_WEEK_CARD_HALL_REWARD",
         9463:"ST_WEEK_CARD_HALL_REWARD",
         9470:"PT_GIFT_SHOP_BUY",
         9471:"ST_GIFT_SHOP_BUY",
         9384:"PT_DRAW_LOTS_GET_DATA",
         9385:"ST_DRAW_LOTS_GET_DATA",
         9386:"PT_DRAW_LOTS_LOTTERY",
         9387:"ST_DRAW_LOTS_LOTTERY",
         9388:"PT_DRAW_LOTS_TASK_REWARD",
         9389:"ST_DRAW_LOTS_TASK_REWARD",
         9390:"PT_DRAW_LOTS_AREA_REWARD",
         9391:"ST_DRAW_LOTS_AREA_REWARD",
         9059:"PT_GET_AUCTION_STATUS",
         9060:"ST_GET_AUCTION_STATUS",
         9061:"PT_GET_AUCTION_GOODS_LIST",
         9062:"ST_GET_AUCTION_GOODS_LIST",
         9063:"PT_ADD_AUCTION_GOODS_PRICE",
         9064:"ST_ADD_AUCTION_GOODS_PRICE",
         9065:"PT_GET_AUCTION_MY_LIST",
         9066:"ST_GET_AUCTION_MY_LIST",
         9067:"PT_GET_AUCTION_BONUS_DATA",
         9068:"ST_GET_AUCTION_BONUS_DATA",
         9069:"PT_GET_AUCTION_BONUS",
         9070:"ST_GET_AUCTION_BONUS",
         9071:"PT_GET_AUCTION_LIST",
         9072:"ST_GET_AUCTION_LIST",
         9073:"ST_UPDATE_AUCTION_GOODS",
         9074:"PT_AUCTION_PASS_DATA",
         9075:"ST_AUCTION_PASS_DATA",
         9076:"PT_AUCTION_PASS_RANK",
         9077:"ST_AUCTION_PASS_RANK",
         9078:"PT_AUCTION_PASS_STAR",
         9079:"ST_AUCTION_PASS_STAR",
         9080:"PT_AUCTION_PASS_SCORE",
         9081:"ST_AUCTION_PASS_SCORE",
         9082:"ST_AUCTION_SUCCESS_DATA",
         9083:"ST_AUCTION_PASS_ADD_SCORE",
         9084:"PT_TEACHER_STUDENT_DATA",
         9085:"ST_TEACHER_STUDENT_DATA",
         9086:"PT_GET_DECLARATION_DATA",
         9087:"ST_GET_DECLARATION_DATA",
         9088:"PT_CHANGE_DECLARATION",
         9089:"ST_CHANGE_DECLARATION",
         9090:"PT_DECLARATION_PUBLISH",
         9091:"ST_DECLARATION_PUBLISH",
         9092:"PT_GET_TEACHER_STUDENT_TASK_DATA",
         9093:"ST_GET_TEACHER_STUDENT_TASK_DATA",
         9094:"PT_GET_TEACHER_STUDENT_STATE",
         9095:"ST_GET_TEACHER_STUDENT_STATE",
         9096:"PT_GET_TEACHER_STUDENT_REWARD",
         9097:"ST_GET_TEACHER_STUDENT_REWARD",
         9098:"PT_GET_TEACHER_LIST",
         9099:"ST_GET_TEACHER_LIST",
         9100:"PT_TEACHER_STUDENT_APPLY",
         9101:"ST_TEACHER_STUDENT_APPLY",
         9102:"PT_GET_STUDENT_LIST",
         9103:"ST_GET_STUDENT_LIST",
         9104:"PT_TEACHER_STUDENT_APPLY_LSIT",
         9105:"ST_TEACHER_STUDENT_APPLY_LIST",
         9106:"PT_TEACHER_STUDENT_APPLY_OP",
         9107:"ST_TEACHER_STUDENT_APPLY_OP",
         9108:"PT_GET_PRESTIGE_EXCH",
         9109:"ST_GET_PRESTIGE_EXCH",
         9110:"PT_TEACHER_STUDENT_DISSOLVE",
         9111:"ST_TEACHER_STUDENT_DISSOLVE",
         9112:"PT_GET_PRESTIGE_EXCH_DATA",
         9113:"ST_GET_PRESTIGE_EXCH_DATA",
         9114:"PT_STUDENT_GRADUATION",
         9115:"ST_STUDENT_GRADUATION",
         9116:"ST_CHANGE_INTIMACY",
         9117:"PT_GET_RELATIONSHIP_DATA",
         9118:"ST_GET_RELATIONSHIP_DATA",
         9119:"PT_CHANGE_RELATIONSHIP_SHOW",
         9120:"ST_CHANGE_RELATIONSHIP_SHOW",
         9121:"PT_GET_RELATIONSHIP_MY_APPLY",
         9122:"ST_GET_RELATIONSHIP_MY_APPLY",
         9123:"PT_RELATIONSHIP_APPLY",
         9124:"ST_RELATIONSHIP_APPLY",
         9125:"PT_RELATIONSHIP_APPLY_OP",
         9126:"ST_RELATIONSHIP_APPLY_OP",
         9127:"PT_RELATIONSHIP_SEND_ITEM",
         9128:"ST_RELATIONSHIP_SEND_ITEM",
         9129:"ST_RELATIONSHIP_LEVEL_CHANGE",
         9130:"PT_RELATIONSHIP_APPLY_LIST",
         9131:"ST_RELATIONSHIP_APPLY_LIST",
         9132:"ST_RELATIONSHIP_SEND_ITEM_BROCAST",
         9133:"ST_RELATIONSHIP_ROOM_INFO",
         9134:"ST_CHANGE_PLAYER_SEX_RES",
         9135:"PT_SET_RELATIONSHIP_ROOM_INFO",
         9136:"ST_SET_RELATIONSHIP_ROOM_INFO",
         9137:"PT_GET_NATION_TODAY_DATA",
         9138:"ST_GET_NATION_TODAY_DATA",
         9139:"PT_SET_RELATIONSHIP_REWARD_DATA",
         9140:"ST_SET_RELATIONSHIP_REWARD_DATA",
         9141:"PT_SET_RELATIONSHIP_REWARD",
         9142:"ST_SET_RELATIONSHIP_REWARD",
         36864:"PT_PLAYER_ATTACK",
         36865:"ST_PLAYER_ATTACK_MONSTER",
         36866:"ST_MONSTER_ATTACK_PLAYER",
         36867:"ST_PLAYER_ATTACK_PLAYER",
         36868:"PT_PLAYER_ATTACK_PREPARE",
         36869:"ST_PLAYER_ATTACK_PREPARE",
         36870:"ST_MONSTER_ATTACK_PREPARE",
         36871:"ST_SCENEITEM_ATTACK_PLAYER",
         36872:"ST_BULLET_ATTACK_DAMAGE",
         36873:"SPT_PING",
         36874:"PT_PING",
         36875:"ST_MONSTER_ATTACK_MONSTER",
         36876:"SPT_PKPING",
         36877:"PT_PKPING",
         36878:"PT_SVR_TIME",
         36879:"ST_SVR_TIME",
         6912:"ST_VIP_INFO",
         6913:"PT_VIP_BUY",
         6914:"ST_VIP_BUY",
         6915:"ST_VIP_LV_UP",
         6916:"ST_VIP_ABOUT_STOP",
         6917:"ST_VIP_STOP",
         6918:"ST_VIP_RESET",
         6919:"ST_VIP_POWER_OVER",
         6920:"PT_VIP_BROODING",
         6921:"ST_VIP_BROODING",
         6922:"PT_VIP_DAYS",
         6923:"ST_VIP_DAYS",
         6924:"PT_VIP_WEEK_REWARD",
         6925:"ST_VIP_WEEK_REWARD",
         6926:"PT_VIP_DAY_REWARD",
         6927:"ST_VIP_DAY_REWARD",
         6928:"PT_VIP_OPEN_DATA",
         6929:"ST_VIP_OPEN_DATA",
         6930:"PT_VIP_OPEN_REWARD",
         6931:"ST_VIP_OPEN_REWARD",
         28672:"PT_CREATE_ROOM",
         28673:"ST_CREATE_ROOM",
         28674:"PT_ROOM_LIST",
         28675:"ST_ROOM_LIST",
         28676:"PT_ENTER_ROOM",
         28677:"ST_ENTER_ROOM",
         28678:"ST_ENTER_ROOM_FAIL",
         28679:"ST_ENTER_ROOM_SUCCESS",
         28680:"PT_READY_STATE",
         28681:"ST_READY_STATE",
         28682:"PT_ROOM_START",
         28683:"ST_ROOM_START",
         28684:"PT_EXIT_ROOM",
         28685:"ST_EXIT_ROOM_RESULT",
         28686:"ST_EXIT_ROOM",
         28687:"PT_KICK_PLAYER_ROOM",
         28688:"ST_KICK_PLAYER_ROOM",
         28689:"PT_CONVERT_ROOM_HEAD",
         28690:"ST_CONVERT_ROOM_HEAD",
         28691:"PT_CONVERT_SITE",
         28692:"ST_CONVERT_SITE_RET",
         28693:"ST_CONVERT_SITE",
         28694:"PT_CHANGE_SITE",
         28695:"ST_CHANGE_SITE",
         28696:"PT_START_1V1",
         28697:"ST_WAIT_1V1",
         28698:"ST_START_1V1",
         28699:"PT_ENTERFS_1V1",
         28700:"ST_ENTERFS_1V1",
         28701:"ST_FS_1V1_START",
         28702:"PT_CANCEL_START1V1",
         28703:"ST_CANCEL_START1V1",
         28704:"PT_COMPETE_RES_OK",
         28705:"ST_COMPETE_RES_OK",
         28706:"ST_COMPETE_1V1_PREPARE",
         28707:"ST_COMPETE_1V1_START",
         28708:"ST_COMPETE_1V1_RESULT",
         28709:"ST_COMPETE_1V1_EXCEPTION",
         28710:"ST_COMPETE_1V1_OTHER_OFFLINE",
         28711:"PT_COMPETE_1V1_EXIT",
         28712:"ST_START_1v1_REWARD",
         28713:"PT_GET_1V1_REWARD",
         28714:"ST_GET_1V1_REWARD_FAIL",
         28715:"ST_PLAYER_1V1_REWARD",
         28716:"ST_1V1_BACK",
         28717:"PT_REENTER_1V1",
         28718:"ST_REENTER_1V1",
         28719:"ST_REENTER_FINISH",
         28720:"PT_START_ADVENTURE",
         28721:"ST_START_ADVENTURE",
         28722:"ST_PK_EVALUATE",
         28723:"ST_PK_LOADRES_FAIL",
         28724:"ST_ADVENTURE_NEXT_EXIT",
         28725:"PT_BUY_ADVENTURE_STUFF",
         28726:"ST_BUY_ADVENTURE_STUFF",
         28727:"ST_MATCH_CROSS_PK",
         28728:"PT_LOGIN_PK",
         28729:"ST_LOGIN_PK",
         28730:"ST_ON_OTHER_LOGIN_PK",
         28731:"ST_NTF_BACK_TO_GS",
         28732:"PT_BACK_TO_GS",
         28733:"ST_BACK_TO_GS",
         28734:"PT_IS_PK_OPEN",
         28735:"ST_IS_PK_OPEN",
         28736:"PT_DUEL_STATE",
         28737:"ST_DUEL_STATE",
         28738:"PT_EXCHANGE_STATE",
         28739:"ST_EXCHANGE_STATE",
         28740:"PT_EXCHANGE_PK_SCORE",
         28741:"ST_EXCHANGE_PK_SCORE",
         28742:"PT_START_SPEED_COMPETE",
         28743:"ST_START_SPEED_COMPETE",
         28744:"PT_SPEED_COMPETE_INFO",
         28745:"ST_SPEED_COMPETE_INFO",
         28746:"PT_SPEED_COMPETE_LIST",
         28747:"ST_SPEED_COMPETE_LIST",
         28748:"PT_SPEED_COMPETE_REWARD",
         28749:"ST_SPEED_COMPETE_REWARD",
         28750:"PT_SPEED_COMPETE_FINISH_COUNT",
         28751:"ST_SPEED_COMPETE_FINISH_COUNT",
         28752:"PT_ADVENTURE_ROOM_STATE",
         28753:"ST_ADVENTURE_ROOM_STATE",
         28754:"PT_PK_START_ACK",
         28755:"PT_SWITCH_ROOM",
         28756:"ST_SWITCH_ROOM",
         28757:"PT_RANK_BOARD_LIST",
         28758:"ST_RANK_BOARD_LIST",
         28759:"PT_HISTORY_RANK_LIST",
         28760:"ST_HISTORY_RANK_LIST",
         28761:"PT_RANK_BOARD_REWARD",
         28762:"ST_RANK_BOARD_REWARD",
         28763:"PT_RANK_BOARD_INFO",
         28764:"ST_RANK_BOARD_INFO",
         28765:"ST_COMPETE_1V1_SUCCESS_CNT",
         28833:"PT_GET_WHEEL_SPORT_HISTORY_LIST",
         28834:"ST_GET_WHEEL_SPORT_HISTORY_LIST",
         28835:"PT_GET_WHEEL_SPORT_HISTORY_TOTAL_LIST",
         28836:"ST_GET_WHEEL_SPORT_HISTORY_TOTAL_LIST",
         28928:"PT_EXCHANGE",
         28929:"ST_EXCHANGE",
         28930:"PT_EXCHANGE_4399",
         28931:"ST_EXCHANGE_4399",
         29184:"PT_SUGGEST_TO_GM",
         29185:"ST_SUGGEST_TO_GM",
         29186:"GW_SUGGEST_TO_GM",
         29187:"BW_SUGGEST_TO_GM",
         29188:"PT_GM_REPLY_MARK",
         29189:"PT_AIEDITOR_DUMP_AI_LIST",
         29190:"ST_MONSTER_AI_LIST",
         29191:"PT_AIEDITOR_UPDATE_AI_LIST",
         29192:"PT_AIEDITOR_SPAWN_MONSTER",
         29193:"ST_AIEDITOR_ERR_MSG",
         29696:"PT_CFG_CHECK",
         29697:"ST_CFG_CHECK",
         30208:"PT_SPORTS_ATTEND_DATA",
         30209:"PT_SPORTS_ATTEND_REWARD",
         30210:"PT_SPORTS_WARM_UP_DATA",
         30211:"PT_SPORTS_WARM_UP_REWARD",
         30212:"PT_SPORTS_TORCH_DATA",
         30213:"PT_SPORTS_TORCH_REWARD",
         30214:"PT_SPORTS_STARTING_TORCH",
         30215:"PT_SPORTS_COMPETITION_SCORE",
         30216:"PT_SPORTS_NATION_SCORE",
         30217:"PT_SPORTS_RANK",
         30218:"PT_SPORTS_RANK_TOTAL",
         30219:"PT_SPORTS_GROUP_GLOBAL_DATA",
         30220:"PT_SPORTS_GROUP_DATA",
         30221:"PT_SPORTS_ADVEN_GROUP_REWARD",
         30222:"ST_SPORTS_ATTEND_REWARD",
         30223:"ST_SPORTS_WARM_UP_REWARD",
         30224:"ST_SPORTS_TORCH_REWARD",
         30225:"ST_SPORTS_STARTING_TORCH",
         30226:"ST_SPORTS_ATTEND_DATA",
         30227:"ST_SPORTS_WARM_UP_DATA",
         30228:"ST_SPORTS_TORCH_DATA",
         30229:"ST_SPORTS_NOTIFY_GOT_TORCH",
         30230:"ST_SPORTS_NOTIFY_PASS_TORCH",
         30231:"ST_SPORTS_COMPETITION_DATA",
         30232:"ST_SPORTS_ADVEN_GROUP_GLOBAL_DATA",
         30233:"ST_SPORTS_ADVEN_GROUP_DATA",
         30234:"ST_SPORTS_RANK",
         30235:"ST_SPORTS_RANK_TOTAL",
         30236:"PT_SPORTS_TORCH_GLOBAL_DATA",
         30237:"ST_SPORTS_TORCH_GLOBAL_DATA",
         30238:"ST_SPORTS_NATION_SCORE",
         30239:"PT_SPORTS_RANK_CLOTH",
         30240:"ST_SPORTS_RANK_CLOTH",
         30241:"PT_SPORTS_RANK_TOTAL_CLOTH",
         30242:"ST_SPORTS_RANK_TOTAL_CLOTH",
         30243:"ST_SPORTS_ADVEN_GROUP_REWARD",
         30244:"PT_SPORTS_INFO_VIEW",
         30245:"ST_SPORTS_INFO_VIEW",
         30246:"ST_SPORTS_SCORE_CHANGE",
         30247:"PT_SPORTS_REWARD_DATA",
         30248:"ST_SPORTS_REWARD_DATA",
         30249:"PT_SPORTS_SCORE_REWARD",
         30250:"ST_SPORTS_SCORE_REWARD",
         30251:"PT_SPORTS_NATION_REWARD",
         30252:"ST_SPORTS_NATION_REWARD",
         30253:"PT_SPORTS_SCORE_BASE",
         30254:"ST_SPORTS_SCORE_BASE",
         30255:"PT_TAMBOUR_GLOBAL_DATA",
         30256:"ST_TAMBOUR_GLOBAL_DATA",
         30257:"PT_TAMBOUR_DATA",
         30258:"ST_TAMBOUR_DATA",
         30259:"PT_TAMBOUR_COMMIT",
         30260:"ST_TAMBOUR_COMMIT",
         30261:"PT_TAMBOUR_REWARD",
         30262:"ST_TAMBOUR_REWARD",
         30263:"PT_GET_SPORTS_COIN",
         30264:"ST_GET_SPORTS_COIN",
         30265:"ST_GET_SPORTS_SCORE",
         30266:"PT_SPORTS_SOUL_STAR_DATA",
         30267:"ST_SPORTS_SOUL_STAR_DATA",
         30268:"PT_SPORTS_SOUL_STAR_VOTE",
         30269:"ST_SPORTS_SOUL_STAR_VOTE",
         30270:"PT_GLOBAL_NATION_TITLE_DATA",
         30271:"ST_GLOBAL_NATION_TITLE_DATA",
         30272:"PT_GLOBAL_SPORTS_TITLE_DATA",
         30273:"ST_GLOBAL_SPORTS_TITLE_DATA",
         30274:"PT_SPORTS_BASE_INFO",
         30275:"ST_SPORTS_BASE_INFO",
         30276:"PT_RANK_ACTIVITY_LIST",
         30277:"ST_RANK_ACTIVITY_LIST",
         30286:"PT_ORDER_DISCOUNT_DATA",
         30287:"ST_ORDER_DISCOUNT_DATA",
         30288:"PT_ORDER_DISCOUNT_BOOK",
         30289:"ST_ORDER_DISCOUNT_BOOK",
         30290:"PT_ORDER_DISCOUNT_BUY",
         30291:"ST_ORDER_DISCOUNT_BUY",
         30292:"PT_SPORTS_SPY_BASE_DATA",
         30293:"ST_SPORTS_SPY_BASE_DATA",
         30294:"PT_SPORTS_SPY_POSITIOIN_DATA",
         30295:"ST_SPORTS_SPY_POSITIOIN_DATA",
         30296:"PT_SPORTS_SPY_RANK_DATA",
         30297:"ST_SPORTS_SPY_RANK_DATA",
         30298:"PT_SPORTS_SPY_NATION_LIST",
         30299:"ST_SPORTS_SPY_NATION_LIST",
         30300:"PT_SPORTS_SPY_POSITIOIN_RECALL",
         30301:"ST_SPORTS_SPY_POSITIOIN_RECALL",
         30302:"PT_SPORTS_SPY_SET_SPY",
         30303:"ST_SPORTS_SPY_SET_SPY",
         30304:"PT_SPORTS_SPY_RESP_SPY",
         30305:"ST_SPORTS_SPY_RESP_SPY",
         30306:"PT_SPORTS_SPY_CATCH_SPY",
         30307:"ST_SPORTS_SPY_CATCH_SPY",
         30308:"PT_SPORTS_SPY_CATCH_REWARD",
         30309:"ST_SPORTS_SPY_CATCH_REWARD",
         30310:"PT_SPORTS_SPY_CLUE_LIST",
         30311:"ST_SPORTS_SPY_CLUE_LIST",
         30312:"PT_SPORTS_SPY_EXCHANGE_CLUE",
         30313:"ST_SPORTS_SPY_EXCHANGE_CLUE",
         30314:"PT_SPORTS_SPY_HIDE",
         30315:"ST_SPORTS_SPY_HIDE",
         30316:"PT_SPORTS_SPY_COMMIT",
         30317:"ST_SPORTS_SPY_COMMIT",
         30318:"PT_SPORTS_SPY_COMMIT_REWARD",
         30319:"ST_SPORTS_SPY_COMMIT_REWARD",
         30329:"PT_SPORTS_RANDOM_NATION",
         30330:"ST_SPORTS_RANDOM_NATION",
         30331:"PT_SPORTS_CARD_REWARD",
         30332:"ST_SPORTS_CARD_REWARD",
         30333:"PT_SPORTS_SCORE_RANK",
         30334:"ST_SPORTS_SCORE_RANK",
         30335:"PT_CHIXUEZHENGFENG_GET_DATA",
         30336:"ST_CHIXUEZHENGFENG_GET_DATA",
         30337:"PT_CHIXUEZHENGFENG_GET_RANK",
         30338:"ST_CHIXUEZHENGFENG_GET_RANK",
         30339:"ST_CHIXUEZHENGFENG_PASS_DATA",
         30981:"ST_GET_BARRACKS_IMPEACH_LIST",
         30978:"PT_SET_BARRACKS_IMPEACH",
         30979:"ST_SET_BARRACKS_IMPEACH",
         30320:"PT_ROOM_HALL_LIST",
         30321:"ST_ROOM_HALL_LIST",
         30322:"PT_ROOM_HALL_LIST_PASSID",
         30323:"ST_ROOM_HALL_LIST_PASSID",
         30324:"PT_CHANGE_ROOM_ADVEN_ID",
         30325:"ST_CHANGE_ROOM_ADVEN_ID",
         30326:"PT_MATCH_TEAM_ROOM",
         30327:"ST_MATCH_TEAM_ROOM",
         30328:"PT_MATCH_TEAM_ROOM_QUICK ",
         30340:"PT_DESPERATE_PASS_ROOM_LIST",
         30341:"ST_DESPERATE_PASS_ROOM_LIST",
         30342:"PT_DESPERATE_PASS_ROOM_MATCH",
         30343:"ST_DESPERATE_PASS_ROOM_MATCH",
         30344:"PT_DESPERATE_PASS_SELECT_SOUL",
         30345:"ST_DESPERATE_PASS_SELECT_SOUL",
         30346:"ST_DESPERATE_PASS_EXP",
         30347:"ST_DESPERATE_PASS_SKILL_LIST",
         30348:"PT_DESPERATE_PASS_SELECT_SKILL",
         30349:"ST_DESPERATE_PASS_SELECT_SKILL",
         30350:"PT_DESPERATE_PASS_RANK",
         30351:"ST_DESPERATE_PASS_RANK",
         30352:"PT_DESPERATE_PASS_EXCH_DATA",
         30353:"ST_DESPERATE_PASS_EXCH_DATA",
         30354:"PT_DESPERATE_PASS_EXCH",
         30355:"ST_DESPERATE_PASS_EXCH",
         30356:"ST_DESPERATE_PASS_AD_RESULT",
         30357:"PT_CHAOS_DEMON_PASS_ROOM_LIST",
         30358:"ST_CHAOS_DEMON_PASS_ROOM_LIST",
         30359:"PT_CHAOS_DEMON_PASS_ROOM_MATCH",
         30360:"ST_CHAOS_DEMON_PASS_ROOM_MATCH",
         30361:"ST_CHAOS_DEMON_PASS_GET_TIMES",
         30362:"PT_CHAOS_DEMON_PASS_GET_DATA",
         30363:"ST_CHAOS_DEMON_PASS_GET_DATA",
         30364:"ST_CHAOS_DEMON_PASS_AD_RESULT",
         30365:"PT_CHAOS_DEMON_PASS_RANK",
         30366:"ST_CHAOS_DEMON_PASS_RANK",
         30367:"PT_CHAOS_DEMON_PASS_REWEARD",
         30368:"ST_CHAOS_DEMON_PASS_REWEARD",
         30369:"PT_SPIRIT_RUINS_PASS_ROOM_LIST",
         30370:"ST_SPIRIT_RUINS_PASS_ROOM_LIST",
         30371:"PT_SPIRIT_RUINS_PASS_ROOM_MATCH",
         30372:"ST_SPIRIT_RUINS_PASS_ROOM_MATCH",
         30373:"ST_SPIRIT_RUINS_PASS_GET_TIMES",
         30374:"ST_SPIRIT_RUINS_PASS_AD_RESULT",
         30375:"PT_SPIRIT_RUINS_PASS_GET_DATA",
         30376:"ST_SPIRIT_RUINS_PASS_GET_DATA",
         30377:"PT_SPIRIT_RUINS_PASS_TASK_REWARD",
         30378:"ST_SPIRIT_RUINS_PASS_TASK_REWARD",
         30379:"PT_SPIRIT_RUINS_PASS_ROOM_CHANGE",
         30380:"ST_SPIRIT_RUINS_PASS_ROOM_CHANGE",
         1224:"PT_SPIRIT_SPLIT",
         1225:"ST_SPIRIT_SPLIT",
         30464:"PT_UNIFY_CREATE",
         30465:"ST_UNIFY_CREATE",
         30466:"PT_UNIFY_SHOW_DATA",
         30467:"ST_UNIFY_SHOW_DATA",
         30468:"PT_UNIFY_UP_BUILDING",
         30469:"ST_UNIFY_UP_BUILDING",
         30470:"PT_UNIFY_SET_PROD",
         30471:"ST_UNIFY_SET_PROD",
         30472:"PT_UNIFY_RETRIVE_PROD",
         30473:"ST_UNIFY_RETRIVE_PROD",
         30474:"ST_UNIFY_RES_DATA",
         30475:"ST_UNIFY_BUILDING_DATA",
         30476:"PT_UNIFY_LOCAL",
         30477:"ST_UNIFY_LOCAL",
         30478:"PT_UNIFY_EXPED_ADVEN",
         30479:"ST_UNIFY_EXPED_ADVEN",
         30480:"PT_UNIFY_DONATE_STONE",
         30481:"ST_UNIFY_DONATE_STONE",
         30482:"PT_UNIFY_SET_BG",
         30483:"ST_UNIFY_SET_BG",
         30484:"ST_UNIFY_BG_DATA",
         30485:"ST_UNIFY_MOONCAKE_DATA",
         30486:"PT_UNIFY_MOONCAKE_DONATE",
         30487:"ST_UNIFY_MOONCAKE_DONATE",
         30488:"PT_UNIFY_MOONCAKE_EXCHANGE",
         30489:"ST_UNIFY_MOONCAKE_EXCHANGE",
         30490:"PT_UNIFY_TRICK_DATA",
         30491:"ST_UNIFY_TRICK_DATA",
         30492:"ST_UNIFY_GIFT_DATA",
         30493:"ST_UNIFY_MAGICAL_TREE_DATA",
         30494:"ST_UNIFY_EXPEDITION_DATA",
         30495:"PT_UNIFY_EXPEDITION_SET_WALL_SOUL",
         30496:"ST_UNIFY_EXPEDITION_SET_WALL_SOUL",
         30497:"PT_UNIFY_EXPEDITION_BUY_WALL_SOLDIER",
         30498:"ST_UNIFY_EXPEDITION_BUY_WALL_SOLDIER",
         30499:"PT_UNIFY_EXPEDITION_EQUIP_WALL_SOLDIER",
         30500:"ST_UNIFY_EXPEDITION_EQUIP_WALL_SOLDIER",
         30501:"ST_UNIFY_RET_MSG",
         30502:"PT_UNIFY_EXPEDITION_START_MATCH",
         30503:"PT_UNIFY_EXPEDITION_GET_DEFENSE_REWARD",
         30504:"PT_UNIFY_EXPEDITION_QUIT_FIGHT",
         30505:"ST_UNIFY_EXPEDITION_QUIT_FIGHT",
         30506:"PT_UNIFY_EXPEDITION_TEST_DEFENSE",
         30507:"ST_UNIFY_EXPEDITION_GET_DEFENSE_REWARD",
         30508:"ST_UNIFY_EXPEDITION_FIGHT_RESULT",
         30509:"ST_UNIFY_EXPEDITION_MATCH_DATA",
         30510:"PT_UNIFY_EXPEDITION_UPDATE_PLAYER_INFO",
         30511:"PT_UNIFY_TOWER_MAKE_ARROW",
         30512:"PT_UNIFY_TOWER_GET_REWARD",
         30513:"ST_UNIFY_TOWER_DATA",
         30514:"PT_UNIFY_EXPEDITION_REVENGE",
         30515:"PT_RECOMMENDED_BARRACKS_LIST",
         30516:"ST_RECOMMENDED_BARRACKS_LIST",
         30517:"ST_BARRACKS_BASIC_DATA",
         30518:"ST_BARRACKS_MEMBER_DATA",
         30519:"ST_BARRACKS_ALL_MEMBERS",
         30520:"ST_BARRACKS_ALL_APPLICANTS",
         30521:"ST_BARRACKS_ONLINE_STATUS",
         30522:"ST_BARRACKS_NOTICE_DATA",
         30523:"ST_BARRACKS_RES_DATA",
         30524:"ST_BARRACKS_MISSION_DATA",
         30525:"ST_BARRACKS_OP_RET",
         30526:"ST_BARRACKS_OP_RESULT",
         30527:"PT_BARRACKS_DATA_LOCAL",
         30528:"ST_BARRACKS_DATA_LOCAL",
         30529:"PT_BARRACKS_DATA_REMOTE",
         30530:"ST_BARRACKS_DATA_REMOTE",
         30531:"PT_BARRACKS_RECRUIT_LIST",
         30532:"ST_BARRACKS_RECRUIT_LIST",
         30533:"PT_ENTER_BARRACKS_RECRUIT",
         30534:"ST_ENTER_BARRACKS_RECRUIT",
         30535:"PT_SOLDIER_REWARD",
         30536:"ST_SOLDIER_REWARD",
         30537:"PT_GENERAL_REWARD",
         30538:"ST_GENERAL_REWARD",
         30539:"PT_ASK_FOR_BARRACKS",
         30540:"ST_ASK_FOR_BARRACKS",
         30541:"PT_ANSWER_FOR_BARRACKS",
         30542:"ST_ANSWER_FOR_BARRACKS",
         30543:"PT_CREATE_BARRACKS",
         30544:"ST_CREATE_BARRACKS",
         30545:"PT_KICK_SOLDIER",
         30546:"ST_KICK_SOLDIER",
         30547:"PT_ENTER_BARRACKS",
         30548:"ST_ENTER_BARRACKS",
         30549:"PT_QUIT_BARRACKS",
         30550:"ST_QUIT_BARRACKS",
         30551:"PT_UPGRADE_BARRACKS",
         30552:"ST_UPGRADE_BARRACKS",
         30553:"PT_DONATE_BARRACKS_RES",
         30554:"ST_DONATE_BARRACKS_RES",
         30555:"PT_SEARCH_BARRACKS",
         30556:"ST_SEARCH_BARRACKS",
         30557:"PT_APPLICANT_JOIN_BARRACKS",
         30558:"ST_APPLICANT_JOIN_BARRACKS",
         30559:"PT_CANCEL_APPLICANT_BARRACKS",
         30560:"ST_CANCEL_APPLICANT_BARRACKS",
         30561:"PT_HANDLE_BARRACKS_APPLICANT",
         30562:"ST_HANDLE_BARRACKS_APPLICANT",
         30563:"PT_UPDATE_BARRACKS_NOTICE",
         30564:"ST_UPDATE_BARRACKS_NOTICE",
         30565:"PT_REFRESH_BARRACKS_MISSION",
         30566:"ST_REFRESH_BARRACKS_MISSION",
         30567:"PT_TAKE_BARRACKS_MISSION",
         30568:"ST_TAKE_BARRACKS_MISSION",
         30569:"PT_GET_BARRACKS_MISSION_REWARD",
         30570:"ST_GET_BARRACKS_MISSION_REWARD",
         30571:"PT_BARRACKS_CHANGE_MEMBER_TYPE",
         30572:"ST_BARRACKS_CHANGE_MEMBER_TYPE",
         30573:"PT_DISMISS_BARRACKS",
         30574:"ST_DISMISS_BARRACKS",
         30575:"PT_GET_BARRACKS_ENERGY",
         30576:"ST_GET_BARRACKS_ENERGY",
         30577:"PT_GET_BARRACKS_VITALITY",
         30578:"ST_GET_BARRACKS_VITALITY",
         30579:"PT_RENAME_BARRACKS",
         30580:"ST_RENAME_BARRACKS",
         30581:"ST_BARRACKS_2V2PK_REWARD",
         30582:"PT_TRANSFER_BARRACKS",
         30583:"ST_TRANSFER_BARRACKS",
         30584:"ST_BARRACKS_BLESSING_DATA",
         30585:"PT_BARRACKS_BLESS",
         30586:"ST_BARRACKS_BLESS",
         30587:"PT_UPGRADE_BARRACKS_BLESSING",
         30588:"ST_UPGRADE_BARRACKS_BLESSING",
         30589:"PT_BARRACKS_PRAY",
         30590:"ST_BARRACKS_PRAY",
         30591:"ST_BARRACKS_ICON_DATA",
         30592:"PT_BUY_BARRACKS_ICON",
         30593:"ST_BUY_BARRACKS_ICON",
         30594:"PT_SET_BARRACKS_ICON",
         30595:"ST_SET_BARRACKS_ICON",
         30596:"ST_UNIFY_DREAM_BAG_DATA",
         30597:"ST_UNIFY_FIX_SHIP_DATA",
         30598:"ST_UNIFY_OLD_BARRACK_DATA",
         30599:"ST_UNIFY_PINK_BAG_DATA",
         30606:"ST_UNIFY_BEAST_PROD_TIMES",
         30624:"PT_HIDDEN_TREASURE_DATA",
         30625:"ST_HIDDEN_TREASURE_DATA",
         30626:"PT_HIDDEN_TREASURE_EXCHANGE_RET",
         30627:"ST_HIDDEN_TREASURE_EXCHANGE_RET",
         30628:"PT_SOUL_ORBMENT_STONE_RECYCLE",
         30629:"ST_SOUL_ORBMENT_STONE_RECYCLE",
         30630:"PT_ASTROLOGY_MYSTERY_DATA",
         30631:"ST_ASTROLOGY_MYSTERY_DATA",
         30632:"PT_ASTROLOGY_MYSTERY_LG_REWARD",
         30633:"ST_ASTROLOGY_MYSTERY_LG_REWARD",
         30634:"PT_ASTROLOGY_MYSTERY_LOTTERY",
         30635:"ST_ASTROLOGY_MYSTERY_LOTTERY",
         30636:"PT_ASTROLOGY_MYSTERY_SUM_REWARD",
         30637:"ST_ASTROLOGY_MYSTERY_SUM_REWARD",
         30638:"PT_ASTROLOGY_MYSTERY_EXCHANGE",
         30639:"ST_ASTROLOGY_MYSTERY_EXCHANGE",
         30646:"PT_ASTROLOGY_MYSTERY_BUY",
         30647:"ST_ASTROLOGY_MYSTERY_BUY",
         30640:"PT_TREASURE_CAT_SHOW",
         30641:"ST_TREASURE_CAT_SHOW",
         30642:"PT_TREASURE_CAT_ADD_CAR",
         30643:"ST_TREASURE_CAT_ADD_CAR",
         30644:"PT_TREASURE_CAT_BUY",
         30645:"ST_TREASURE_CAT_BUY",
         30648:"PT_TREASURE_CAT_CLEAR",
         30649:"ST_TREASURE_CAT_CLEAR",
         30650:"PT_TREASURE_CAT_TAKE",
         30651:"ST_TREASURE_CAT_TAKE",
         30912:"PT_TREASURE_CAT_RESET",
         30913:"ST_TREASURE_CAT_RESET",
         30914:"PT_SET_PHONE_NUMBER",
         30915:"ST_SET_PHONE_NUMBER",
         30902:"PT_ZHANGLIAO_DATA",
         30903:"ST_ZHANGLIAO_DATA",
         30904:"PT_ZHANGLIAO_GET_REWARD",
         30905:"ST_ZHANGLIAO_GET_REWARD",
         30906:"PT_ZHANGLIAO_ACTIVE",
         30907:"ST_ZHANGLIAO_ACTIVE",
         30976:"PT_ZHANGLIAO_EXCH",
         30977:"ST_ZHANGLIAO_EXCH",
         30992:"PT_ZHANGLIAO_HIT_REWARD",
         30993:"ST_ZHANGLIAO_HIT_REWARD",
         1154:"PT_UPDATE_SOULSKIN_BAG",
         1155:"ST_UPDATE_SOULSKIN_BAG",
         1156:"PT_EQUIP_SOULSKIN",
         1157:"ST_EQUIP_SOULSKIN",
         1158:"PT_UNEQUIP_SOULSKIN",
         1159:"ST_UNEQUIP_SOULSKIN",
         5726:"PT_WALKER_ABILITY_RATE",
         5727:"ST_WALKER_ABILITY_RATE",
         5796:"PT_SOUL_EXTEND_ABILITY_UP_LEVEL",
         5797:"ST_SOUL_EXTEND_ABILITY_UP_LEVEL",
         5798:"PT_SOUL_EXTEND_ABILITY_EXCHANGE",
         5799:"ST_SOUL_EXTEND_ABILITY_EXCHANGE",
         5800:"ST_SOUL_EXTEND_ABILITY_GET_NUM",
         28766:"PT_1V1_UPDATE_WHEEL_SOUL",
         28767:"ST_1V1_UPDATE_WHEEL_SOUL",
         28768:"PT_1V1_GET_WHEEL_SOUL",
         28769:"ST_1V1_GET_WHEEL_SOUL",
         28770:"ST_1V1_GET_WHEEL_BOX",
         28771:"PT_1V1_GET_WHEEL_BAN_SOUL_IFNO",
         28772:"ST_1V1_GET_WHEEL_BAN_SOUL_IFNO",
         28773:"PT_1V1_UPDATE_WHEEL_SOUL_VOTE",
         28774:"PT_1V1_UPDATE_WHEEL_SOUL_VOTE",
         28775:"PT_GET_WHEEL_SPORT_BASE_INFO",
         28776:"ST_GET_WHEEL_SPORT_BASE_INFO",
         28777:"PT_UPDATE_WHEEL_SPORT_SIGN",
         28778:"ST_UPDATE_WHEEL_SPORT_SIGN",
         28779:"PT_GET_WHEEL_SPORT_RANK_INFO",
         28780:"ST_GET_WHEEL_SPORT_RANK_INFO",
         28781:"PT_UPDATE_WHEEL_SPORT_REWARD",
         28782:"ST_UPDATE_WHEEL_SPORT_REWARD",
         28783:"PT_GET_WHEEL_SPORT_MATCH_INFO",
         28784:"ST_GET_WHEEL_SPORT_MATCH_INFO",
         28785:"PT_GET_WHEEL_SPORT_GROUP_MATCH_INFO",
         28786:"ST_GET_WHEEL_SPORT_GROUP_MATCH_INFO",
         28787:"ST_SEND_WHEEL_SPORT_PK_RES",
         28788:"PT_SEND_WHEEL_SPORT_PK_RES",
         28789:"PT_1V1_GET_WHEEL_REWARD_INFO",
         28790:"ST_1V1_GET_WHEEL_REWARD_INFO",
         5728:"PT_SOULBALL_REBIRTH",
         5729:"ST_SOULBALL_REBIRTH",
         5730:"PT_SOULBALL_REBIRTH_SEAL",
         5731:"ST_SOULBALL_REBIRTH_SEAL",
         5732:"PT_SOULBALL_REBIRTH_ADD_POINT",
         5733:"ST_SOULBALL_REBIRTH_ADD_POINT",
         28791:"PT_GET_LAST_WHEEL_SPORT_FINAL_RANK",
         28792:"ST_GET_LAST_WHEEL_SPORT_FINAL_RANK",
         28793:"PT_WHEEL_SPORT_VOTE",
         28800:"ST_WHEEL_SPORT_VOTE",
         5734:"PT_SOULBALL_REBIRTH_GET_BUFF",
         5735:"ST_SOULBALL_REBIRTH_GET_BUFF",
         30280:"PT_REBIRTH_SEAL_DATA",
         30281:"ST_REBIRTH_SEAL_DATA",
         30282:"PT_REBIRTH_SEAL_LOTTERY",
         30283:"ST_REBIRTH_SEAL_LOTTERY",
         30284:"PT_REBIRTH_SEAL_EXCH",
         30285:"ST_REBIRTH_SEAL_EXCH",
         5736:"PT_SOULBALL_REBIRTH_RESET_ADD_POINT",
         5737:"ST_SOULBALL_REBIRTH_RESET_ADD_POINT",
         30278:"PT_GET_SPORT_SCORE_DATA",
         30279:"ST_GET_SPORT_SCORE_DATA",
         30600:"PT_UNIFY_BEAST_SET_PROD",
         30601:"ST_UNIFY_BEAST_SET_PROD",
         30602:"PT_UNIFY_BEAST_RETRIVE_PROD",
         30603:"ST_UNIFY_BEAST_RETRIVE_PROD",
         30604:"PT_UNIFY_BEAST_REDUCE_TIME_PROD",
         30605:"ST_UNIFY_BEAST_REDUCE_TIME_PROD",
         30607:"PT_THOUSAND_TOWER_ENTER",
         30608:"ST_THOUSAND_TOWER_ENTER",
         30609:"PT_GET_THOUSAND_TOWER_RANK_LIST",
         30610:"ST_GET_THOUSAND_TOWER_RANK_LIST",
         30611:"PT_GET_THOUSAND_TOWER_DATA",
         30612:"ST_GET_THOUSAND_TOWER_DATA",
         30613:"ST_LEAVE_THOUSAND_TOWER",
         5738:"PT_SOUL_DOWN_SKILL",
         5739:"ST_SOUL_DOWN_SKILL",
         5740:"PT_GAME_CREDIT_DATA",
         5741:"ST_GAME_CREDIT_DATA",
         5742:"PT_GAME_CREDIT_DEDUCT",
         5743:"ST_GAME_CREDIT_DEDUCT",
         5744:"PT_RECOMMEND_PLAN_DATA",
         5745:"ST_RECOMMEND_PLAN_DATA",
         5746:"PT_RECOMMEND_PLAN_START",
         5747:"ST_RECOMMEND_PLAN_START",
         5748:"PT_RECOMMEND_PLAN_EXCH",
         5749:"ST_RECOMMEND_PLAN_EXCH",
         8887:"PT_RECOMMEND_PLAN_RESET",
         8888:"ST_RECOMMEND_PLAN_RESET",
         5750:"PT_GET_ZHUGELIANG_DATA",
         5751:"ST_GET_ZHUGELIANG_DATA",
         5752:"PT_ZHUGELIANG_TASK_REWARD",
         5753:"ST_ZHUGELIANG_TASK_REWARD",
         5754:"PT_ZHUGELIANG_EXCH",
         5755:"ST_ZHUGELIANG_EXCH",
         5756:"PT_ZHUGELIANG_BIG_REWARD",
         5757:"ST_ZHUGELIANG_BIG_REWARD",
         5758:"PT_ZHUGELIANG_CHEERS_DATA",
         5759:"ST_ZHUGELIANG_CHEERS_DATA",
         5760:"PT_ZHUGELIANG_CHEERS",
         5761:"ST_ZHUGELIANG_CHEERS",
         5762:"PT_ZHUGELIANG_RESET",
         5763:"ST_ZHUGELIANG_RESET",
         5764:"PT_ZHUGELIANG_EXCH_BOX",
         5765:"ST_ZHUGELIANG_EXCH_BOX",
         5766:"PT_ZHUGELIANG_CHEERS_EXCH",
         5767:"ST_ZHUGELIANG_CHEERS_EXCH",
         5768:"PT_ZHUGELIANG_EXCH_ACTIVE",
         5769:"ST_ZHUGELIANG_EXCH_ACTIVE",
         28801:"PT_1V1_SPORT_GET_WHEEL_BAN_SOUL_IFNO",
         28802:"ST_1V1_SPORT_GET_WHEEL_BAN_SOUL_IFNO",
         28803:"PT_1V1_SPORT_UPDATE_WHEEL_SOUL_VOTE",
         28804:"ST_1V1_SPORT_UPDATE_WHEEL_SOUL_VOTE",
         28805:"PT_ENTER_CROSS_PK_SPECTATE",
         28806:"ST_ENTER_CROSS_PK_SPECTATE",
         28807:"PT_CHANGE_NAME",
         28808:"ST_CHANGE_NAME",
         5770:"PT_DESTINY_TRIAL_DATA",
         5771:"ST_DESTINY_TRIAL_DATA",
         5772:"PT_DESTINY_TRIAL_TASK_REWARD",
         5773:"ST_DESTINY_TRIAL_TASK_REWARD",
         5774:"PT_DESTINY_TRIAL_EXCH",
         5775:"ST_DESTINY_TRIAL_EXCH",
         5776:"PT_DESTINY_TRIAL_OPEN",
         5777:"ST_DESTINY_TRIAL_OPEN",
         5786:"PT_DESTINY_TRIAL_UPDATE",
         5787:"ST_DESTINY_TRIAL_UPDATE",
         9223:"PT_DESTINY_TRIAL_START",
         28809:"PT_IS_BAD_NAME",
         28810:"ST_IS_BAD_NAME",
         8832:"PT_SEND_EMOJI",
         8833:"ST_SEND_EMOJI",
         1164:"PT_SOUL_AWAKE_TYPE2_DATA",
         1165:"ST_SOUL_AWAKE_TYPE2_DATA",
         1166:"PT_SOUL_SET_AWAKE_TYPE2",
         1167:"ST_SOUL_SET_AWAKE_TYPE2",
         1168:"PT_SOUL_AWAKE_TYPE2_REDUCE_CD",
         1169:"ST_SOUL_AWAKE_TYPE2_REDUCE_CD",
         5788:"PT_SET_SOULBALL_H_KEY",
         5789:"ST_SET_SOULBALL_H_KEY",
         5790:"PT_SET_SOUL_MASK_STATUS",
         5791:"ST_SET_SOUL_MASK_STATUS",
         28811:"PT_CHECK_RISK_CONTROL",
         28812:"ST_CHECK_RISK_CONTROL",
         36880:"PT_ATTACK_FLYITEM_BY_FLYITEM",
         8903:"PT_GET_PLAYER_INDEBT_DATA",
         8904:"ST_GET_PLAYER_INDEBT_DATA",
         8905:"ST_SET_PLAYER_INDEBT",
         8906:"PT_GET_ASK_AWARD_DATA",
         8907:"ST_GET_ASK_AWARD_DATA",
         8908:"PT_GET_ASK_AWARD_ANSWER",
         8909:"ST_GET_ASK_AWARD_ANSWER",
         1174:"PT_SOUL_BEAST_LEVEL_UP",
         1175:"ST_SOUL_BEAST_LEVEL_UP",
         1176:"PT_SOUL_BEAST_LEVEL_BREAKTHROUGH",
         1177:"ST_SOUL_BEAST_LEVEL_BREAKTHROUGH",
         1178:"PT_UNEQUIP_SOUL_BEAST",
         1179:"ST_UNEQUIP_SOUL_BEAST",
         1192:"PT_UPDATE_DEITY_WEAPON_BAG",
         1193:"ST_UPDATE_DEITY_WEAPON_BAG",
         1194:"PT_EQUIP_DEITY_WEAPON",
         1195:"ST_EQUIP_DEITY_WEAPON",
         1196:"PT_DEITY_WEAPON_SELECT_SKILL",
         1197:"ST_DEITY_WEAPON_SELECT_SKILL",
         1198:"PT_DEITY_WEAPON_MAKE",
         1199:"ST_DEITY_WEAPON_MAKE",
         1200:"PT_DEITY_WEAPON_DECOMPOSE",
         1201:"ST_DEITY_WEAPON_DECOMPOSE",
         1202:"PT_DEITY_WEAPON_ALL_SKILL",
         1203:"ST_DEITY_WEAPON_ALL_SKILL",
         1204:"PT_UPDATE_DIY_BAG",
         1205:"ST_UPDATE_DIY_BAG",
         1206:"PT_EQUIP_DIY_ITEM",
         1207:"ST_EQUIP_DIY_ITEM",
         1208:"PT_DEITY_WEAPON_ORBMENT_OPEN",
         1209:"ST_DEITY_WEAPON_ORBMENT_OPEN",
         1210:"PT_DEITY_WEAPON_ORBMENT_EQUIP",
         1211:"ST_DEITY_WEAPON_ORBMENT_EQUIP",
         1216:"PT_DEITY_WEAPON_MAKE_PROTECT",
         1217:"ST_DEITY_WEAPON_MAKE_PROTECT",
         1218:"PT_DEITY_WEAPON_ORBMENT_UNEQUIP",
         1219:"ST_DEITY_WEAPON_ORBMENT_UNEQUIP",
         36881:"PT_FLYITEM_DISAPPEAR",
         36882:"PT_PLAYER_DOWN ",
         36883:"PT_FLYITEM_APPEAR",
         36884:"PT_SYNC_ORIGIN_X_Y",
         36885:"PT_BUFF_DISAPPEAR",
         36886:"PT_FLYITEM_CTRL_LIFECYCLE",
         36887:"PT_FLYITEM_DISAPPEAR_AND_CREATE",
         36888:"PT_FLYITEM_HIT_FLYITEM_SHIFT",
         36889:"ST_NEW_ATTR_SHIELD_INFO",
         36890:"ST_SHOW_ROLE_EFFECT",
         36891:"PT_ATTACK_MOVE_2",
         28813:"PT_1V1_GET_BEAST_PK",
         28814:"ST_1V1_GET_BEAST_PK",
         28815:"PT_1V1_GET_BEAST_PK_REWATD",
         28816:"ST_1V1_GET_BEAST_PK_REWATD",
         28817:"ST_1V1_GET_BEAST_PK_BOX",
         28818:"PT_1V1_BEAST_PK_SEASON",
         28819:"ST_1V1_BEAST_PK_SEASON",
         28820:"PT_1V1_BEAST_PK_RANK",
         28821:"ST_1V1_BEAST_PK_RANK",
         28822:"PT_1V1_GET_BALANCE_PK",
         28823:"ST_1V1_GET_BALANCE_PK",
         28824:"PT_1V1_GET_BALANCE_PK_SKILL",
         28825:"ST_1V1_GET_BALANCE_PK_SKILL",
         28826:"PT_1V1_GET_BALANCE_PK_RANK",
         28827:"ST_1V1_GET_BALANCE_PK_RANK",
         28828:"PT_1V1_GET_BALANCE_PK_REWARD",
         28829:"ST_1V1_GET_BALANCE_PK_REWARD",
         28932:"PT_BALANCE_EXCHANGE_SHOP",
         28933:"ST_BALANCE_EXCHANGE_SHOP",
         28934:"PT_BALANCE_RECEIVE_REWARD",
         28935:"ST_BALANCE_RECEIVE_REWARD",
         28830:"ST_1V1_GET_BALANCE_PK_BOX",
         28831:"ST_1V1_SEND_PLAYER_TEMP_SKILL",
         28832:"ST_1V1_GET_BALANCE_PK_EVA",
         28936:"PT_BALANCE_UPDATE_SOUL_LIST",
         28937:"ST_BALANCE_UPDATE_SOUL_LIST",
         30652:"PT_WUDAO_DATA",
         30653:"ST_WUDAO_DATA",
         30654:"PT_WUDAO_EXCH",
         30655:"ST_WUDAO_EXCH",
         30900:"PT_WUDAO_GET_REWARD",
         30901:"ST_WUDAO_GET_REWARD",
         30896:"PT_SINGLE_CHARGE_DATA",
         30897:"ST_SINGLE_CHARGE_DATA",
         30898:"PT_SINGLE_CHARGE_REWARD",
         30899:"ST_SINGLE_CHARGE_REWARD",
         30908:"PT_NEW_SERVER_ORDER_GET_DATA",
         30909:"ST_NEW_SERVER_ORDER_GET_DATA",
         30910:"PT_NEW_SERVER_ORDER_SET",
         30911:"ST_NEW_SERVER_ORDER_SET",
         30916:"PT_NEW_SERVER_ORDER_SET_2",
         30917:"ST_NEW_SERVER_ORDER_SET_2",
         30918:"PT_NEW_SERVER_ORDER_TASK_REWARD",
         30919:"ST_NEW_SERVER_ORDER_TASK_REWARD",
         30920:"PT_NEW_SERVER_ORDER_PRO_REWARD",
         30921:"ST_NEW_SERVER_ORDER_PRO_REWARD",
         5574:"PT_PLAYER_DRAGON_START_MATCH",
         5575:"ST_PLAYER_DRAGON_START_MATCH",
         5576:"PT_PLAYER_DRAGON_EXIT_MATCH",
         5578:"ST_PLAYER_DRAGON_EXIT_MATCH",
         5578:"PT_DRAGON_SYNC",
         5579:"ST_DRAGON_SYNC",
         5580:"ST_PLAYER_DRAGON_LEFT_TIME",
         5581:"ST_PLAYER_DRAGON_RESULT",
         5582:"PT_PLAYER_DRAGON_EXIT",
         8928:"PT_GET_RANK_PASS_LIST",
         8929:"ST_GET_RANK_PASS_LIST",
         8930:"PT_GET_MONOPOLY_DATA",
         8931:"ST_GET_MONOPOLY_DATA",
         8932:"PT_THROW_MONOPOLY",
         8933:"ST_THROW_MONOPOLY",
         9464:"PT_MONOPOLY_PRO_REWARD",
         9465:"ST_MONOPOLY_PRO_REWARD",
         9466:"PT_MONOPOLY_EXCH",
         9467:"ST_MONOPOLY_EXCH",
         9468:"PT_MONOPOLY_SET_SKIP",
         9469:"ST_MONOPOLY_SET_SKIP",
         1614:"PT_SKILL_SLOT_ENCHANCE_LOTTERY",
         1615:"ST_SKILL_SLOT_ENCHANCE_LOTTERY",
         1616:"PT_SKILL_SLOT_ENCHANCE_SAVE",
         1617:"ST_SKILL_SLOT_ENCHANCE_SAVE",
         1618:"PT_SKILL_SLOT_ENCHANCE_TYPE",
         1619:"ST_SKILL_SLOT_ENCHANCE_TYPE",
         1620:"ST_SOUL_SKILL_SLOT_MP",
         1621:"ST_SOUL_PASS_LINE_CD",
         2832:"PT_GET_MALL_SPECIAL_9_DATA",
         2833:"ST_GET_MALL_SPECIAL_9_DATA",
         5802:"PT_EXTEND_ABILITY_2_OPEN",
         5803:"ST_EXTEND_ABILITY_2_OPEN",
         5804:"PT_EXTEND_ABILITY_SET",
         5805:"ST_EXTEND_ABILITY_SET"
      };
      
      public function Msg()
      {
         super();
      }
   }
}

