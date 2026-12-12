package func.barracks.godCamp
{
   import func.barracks.data.GodCampMemberData;
   
   public class GodCampFuncCfg
   {
      
      public static const FUNC_CHANGE_NAME:int = 0;
      
      public static const FUNC_LEVELUP:int = 1;
      
      public static const FUNC_RECRUIT:int = 2;
      
      public static const FUNC_DONATE:int = 3;
      
      public static const FUNC_MISSION_REWARD:int = 4;
      
      public static const FUNC_REFRESH:int = 5;
      
      public static const FUNC_KICK_MEMBER:int = 6;
      
      public static const FUNC_ADD_FRIEND:int = 7;
      
      public static const FUNC_GET_ENERGY:int = 8;
      
      public static const FUNC_GET_VIGOUR:int = 9;
      
      public static const FUNC_ANNOUNCE:int = 10;
      
      public static const FUNC_EXAMINE:int = 11;
      
      public static const FUNC_ALTER_POS:int = 12;
      
      public static const FUNC_BUY:int = 13;
      
      public static const FUNC_QUIT:int = 14;
      
      public static const FUNC_DISMISS:int = 15;
      
      public static const FUNC_RECOVER:int = 16;
      
      public static const FUNC_REJECT:int = 17;
      
      public static const FUNC_JOIN:int = 18;
      
      public static const FUNC_CREATE:int = 19;
      
      public static const FUNC_SEARCH:int = 20;
      
      public static const FUNC_BLESS:int = 21;
      
      public static const FUNC_BLESS_LEVEL:int = 22;
      
      public static const FUNC_SAVE_ICON:int = 23;
      
      public static const FUNC_CANCEL:int = 51;
      
      public static var FUNC_MISSION_TAKE:int = 52;
      
      public static const FUNC_PRAY:int = 53;
      
      public static const FUNC_CHANGE_NAME_PANEL:int = 100;
      
      public static const FUNC_LEVEL_UP_PANEL:int = 101;
      
      public static const FUNC_RECRUIT_PANEL:int = 102;
      
      public static const FUNC_DONATE_PANEL:int = 103;
      
      public static const FUNC_ANNOUNCE_PANEL:int = 110;
      
      public static const FUNC_VERIFY_PANEL:int = 111;
      
      public static const FUNC_ALTER_POS_PANEL:int = 112;
      
      public static const FUNC_CREATE_PANEL:int = 119;
      
      public static const FUNC_SEARCH_PANEL:int = 120;
      
      public static const FUNC_SAVE_ICON_PANEL:int = 123;
      
      public static const OP_CREATE_BARRACKS:int = 1;
      
      public static const OP_JOIN_BARRACKS:int = 2;
      
      public static const OP_QUIT_BARRACKS:int = 3;
      
      public static const OP_KICK_MEMBER:int = 4;
      
      public static const OP_DONATE_BARRACKS_RES:int = 5;
      
      public static const OP_UPGRADE_BARRACKS_LEVEL:int = 6;
      
      public static const OP_UPDATE_BARRACKS_DATA:int = 7;
      
      public static const OP_GET_BARRACKS_REMOTE:int = 8;
      
      public static const OP_SEARCH_BARRACKS:int = 9;
      
      public static const OP_APPLICANT_JOIN_BARRACKS:int = 10;
      
      public static const OP_DEL_BARRACKS_APPLICANT:int = 11;
      
      public static const OP_AGREE_BARRACKS_APPLICANT:int = 12;
      
      public static const OP_UPDATE_BARRACKS_NOTICE:int = 13;
      
      public static const OP_DISMISS_BARRACKS:int = 14;
      
      public static const OP_REFRESH_BARRACKS_MISSION:int = 15;
      
      public static const OP_CHANGE_MEMBER_TYPE:int = 18;
      
      public static const OP_RENAME_BARRACKS:int = 19;
      
      public static const OP_TRANSFER_BARRACKS:int = 23;
      
      public static const OP_SEARCH_BARRACKS_BY_ID:int = 24;
      
      public static const OP_BARRACKS_BLESS:int = 25;
      
      public static const OP_UPGRADE_BLESSING:int = 26;
      
      public static const OP_BARRACKS_PRAY:int = 27;
      
      public static const OP_BUY_ICON:int = 28;
      
      public static const OP_SET_ICON:int = 29;
      
      public static const OP_ERGENCY:int = 100;
      
      public static const OP_NEED_AGREE:int = 101;
      
      public static const ICON_BEIJING:int = 1;
      
      public static const ICON_BIANJIE:int = 2;
      
      public static const ICON_XIANGZHENG:int = 3;
      
      public static const ICON_ZIMU:int = 4;
      
      private static const RIGHT_BY_POS:Array = [[0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,1,1,0,0,0,0],[1,0,0,0,0,0,0,0,0,1,0,0,1,0,0,1,1,0,1,1,0,0,0,1],[1,1,0,0,0,1,1,0,1,1,1,1,1,0,0,1,1,1,1,1,0,0,1,1],[1,1,1,0,0,1,1,0,1,1,1,1,1,0,0,1,1,1,1,1,0,0,1,1]];
      
      private static const NAME_FUNC:Array = ["改名","升级","招募","捐献","领取任务","刷新任务","删除成员","加为好友","领取能量","领取体力","修改公告","审批申请","修改职位","购买神军石","退出军营","解散军营"];
      
      public function GodCampFuncCfg()
      {
         super();
      }
      
      public static function getFuncName(param1:int) : String
      {
         switch(param1)
         {
            case 18:
               return "申请加入";
            case 19:
               return "创建神军营";
            case 119:
               return "打开创建神军营面板";
            case 120:
               return "打开搜索面板";
            case 101:
               return "打开升级面板";
            case 100:
               return "打开改名面板";
            case 102:
               return "打开招募面板";
            case 21:
               return "祝福充能";
            case 22:
               return "祝福升级";
            default:
               return NAME_FUNC[param1];
         }
      }
      
      public static function checkHaveRight(param1:int, param2:int, param3:int = 0) : Boolean
      {
         var _loc4_:Array = RIGHT_BY_POS;
         if(param2 >= 100)
         {
            param2 -= 100;
         }
         if(_loc4_[param1] != null && _loc4_[param1][param2] != null && _loc4_[param1][param2] == 0)
         {
            if(checkLevelEnable(param3))
            {
               return true;
            }
         }
         else if(_loc4_[param1] == null || _loc4_[param1][param2] == null)
         {
            if(checkLevelEnable(param3))
            {
               return true;
            }
         }
         return false;
      }
      
      public static function checkLevelEnable(param1:int) : Boolean
      {
         var _loc2_:GodCampMemberData = GodCampControl.getInstance().godCampFuncData.getMemberData(param1,false);
         var _loc3_:int = GodCampControl.getInstance().godCampFuncData.myMemberData.memberType;
         if(_loc2_ && _loc2_.memberType > _loc3_ || _loc2_.memberType == 0)
         {
            return true;
         }
         return false;
      }
   }
}

