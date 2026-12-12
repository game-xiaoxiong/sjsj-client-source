package cfg
{
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulSlotXmlData;
   import event.LocalEvent;
   
   public class constCFG
   {
      
      public static const FRAME_RATE:int = 29;
      
      public static const SCENE_DATA_DELAY:int = 5;
      
      public static const SCENE_LAYER_DELAY:int = 100;
      
      public static const PLAYER_RENDER_DELAY:int = 45;
      
      public static const PLAYER_RENDER_MAX_DELAY:int = 500;
      
      public static const DATA_UPDATA_DELAY:int = 20;
      
      public static const DATA_UPDATA_MAX_DELAY:int = 500;
      
      public static const MAX_DELAY:int = 500;
      
      public static const SYN_PING_DELAY:int = 15000;
      
      public static const SYN_MOVE_DELAY:int = 200;
      
      public static const VIEW_PATCH_X:int = 0;
      
      public static const VIEW_PATCH_Y:int = 0;
      
      public static const VIEW_WIDTH:Number = 1000;
      
      public static const VIEW_HEIGHT:Number = 560;
      
      public static const MAX_VIEW_DISTANCE:int = 550;
      
      public static const FOCUS_GAME:int = 1;
      
      public static const FOCUS_CHAT:int = 2;
      
      public static const FOCUS_UI:int = 3;
      
      public static const ROLE_STATE_NORMAL:int = 0;
      
      public static const BIO_TYPE_PLAYER:int = 1;
      
      public static const BIO_TYPE_ENEMY:int = 2;
      
      public static const DIR_NO:int = 0;
      
      public static const DIR_LEFT:int = 8;
      
      public static const DIR_RIGHT:int = 10;
      
      public static const DIR_DOWN:int = 4;
      
      public static const DIR_UP:int = 5;
      
      public static const KEY_STICTION:int = 1000;
      
      public static const ATTACKER_DEAD:int = -12;
      
      public static const HIT_MISS:int = -13;
      
      public static const HIT_FAR:int = -14;
      
      public static const HIT_PARRY:int = -15;
      
      public static const HIT_WIN:int = 1;
      
      public static const SKILL_ATTACK_NORMAL:int = 1;
      
      public static const SKILL_ATTACK_LEARN:int = 2;
      
      public static const SKILL_ATTACK_PRELUDE:int = 3;
      
      public static const SKILL_ATTACK_ACCUMULATE:int = 4;
      
      public static const SKILL_SPECIAL_SALVATION:int = 5;
      
      public static const SKILL_ATTACK_JUMP:int = 6;
      
      public static const SKILL_ATTACK_DEST:int = 7;
      
      public static const SKILL_MOVE:int = 8;
      
      public static const SKILL_COPY:int = 9;
      
      public static const SKILL_CYCLE:int = 10;
      
      public static const SKILL_BACK_POINT:int = 11;
      
      public static const SKILL_SHOOT_POINT:int = 12;
      
      public static const SKILL_SAVE_POINT:int = 13;
      
      public static const SKILL_BACK_SHOOT_POINT:int = 14;
      
      public static const SKILL_BACK_BUFF_OTHER_POINT:int = 15;
      
      public static const MUL_SKILL_BACK_POINT:int = 16;
      
      public static const SKILL_BACK_BUFF_OTHER_POINT_Z:int = 17;
      
      public static const PROP_FLY_ID:int = 12001;
      
      public static const PASS_Difficulty:Array = ["","简单","困难","英雄","无双"];
      
      public static const MEET_CREET_MONEY:int = 100;
      
      public static const MEET_CREAT_LEV:int = 20;
      
      public static const ACT_BODY:String = "ACT_body";
      
      public static const ACT_WEAPON:String = "ACT_weapon";
      
      public static const ACT_WEAPON_EFF:String = "ACT_weaponEff";
      
      public static const ACT_EFFECT:String = "ACT_effect";
      
      public static const ACT_MONSTER:String = "ACT_monster";
      
      public static const ACT_SHOOT_CFG:String = "ACT_shootCfg";
      
      public static const ACT_BUFF:String = "ACT_buff";
      
      public static const ACT_MOVIE:String = "ACT_movie";
      
      public static const ACT_MONSTER_STATE:String = "ACT_monster_state";
      
      public static const ACT_PROXY:String = "ACT_proxy";
      
      public static const ACT_SCENE_ITEM:String = "sceneArticles";
      
      public static const ACT_SCENE_DROP_ITEM:String = "sceneDropItem";
      
      public static const SCENE_ITEM_DATA:String = "sceneItems";
      
      public static const BUFF:String = "propBuff";
      
      public static const RIDING:String = "ridingBuff";
      
      public static const MASK_WORD_FILTER:String = "MaskWordFilter";
      
      public static const SKILL_NONE:int = 0;
      
      public static const PLAYER_MOVE_X_BASE_SPEED_WALK:Number = 0.25;
      
      public static const PLAYER_MOVE_Y_BASE_SPEED_WALK:Number = 0.15;
      
      public static const PLAYER_MOVE_X_BASE_SPEED_RUN:Number = 0.25;
      
      public static const PLAYER_MOVE_Y_BASE_SPEED_RUN:Number = 0.15;
      
      private static const g_gravity:Number = 9.8;
      
      private static const g_gravity_backup:Number = 0.2227779040691066;
      
      private static const g_droptime_fix:Number = 0.85;
      
      private static const g_droptime_fix_backup:Number = 0.019322573312116387;
      
      public static const SO_COMPANION:int = 1;
      
      public static const SO_ENEMY:int = -1;
      
      public static const SO_NEURAL:int = 0;
      
      public static const Soul_Quality_Icon1:Array = ["","icon_yiban","icon_liang","icon_you","icon_ji"];
      
      public static const Suit_Name_Map:Array = ["头","脸","上身","下身","背饰","手持","鞋","背景"];
      
      public static const Suit_Id_Map:Array = [7,20,8,21,10,9,22,23];
      
      public static const Soul_ElementsRes:Array = ["icon_hunlijiefang_fengyin","icon_hunlijiefang_shui","icon_hunlijiefang_huo","icon_hunlijiefang_bing","icon_hunlijiefang_dian","icon_hunlijiefang_feng","icon_hunlijiefang_an","icon_hunlijiefang_tu","icon_hunlijiefang_zilei","icon_hunlijiefang_cangyan","icon_hunlijiefang_shengguang","icon_hunlijiefang_guiying"];
      
      public static const Soul_ElementsName:Array = ["未解放","水","火","冰","电","风","暗","土","紫雷","苍炎","圣光","鬼影"];
      
      public static const NationName:Array = ["","魏国","蜀国","吴国","群雄"];
      
      public static const SoulAttrName:Array = ["","气血","攻击","防御","命中","闪避","暴击","坚韧","内力"];
      
      public static const SoulWeaponClassName:Array = ["","刀剑","长兵","短兵","远程","法器","奇门"];
      
      public static const SOUL_PAGE_NUM:int = 6;
      
      public static const SOUL_POOL_PAGE_NUM:int = 25;
      
      public static const BUFF_HP_NOW:int = 1;
      
      public static const BUFF_MP_NOW:int = 2;
      
      public static const BUFF_HP_CONSTANT:int = 3;
      
      public static const BUFF_MP_CONSTANT:int = 4;
      
      public static const BUFF_PROPERTY_NOW:int = 5;
      
      public static const BUFF_SCALE_NOW:int = 6;
      
      public static const BUFF_INVINCIBLE:int = 7;
      
      public static const BUFF_SUPER:int = 8;
      
      public static const BUFF_ACTION_RESTRICT:int = 9;
      
      public static const BUFF_SKILL_RESTRICT:int = 10;
      
      public static const BUFF_RESTRICT:int = 11;
      
      public static const BUFF_CHANGE_IDLE_ACT:int = 12;
      
      public static const BUFF_RESTRICT_TO_ACT:int = 13;
      
      public static const BUFF_PAUSE_ACTION:int = 14;
      
      public static const BUFF_PROPERTY_FOREVER:int = 15;
      
      public static const BUFF_SWITCH_KEYCODE:int = 16;
      
      public static const BUFF_ADD_STR_FOREVER:int = 18;
      
      public static const BUFF_ADD_INT_FOREVER:int = 19;
      
      public static const BUFF_ADD_STA_FOREVER:int = 20;
      
      public static const BUFF_ADD_DEX_FOREVER:int = 21;
      
      public static const BUFF_ADD_AGI_FOREVER:int = 22;
      
      public static const BUFF_RIDING:int = 23;
      
      public static const BUFF_MOVE_SPEED:int = 24;
      
      public static const BUFF_DOUBLE_EXP:int = 25;
      
      public static const BUFF_CUSTOM:int = 26;
      
      public static const BUFF_DAMAGE_DELAY:int = 27;
      
      public static const BUFF_HIDING:int = 28;
      
      public static const BUFF_GHOST:int = 29;
      
      public static const BUFF_PAUSE_ALL:int = 30;
      
      public static const BUFF_LOCK_HP:int = 31;
      
      public static const BUFF_CHANGE_MODEL:int = 32;
      
      public static const BUFF_COMMON_TEST:int = 33;
      
      public static const BUFF_SKILL_LESSCOST:int = 34;
      
      public static const BUFF_CHAIN:int = 37;
      
      public static const BUFF_NOTREDUCE_HP:int = 36;
      
      public static const BUFF_DAMAGE_FLOOR:int = 38;
      
      public static const BUFF_BREAK_SOUL:int = 39;
      
      public static const BUFF_MOVE_POINT:int = 42;
      
      public static const BUFF_SWIM_SOUL:int = 44;
      
      public static const BUFF_BEAST_INVINCIBLE:int = 45;
      
      public static const BUFF_RELEASE_EXTRA_SKILL:int = 46;
      
      public static const BUFF_CHANGE_SKILL:int = 47;
      
      public static const BUFF_48:int = 48;
      
      public static const BUFF_FULL_HIDE:int = 50;
      
      public static const BUFF_CHANGE_HEIGHT:int = 51;
      
      public static const BUFF_MAP_MASK:int = 53;
      
      public static const BUFF_CLEAR_LANGUAGE:int = 54;
      
      public static const BUFF_SKILL_LESSCOST_2:int = 56;
      
      public static const BUFF_MAP_COLOR:int = 57;
      
      public static const BUFF_MOVE_CTRL_KEY:int = 59;
      
      public static const BUFF_DMP_CONSTANT:int = 60;
      
      public static const BUFF_EMP_FMP_CHANGE:int = 61;
      
      public static const BUFF_CHANGE_ACT:int = 65;
      
      public static const BUFF_CHANGE_MAX_HP:int = 66;
      
      public static const BUFF_EFFECT_UP:int = 1;
      
      public static const BUFF_EFFECT_DOWN:int = 2;
      
      public static const FILTER_WHITE_OUT:int = 1;
      
      public static const FILTER_UPDOWN_OUT:int = 2;
      
      public static const PROP_FIT:int = 1;
      
      public static const PROP_RENEW:int = 2;
      
      public static const PROP_STUFF:int = 3;
      
      public static const PROP_MISSION:int = 4;
      
      public static const PROP_STONE:int = 5;
      
      public static const PROP_RIRDING:int = 6;
      
      public static const PROP_TRANS:int = 7;
      
      public static const PROP_CHEST:int = 8;
      
      public static const QUALITY_1:uint = 1;
      
      public static const QUALITY_2:uint = 2;
      
      public static const QUALITY_3:uint = 3;
      
      public static const QUALITY_4:uint = 4;
      
      public static const QUALITY_5:uint = 5;
      
      public static const USE_SHAPE:int = 1;
      
      public static const SPLIT_SHAPE:int = 2;
      
      public static const DROP_SHAPE:int = 3;
      
      public static const SAFE_SHAPE:int = 4;
      
      public static const REPAIR_SHAPE:int = 5;
      
      public static const BAR_SKILL:int = 1;
      
      public static const BAR_RIDING:int = 2;
      
      public static const BAR_PRODUCT:int = 3;
      
      public static const OPTION_SELF:uint = 1;
      
      public static const OPTION_MEMBER:uint = 2;
      
      public static const OPTION_OTHER:uint = 3;
      
      public static const OPTION_CHAT:uint = 4;
      
      public static const OPTION_FRIEND:uint = 5;
      
      public static const OPTION_ENEMY:uint = 6;
      
      public static const OPTION_BLACKLIST:uint = 7;
      
      public static const OPTION_WAITING:uint = 8;
      
      public static const OPTION_RECENT:uint = 9;
      
      public static const OPTION_MESSAGE:uint = 10;
      
      public static const OPTION_GODCAMP:uint = 11;
      
      public static const IK1_GOLD:uint = 0;
      
      public static const IK1_EQUIP:uint = 1;
      
      public static const IK1_FOOD:uint = 2;
      
      public static const IK1_TASK:uint = 3;
      
      public static const IK1_STONE:uint = 4;
      
      public static const IK1_GENERAL:uint = 5;
      
      public static const IK1_RIDE:uint = 6;
      
      public static const IK1_SYSTEM:uint = 7;
      
      public static const IK1_CHARGED:uint = 8;
      
      public static const IK1_MAT:uint = 9;
      
      public static const IK1_BOOK:uint = 10;
      
      public static const IK1_NIUDAN:uint = 11;
      
      public static const IK1_EXP:uint = 12;
      
      public static const IK1_TOKEN_NUM:uint = 13;
      
      public static const IK1_MENTAL_METHOD:uint = 31;
      
      public static const IK2_CLOTHETC:uint = 14;
      
      public static const IK2_JADE:uint = 15;
      
      public static const IK2_SOUL:uint = 16;
      
      public static const IK2_FILLSTONE:uint = 17;
      
      public static const IK2_STARSTONE:uint = 18;
      
      public static const IK2_FOOD:uint = 19;
      
      public static const IK2_TASK_HERO:uint = 20;
      
      public static const IK2_SYSTEM:uint = 21;
      
      public static const IK2_HOLEMAT:uint = 22;
      
      public static const IK2_STARMAT:uint = 23;
      
      public static const IK2_JADEBOOK:uint = 24;
      
      public static const IK2_GUAXIANGMAT:uint = 25;
      
      public static const IK2_SOULBOOK:uint = 26;
      
      public static const IK2_FIXSTARSTONE:uint = 27;
      
      public static const IK1_NEW_GOLD:uint = 30;
      
      public static const IK2_CLOTHETC_SPIRIT:uint = 11;
      
      public static const IK2_SOUL_BACKGROUND:uint = 12;
      
      public static const IK2_CLOTHETC_HEAD:uint = 7;
      
      public static const IK2_CLOTHETC_BODY:uint = 8;
      
      public static const IK2_CLOTHETC_WEAPON:uint = 9;
      
      public static const IK2_CLOTHETC_BACK:uint = 10;
      
      public static const IK2_CLOTH_FACE:uint = 20;
      
      public static const IK2_CLOTH_TROUSERS:uint = 21;
      
      public static const IK2_CLOTH_SHOES:uint = 22;
      
      public static const IK2_CLOTH_BACKGROUND:uint = 23;
      
      public static const IK2_MENTAL_METHOD:uint = 211;
      
      public static const IK2_MENTAL_METHOD_MATERIAL:uint = 212;
      
      public static const IK2_MENTAL_METHOD_EXPLOIT:uint = 213;
      
      public static const PROXY_ICON:String = "SJ_Common_ProxyIcon";
      
      public static const SCENE_EFFECT_JUMPUP:int = 12;
      
      public static const SCENE_EFFECT_DROPDOWN:int = 13;
      
      public static const COOL_TIME_ID:int = 1;
      
      public static const COOL_WAITINGLIST_ID:int = 2;
      
      public static const COOL_WAITINGLIST_TIME:int = 30000;
      
      public static const COOL_WATINGTEAM_ID:int = 3;
      
      public static const COOL_WAITINGTEAM_LIST:int = 30000;
      
      public static const COOL_APPLY_ID:int = 4;
      
      public static const COOL_APPLY_TIME:int = 10000;
      
      public static const PERPAGE:int = 10;
      
      public static const RANKING_LEVEL:int = 1;
      
      public static const RANKING_UNION:int = 2;
      
      public static const RANKING_VERSUS:int = 3;
      
      public static const RANKING_PET:int = 4;
      
      public static const RANKING_TOWER:int = 5;
      
      public static const RANKING_DEFENCE:int = 6;
      
      public static const RANKING_HOME:int = 7;
      
      public static const RANKING_VOICE:int = 8;
      
      public static const LIMIT_ACCOUNT:int = 15;
      
      public static const LIMIT_NAME:int = 12;
      
      public static const BUTTON_ENABLED:int = -1;
      
      public static const BUTTON_DISABLED:int = 1;
      
      public static const BACKPACK_USE:int = 1;
      
      public static const BACKPACK_TIDY:int = 2;
      
      public static const BACKPACK_SPLIT:int = 3;
      
      public static const BACKPACK_DROP:int = 4;
      
      public static const PROXY_RESOURCE_NONE:int = 0;
      
      public static const PROXY_RESOURCE_UI:int = 1;
      
      public static const PROXY_RESOURCE_MAP_BG:int = 2;
      
      public static const PROXY_RESOURCE_PLAYER:int = 3;
      
      public static const PROXY_RESOURCE_NPC:int = 4;
      
      public static const PROXY_RESOURCE_MONSTER:int = 5;
      
      public static const PROXY_RESOURCE_ICON:int = 6;
      
      public static const PROXY_RESOURCE_ITEM:int = 7;
      
      public static const PROXY_RESOURCE_SKILL:int = 8;
      
      public static const PROXY_RESOURCE_MAP_ITEM:int = 9;
      
      public static const PROXY_RESOURCE_SHOOT_ITEM:int = 10;
      
      public static const PROXY_RESOURCE_PLAYER_OTHER_PART:int = 11;
      
      public static const PROXY_RESOURCE_MAP_EFFECT:int = 12;
      
      public static const PROXY_RESOURCE_CHEST_EFFECT:int = 13;
      
      public static const PROXY_RESOURCE_SOUL_SMALL_AVATAR:int = 15;
      
      public static const PROXY_RESOURCE_AVATAR_NPC:int = 16;
      
      public static const PROXY_RESOURCE_SOUND:int = 50;
      
      public static const PROXY_RESOURCE_ACTIVITY:int = 60;
      
      public static const PROXY_RESOURCE_NEWSPAPER:int = 70;
      
      public static const PROXY_RESOURCE_MODULE:int = 80;
      
      public static const PROXY_RESOURCE_MINIGAME:int = 90;
      
      public static const PROXY_DYNAMIC:int = 99;
      
      public static const PROXY_VIDEO:int = 100;
      
      public static const PROXY_LOCAL:int = 110;
      
      public static const PK_MODE:Array = ["组队战","1对1","2对2","3对3","4对4","车轮战"];
      
      public static const CAMP_BLUE:int = 0;
      
      public static const CAMP_RED:int = 1;
      
      public static const READY_HOST:int = 2;
      
      public static const READY_OK:int = 1;
      
      public static const READY_CANCEL:int = 0;
      
      public static const POSITION_OPEN:int = 0;
      
      public static const POSITION_CLOSE:int = -1;
      
      public static const BLOCK_KEY_MOVE_CLICK_MAP:int = -2;
      
      public static const BLOCK_KEY_MOVE_NORMAL_MOVE:int = -1;
      
      public static const STATION_BEGIN:int = 1;
      
      public static const ID_EQUIPMENT:int = 2;
      
      public static const ID_BACKPACK:int = 1;
      
      public static const ID_FASHION:int = 5;
      
      public static const ID_TREASURE:int = 6;
      
      public static const FEED_SOUL_LOCK_ITEM:int = 0;
      
      public static const RESOLVE_SOUL_LOCK_ITEM:int = 1;
      
      public static const SPIRIT_SOUL_LOCK_ITEM:int = 2;
      
      public static const SHOP_SELL_LOCK_ITEM:int = 3;
      
      public static const MALL_ALL:int = 0;
      
      public static const MALL_FORGE_FAST:int = 1;
      
      public static const MALL_SOULINT_FAST:int = 2;
      
      public static const SPEED_COMPETE_ROOM_TYPE:Array = [700001];
      
      public static const SOUL_FORCE_ITEM:Array = [12047,12055,12056];
      
      public static const MENTAL_METHOD_ITEM:Array = [6610001,6610006,6610000];
      
      public static const QIHUN_ITEM:Array = [100000,100001,100004];
      
      public function constCFG()
      {
         super();
      }
      
      public static function get GRAVITY() : Number
      {
         if(g_gravity / 43.99 != g_gravity_backup)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.CHECK_OUT_CHEAT,["gravity",1]));
            return g_gravity_backup * 43.99;
         }
         return g_gravity;
      }
      
      public static function get DROP_TIME_FIX_CONST() : Number
      {
         if(g_droptime_fix / 43.99 != g_droptime_fix_backup)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.CHECK_OUT_CHEAT,["droptimefix",1]));
            return g_droptime_fix_backup * 43.99;
         }
         return g_droptime_fix;
      }
      
      public static function getQualityIcon(param1:PropBaseData) : String
      {
         var _loc2_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(param1.itemId);
         if(_loc2_.isGhost > 0 && param1.quality > 2)
         {
            switch(_loc2_.isGhost)
            {
               case 1:
                  if(param1.quality == 3)
                  {
                     return "icon_jiyuan";
                  }
                  if(param1.quality == 4)
                  {
                     return "icon_dunwu";
                  }
                  break;
               case 2:
                  if(param1.quality == 3)
                  {
                     return "icon_zhiniang";
                  }
                  if(param1.quality == 4)
                  {
                     return "icon_tuobian";
                  }
                  break;
               case 3:
                  if(param1.quality == 3)
                  {
                     return "icon_bailian";
                  }
                  if(param1.quality == 4)
                  {
                     return "icon_chaotuo";
                  }
            }
         }
         return Soul_Quality_Icon1[param1.quality];
      }
      
      public static function getIndexBySuitId(param1:int) : int
      {
         var _loc2_:int = 0;
         while(_loc2_ < 8)
         {
            if(param1 == Suit_Id_Map[_loc2_])
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return -1;
      }
      
      public static function getNameByQuality(param1:int) : String
      {
         switch(param1)
         {
            case 94:
               return "一般";
            case 96:
               return "良";
            case 98:
               return "优+";
            case 100:
               return "极";
            default:
               return "";
         }
      }
   }
}

