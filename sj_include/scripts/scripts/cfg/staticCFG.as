package cfg
{
   import flash.display.InteractiveObject;
   import utils.HashMap;
   
   public class staticCFG
   {
      
      public static var catch_cat_check_const:int;
      
      private static var m_catching:Boolean;
      
      private static var m_isPkMode:Boolean;
      
      private static var s_mapID:int;
      
      public static var count_ExChange:int;
      
      public static var count_Hunter:int;
      
      public static var count_EnergyBuy:int;
      
      public static var userName:String;
      
      public static var userNameMD5:String;
      
      public static var autoOpenChooseChannel:Boolean;
      
      public static var vipInfo:int;
      
      private static var m_regionType:int;
      
      public static var isStopPreload:Boolean;
      
      public static const GAME_AREA_CITY:int = 1;
      
      public static const GAME_AREA_INSTANCE:int = 2;
      
      public static const GAME_AREA_PK:int = 3;
      
      public static const GAME_AREA_TD:int = 5;
      
      public static const GAME_AREA_COMMON:int = 8;
      
      public static const NULL_MODE:int = 0;
      
      public static const PK_MODE_COMPETE:int = 1;
      
      public static const PK_MODE_PK2:int = 11;
      
      public static const PK_MODE_PK3:int = 12;
      
      public static const PK_MODE_INVITE:int = 13;
      
      public static const PK_MODE_PK:int = 2;
      
      public static const HUNTER_MODE:int = 3;
      
      public static const CROSS_MODE:int = 4;
      
      public static const TD_MODE:int = 5;
      
      public static const CATCH_MODE:int = 6;
      
      public static const PASS_MODE:int = 7;
      
      public static const GHOST_MODE:int = 8;
      
      public static const SPEED_COMPETE_MODE:int = 9;
      
      public static const PREPARE_FIGHT_MODE:int = 10;
      
      public static var GOLDEN_FINGER:Boolean = false;
      
      private static var s_gameArea:int = 1;
      
      private static var m_currentFightArea:int = 0;
      
      private static var m_previousFightArea:int = 0;
      
      public static var count_OrbmentBag:Array = [];
      
      public static var debugMode:int = 0;
      
      public static var isShowAttackArea:int = 0;
      
      public static var isShowHurtArea:int = 0;
      
      public static var m_curFous:InteractiveObject = null;
      
      public static var UI_MAPDIALOGPAN_IsOpen:Boolean = false;
      
      public static var UI_taskInfoPanel_isOpen:Boolean = false;
      
      public static var UI_meetPanel_isOpen:Boolean = false;
      
      public static var UI_midMapPanel_isOpen:Boolean = false;
      
      public static var UI_CHECKFITSTAR_ISOPEN:Boolean = false;
      
      public static var menuIsDisabled:Boolean = false;
      
      public static var TASK_BOX:Boolean = true;
      
      public static var TASK_COLLECTION_ID:Array = new Array();
      
      public static var YINZI_BEIGIN:Boolean = false;
      
      private static var s_SpriteList:HashMap = new HashMap();
      
      public static var bPlayerNickShow:Boolean = true;
      
      public static var bShadowShow:Boolean = true;
      
      public static var bPlayerShow:Boolean = true;
      
      public static var gShowPlayerAll:Boolean = true;
      
      public static var OPEN_MAP_GRID:Boolean = false;
      
      public static var TEAM_FOLLOW:Boolean = true;
      
      public static var SKILL_POINT:int = 0;
      
      public static var currentMoveXSpeed:Number = 0;
      
      public static var currentMoveYSpeed:Number = 0;
      
      public static var mapdailogStateID:int = 0;
      
      public static var mapDailogItemID:int = 0;
      
      public static var mapDailogShowType:int = 0;
      
      public static var monsterXYShow:Boolean = false;
      
      public static var monsterNameColor:uint = 16777215;
      
      public static var isRemoveAllMonster:Boolean = false;
      
      public static var isShowBckaCityBtn:Boolean = true;
      
      public static var backpackUseState:int = 0;
      
      public static var backpackTidyState:int = 0;
      
      public static var backpackSplitState:int = 0;
      
      public static var backpackDropState:int = 0;
      
      public static var CAN_USE_ESCKEY:Boolean = true;
      
      public static var GAMESET_NUM:int = 0;
      
      public static var isStageActivate:Boolean = true;
      
      public static var teamBtnVisible:Boolean = false;
      
      public static var mapBtnVisible:Boolean = false;
      
      public static var hasOpenNewsPaper:Boolean = false;
      
      public static var isStopRender:Boolean = false;
      
      public static var guideStopKey:Boolean = false;
      
      public static var otherStopKey:Boolean = false;
      
      public static var gradualOpenStopKey:Boolean = false;
      
      public static var onFrameError:Boolean = false;
      
      public static var preventLogoutTip:Boolean = false;
      
      public static var isPK2Compete:Boolean = false;
      
      public static var isPK3Compete:Boolean = false;
      
      public static var isPKInviteCompete:Boolean = false;
      
      public static var backpackDoubleClick:Boolean = false;
      
      private static const ITEM_FORBIDDEN_QUICK:Array = [22018,22017,22016,22015,12141,12091,12054,12052,12046,12037,12034,12033,12032,12031,12030,12029,12028,12027,12055];
      
      public function staticCFG()
      {
         super();
      }
      
      public static function get isPkMode() : Boolean
      {
         return m_currentFightArea == PK_MODE_COMPETE || m_currentFightArea == PK_MODE_INVITE || m_currentFightArea == PK_MODE_PK || m_currentFightArea == PK_MODE_PK2 || m_currentFightArea == PK_MODE_PK3;
      }
      
      public static function get regionType() : int
      {
         return m_regionType;
      }
      
      public static function set regionType(param1:int) : void
      {
         m_regionType = param1;
      }
      
      public static function set is_catching(param1:Boolean) : void
      {
         m_catching = param1;
      }
      
      public static function get is_catching() : Boolean
      {
         return m_catching;
      }
      
      public static function get currentFightArea() : int
      {
         return m_currentFightArea;
      }
      
      public static function get previousFightArea() : int
      {
         return m_previousFightArea;
      }
      
      public static function get g_mapID() : int
      {
         return s_mapID;
      }
      
      public static function set g_mapID(param1:int) : void
      {
         s_mapID = param1;
         var _loc2_:int = s_mapID / 10000;
         m_previousFightArea = m_currentFightArea;
         switch(_loc2_)
         {
            case 1:
               m_currentFightArea = NULL_MODE;
               break;
            case 2:
            case 3:
            case 61:
               m_currentFightArea = PASS_MODE;
               break;
            case 4:
               m_currentFightArea = GHOST_MODE;
               break;
            case 5:
               _loc2_ = g_mapID / 1000;
               if(_loc2_ == 51)
               {
                  m_currentFightArea = PK_MODE_PK;
               }
               else if(isPK2Compete)
               {
                  m_currentFightArea = PK_MODE_PK2;
               }
               else if(isPK3Compete)
               {
                  m_currentFightArea = PK_MODE_PK3;
               }
               else if(isPKInviteCompete)
               {
                  m_currentFightArea = PK_MODE_INVITE;
               }
               else
               {
                  m_currentFightArea = PK_MODE_COMPETE;
               }
               break;
            case 6:
               m_currentFightArea = TD_MODE;
               break;
            case 7:
               _loc2_ = g_mapID / 1000;
               if(_loc2_ == 70)
               {
                  m_currentFightArea = SPEED_COMPETE_MODE;
               }
               else
               {
                  m_currentFightArea = PREPARE_FIGHT_MODE;
               }
               break;
            case 8:
               m_currentFightArea = HUNTER_MODE;
               break;
            case 9:
               m_currentFightArea = CROSS_MODE;
               break;
            default:
               m_currentFightArea = NULL_MODE;
         }
         if(isCommonArea())
         {
            m_currentFightArea = NULL_MODE;
         }
      }
      
      public static function get GameArea() : int
      {
         return s_gameArea;
      }
      
      public static function set GameArea(param1:int) : void
      {
         s_gameArea = param1;
         if(isCommonArea())
         {
            m_currentFightArea = NULL_MODE;
         }
      }
      
      public static function isHideScene() : Boolean
      {
         if(staticCFG.GameArea == staticCFG.GAME_AREA_CITY)
         {
            return true;
         }
         return false;
      }
      
      public static function isCommonArea() : Boolean
      {
         if(staticCFG.GameArea == staticCFG.GAME_AREA_COMMON)
         {
            return true;
         }
         return false;
      }
      
      public static function isPking() : Boolean
      {
         return staticCFG.GameArea == staticCFG.GAME_AREA_PK;
      }
      
      public static function isInTdPassTower() : Boolean
      {
         return staticCFG.GameArea == staticCFG.GAME_AREA_INSTANCE || staticCFG.GameArea == staticCFG.GAME_AREA_TD;
      }
      
      public static function get SpriteList() : Array
      {
         return s_SpriteList.values();
      }
      
      public static function pushSpriteList(param1:Object) : void
      {
         if(s_SpriteList.containsKey(param1.name))
         {
            return;
         }
         s_SpriteList.put(param1.name,param1);
      }
      
      public static function popSpriteList(param1:Object) : void
      {
         if(!s_SpriteList.containsKey(param1.name))
         {
            return;
         }
         s_SpriteList.remove(param1.name);
      }
      
      public static function checkInWater() : Boolean
      {
         return regionType == 1 || regionType == 2;
      }
      
      public static function checkIsQuickForbidden(param1:int) : Boolean
      {
         return ITEM_FORBIDDEN_QUICK.indexOf(param1) != -1;
      }
   }
}

