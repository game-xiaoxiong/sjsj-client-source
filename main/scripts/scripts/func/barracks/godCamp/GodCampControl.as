package func.barracks.godCamp
{
   import animation.ITween;
   import cfg.Global;
   import cfg.staticCFG;
   import control.DelayManage;
   import control.MoneyControl;
   import control.TweenControl;
   import control.load.ResetBitmap;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import control.ui.ChatMessageControl;
   import data.DataChatMsg;
   import data.GameData;
   import data.PackRewardConfigData;
   import data.PackRewardConfigDataItem;
   import data.PlayerData;
   import data.friendData.ReceiveChatMsgData;
   import event.BarrackChatEvent;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import func.barracks.data.GodCampConfigData;
   import func.barracks.data.GodCampIconConfigData;
   import func.barracks.data.GodCampIconConfigDataItem;
   import func.barracks.data.GodCampMemberData;
   import func.barracks.data.GodCampMissionData;
   import func.barracks.godCamp.godcampBless.GodCampBlessDataControl;
   import func.barracks.godCamp.ui.GodCampAnnouncePanel;
   import func.barracks.godCamp.ui.GodCampBasePanel;
   import func.barracks.godCamp.ui.GodCampBuyPanel;
   import func.barracks.godCamp.ui.GodCampChangeName;
   import func.barracks.godCamp.ui.GodCampChangePosPanel;
   import func.barracks.godCamp.ui.GodCampCreatePanel;
   import func.barracks.godCamp.ui.GodCampDonate;
   import func.barracks.godCamp.ui.GodCampHelpPanel;
   import func.barracks.godCamp.ui.GodCampIconHolder;
   import func.barracks.godCamp.ui.GodCampIconPanel;
   import func.barracks.godCamp.ui.GodCampLevelUp;
   import func.barracks.godCamp.ui.GodCampPanel;
   import func.barracks.godCamp.ui.GodCampSearchPanel;
   import func.barracks.godCamp.ui.GodCampVerifyPanel;
   import func.barracks.invite.BarracksInvitePanel;
   import func.barracks.protocal.GodCampSend;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.HomeBuildingData;
   import func.kingdom.data.KingdomDataControl;
   import func.nation.UnitedNationsModule;
   import func.springSoulBack.QuestionBtnControl;
   import risk.sociaty.RickSociatyNameRequest;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonCheckBoxGroup;
   import ui.commonComponent.CommonInputText;
   import ui.commonComponent.CommonNumberChoose;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class GodCampControl implements ITween
   {
      
      private static var g_instance:GodCampControl;
      
      public static const CHAT_TITLE_NOTE:int = 0;
      
      public static const CHAT_TITLE_TIP:int = 1;
      
      public static const REFRESH_ALL:int = 0;
      
      public static const REFRESH_BASIC:int = 1;
      
      public static const REFRESH_RES:int = 2;
      
      public static const REFRESH_MEMBER:int = 3;
      
      public static const REFRESH_NOTICE:int = 4;
      
      public static const REFRESH_APPLY:int = 5;
      
      public static const REFRESH_MISSION:int = 6;
      
      public static const REFRESH_ROOM:int = 7;
      
      public static const REFRESH_BLESS:int = 8;
      
      public static const REFRESH_ICON:int = 9;
      
      public static const NOTE_URGENCY:int = 1;
      
      public static const NOTE_LEVEL_UP:int = 2;
      
      public static const NOTE_REFRESH:int = 3;
      
      public static const NOTE_NEED_APPLY:int = 4;
      
      public static const NOTE_RENAME:int = 5;
      
      public static const NOTE_TRANSFER:int = 6;
      
      public static const NOTE_NEED_CHARGE:int = 7;
      
      public static const NOTE_NEED_PRAY:int = 8;
      
      public static const LINK_EVT_BLESS:String = "GodCampBless";
      
      public static const LINK_EVT_VERIFY:String = "GodCampVerify";
      
      public static const REFRESH_CAMPLIST_NORMAL:int = 10;
      
      public static const REFRESH_CAMPLIST_SEARCH:int = 11;
      
      public static const REFRESH_CAMPLIST_APPLYED:int = 12;
      
      public static const TIP_CAMPPASS:int = 1;
      
      public static const TIP_LEVELUP:int = 2;
      
      public static const TIP_REFRESH:int = 3;
      
      public static const PANEL_MAIN:String = "MainView";
      
      public static const PANEL_SEARCH:String = "Search";
      
      public static const PANEL_LEVELUP:String = "Levelup";
      
      public static const PANEL_DONATE:String = "Donate";
      
      public static const PANEL_CREATE:String = "Create";
      
      public static const PANEL_CHANGENAME:String = "ChangeName";
      
      public static const PANEL_ANNOUNCEMENT:String = "Announcement";
      
      public static const PANEL_RECRUIT:String = "Recruit";
      
      public static const PANEL_VERIFY:String = "Verify";
      
      public static const PANEL_ALTERPOS:String = "Position";
      
      public static const PANEL_HELP:String = "Help";
      
      public static const PANEL_SETICON:String = "SetIcon";
      
      public static const PANEL_BUY_ICON:String = "BuyIcon";
      
      public static const CHAT_TITLE_ARR:Array = ["[军营通告]","[军营提醒]"];
      
      private var m_godCampPanel:GodCampPanel;
      
      private var m_godCampCreatePanel:GodCampCreatePanel;
      
      private var m_godCampSearchPanel:GodCampSearchPanel;
      
      private var m_godCampFuncData:GodCampBuildingData;
      
      private var m_godcampReportBtn:MovieClip;
      
      private var m_currentOpResult:GodCampOpResult;
      
      private var m_levelUpType:int = 0;
      
      private var m_myGodCampIconData:GodCampIconData;
      
      public var taskExploitList:Array = [];
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      public var needWait:Boolean = true;
      
      public var m_isAlert:int;
      
      public var m_isJointImpeach:int;
      
      public var m_impeachEndTime:int;
      
      public var m_ImpeachList:Array;
      
      private var m_godCampPanelDic:Dictionary = new Dictionary();
      
      private var m_rewardTip:String = "";
      
      public var m_deltaTime:int = 0;
      
      public function GodCampControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(g_instance)
         {
            throw Error("单例");
         }
         m_myGodCampIconData = new GodCampIconData();
         m_godCampFuncData = KingdomDataControl.getInstance().getBuildingData(8) as GodCampBuildingData;
         Global.g_LocalEvents.addEventListener("BarrackChatEvent_RECV_MSG",onRecvBarrackMsg);
      }
      
      public static function getInstance() : GodCampControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new GodCampControl();
         return g_instance;
      }
      
      public function get myGodCampIconData() : GodCampIconData
      {
         return m_myGodCampIconData;
      }
      
      public function get levelUpType() : int
      {
         return m_levelUpType;
      }
      
      public function set levelUpType(param1:int) : void
      {
         m_levelUpType = param1;
      }
      
      public function checkSomeOneIsInCamp(param1:int) : Boolean
      {
         var _loc2_:GodCampMemberData = m_godCampFuncData.getMemberData(param1);
         return _loc2_ != null && _loc2_.memberType != 0;
      }
      
      public function get rewardTip() : String
      {
         return m_rewardTip;
      }
      
      public function get godCampFuncData() : GodCampBuildingData
      {
         return m_godCampFuncData;
      }
      
      public function checkMemberFull() : Boolean
      {
         if(godCampFuncData.level == 0)
         {
            return true;
         }
         var _loc1_:int = GodCampConfigData.getInstance().getPosCountByLevel(godCampFuncData.level).total;
         if(godCampFuncData.memberPlayerVec.length >= _loc1_)
         {
            return true;
         }
         return false;
      }
      
      public function pushOpResult(param1:GodCampOpResult) : void
      {
         m_currentOpResult = param1;
         if(m_godcampReportBtn == null)
         {
            m_godcampReportBtn = Global.g_ResourcesManager.getResForDisObj("NewInterface_Message_GodCamp") as MovieClip;
            m_godcampReportBtn.buttonMode = true;
         }
         QuestionBtnControl.getInstance().removeBtn(m_godcampReportBtn);
         m_godcampReportBtn.play();
         QuestionBtnControl.getInstance().pushDispObj(m_godcampReportBtn,showCurrentReport,true);
      }
      
      private function showCurrentReport() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         _loc2_ = "";
         switch(m_currentOpResult.opType)
         {
            case 4:
               _loc2_ = StringUtil.format("你已经被[{0}]请出了军营\n<font color=\'#ff0000\'>{1}</font>",m_currentOpResult.nameFrom,m_currentOpResult.barrackName);
               _loc1_ = new PromptMsgCanCallBack(_loc2_,"神军营通告",3);
               _loc1_.yesLabel = "确认";
               PromptWindowControl.getInstance().prompt(_loc1_);
               break;
            case 12:
               _loc2_ = StringUtil.format("军营【{0}】已通过您的申请，恭喜你已成为神军营大家族中的一员！",m_currentOpResult.barrackName);
               _loc1_ = new PromptMsgCanCallBack(_loc2_,"神军营通告",4);
               _loc1_.yesCallBack = GodCampControl.getInstance().openCurrentPanel;
               _loc1_.yesLabel = "去看看";
               _loc1_.noLabel = "取消";
               PromptWindowControl.getInstance().prompt(_loc1_);
               break;
            case 6:
               _loc2_ = StringUtil.format("神军营升级了，军营长感激你们的慷慨捐献");
               _loc1_ = new PromptMsgCanCallBack(_loc2_,"神军营通告",4);
               _loc1_.yesCallBack = GodCampControl.getInstance().openCurrentPanel;
               _loc1_.yesLabel = "去看看";
               _loc1_.noLabel = "取消";
               PromptWindowControl.getInstance().prompt(_loc1_);
               break;
            case 15:
               _loc2_ = StringUtil.format("神军营任务刷新了，快去军营领取任务吧");
               _loc1_ = new PromptMsgCanCallBack(_loc2_,"神军营通告",4);
               _loc1_.yesCallBack = GodCampControl.getInstance().openCurrentPanel;
               _loc1_.yesLabel = "去看看";
               _loc1_.noLabel = "取消";
               PromptWindowControl.getInstance().prompt(_loc1_);
               break;
            case 100:
               _loc2_ = StringUtil.format("军营长发出了紧急召唤令, 请到神军营集合");
               _loc1_ = new PromptMsgCanCallBack(_loc2_,"神军营通告",4);
               _loc1_.yesCallBack = GodCampControl.getInstance().openCurrentPanel;
               _loc1_.yesLabel = "去看看";
               _loc1_.noLabel = "取消";
               PromptWindowControl.getInstance().prompt(_loc1_);
               break;
            case 14:
               _loc2_ = StringUtil.format("神军营已经被解散");
               _loc1_ = new PromptMsgCanCallBack(_loc2_,"神军营通告",3);
               _loc1_.yesLabel = "确定";
               PromptWindowControl.getInstance().prompt(_loc1_);
               break;
            case 23:
               _loc2_ = StringUtil.format("原军营长将职位转让出去了");
               _loc1_ = new PromptMsgCanCallBack(_loc2_,"神军营通告",3);
               _loc1_.yesLabel = "确定";
               PromptWindowControl.getInstance().prompt(_loc1_);
               break;
            case 19:
               _loc2_ = StringUtil.format("军营长重新命名了神军营，希望有个新的开始");
               _loc1_ = new PromptMsgCanCallBack(_loc2_,"神军营通告",3);
               _loc1_.yesLabel = "确定";
               PromptWindowControl.getInstance().prompt(_loc1_);
         }
      }
      
      private function reBuildMsg(param1:ReceiveChatMsgData) : int
      {
         var _loc2_:String = null;
         var _loc3_:String = param1.message.msgStr;
         if(StringUtil.beginsWith(_loc3_,"<") && Boolean(StringUtil.endsWith(_loc3_,">")))
         {
            _loc2_ = _loc3_.substring(1,_loc3_.length - 1);
            switch(int(_loc2_) - 1)
            {
               case 0:
                  param1.message.msgStr = "军营长发出了紧急召唤令, 请到神军营集合";
                  param1.roleName = CHAT_TITLE_ARR[0];
                  param1.roleID = -1;
                  return 100;
               case 1:
                  param1.message.msgStr = "神军营升级了，军营长感激你们的慷慨捐献";
                  param1.roleName = CHAT_TITLE_ARR[0];
                  param1.roleID = -1;
                  return 6;
               case 2:
                  param1.message.msgStr = "神军营任务刷新了，快去军营领取任务吧";
                  param1.roleName = CHAT_TITLE_ARR[0];
                  param1.roleID = -1;
                  return 15;
               case 3:
                  param1.message.msgStr = "有小武将申请加入你的神军营，请及时处理 【<u><a href=\'event:GodCampVerify\'>现在就去</a></u>】】";
                  param1.roleName = CHAT_TITLE_ARR[1];
                  param1.roleID = -1;
                  return 0;
               case 4:
                  param1.message.msgStr = "军营长重新命名了神军营，希望有个新的开始";
                  param1.roleName = CHAT_TITLE_ARR[0];
                  param1.roleID = -1;
                  break;
               case 5:
                  param1.message.msgStr = "原军营长把职位转让给了别人";
                  param1.roleName = CHAT_TITLE_ARR[0];
                  param1.roleID = -1;
                  break;
               case 6:
                  param1.message.msgStr = "你今天还没有进行军营祝福充能 【<u><a href=\'event:GodCampBless\'>现在就去</a></u>】";
                  param1.roleName = CHAT_TITLE_ARR[1];
                  param1.roleID = -1;
                  break;
               case 7:
                  param1.message.msgStr = "快来祈祷军营祝福，<font color=\'#ffff00\'>明天</font>即可获得祝福BUFF 【<u><a href=\'event:GodCampBless\'>现在就去</a></u>】";
                  param1.roleName = CHAT_TITLE_ARR[1];
                  param1.roleID = -1;
            }
         }
         return 0;
      }
      
      public function pushCampTip(param1:int) : void
      {
         var _loc2_:ReceiveChatMsgData = new ReceiveChatMsgData();
         _loc2_.message = new DataChatMsg();
         _loc2_.message.msgStr = "<" + param1 + ">";
         reBuildMsg(_loc2_);
         (getGodCampPanel("MainView") as GodCampPanel).recvBarrackMsg(_loc2_);
      }
      
      protected function onRecvBarrackMsg(param1:BarrackChatEvent) : void
      {
         var _loc3_:GodCampOpResult = null;
         var _loc4_:ReceiveChatMsgData = param1.receiveChatMsg;
         var _loc2_:int = reBuildMsg(_loc4_);
         m_godCampFuncData.pushChatMsg(_loc4_);
         updateGodCampPanel("MainView");
         if(_loc2_ != 0 && getGodCampPanel("MainView").isPopUp == false)
         {
            _loc3_ = new GodCampOpResult();
            _loc3_.opType = _loc2_;
            pushOpResult(_loc3_);
         }
      }
      
      public function getGodCampPanel(param1:String = "MainView") : GodCampBasePanel
      {
         if(m_godCampPanelDic[param1] == null)
         {
            switch(param1)
            {
               case "MainView":
                  m_godCampPanelDic[param1] = new GodCampPanel();
                  break;
               case "ChangeName":
                  m_godCampPanelDic[param1] = new GodCampChangeName();
                  break;
               case "Create":
                  m_godCampPanelDic[param1] = new GodCampCreatePanel();
                  break;
               case "Search":
                  m_godCampPanelDic[param1] = new GodCampSearchPanel();
                  break;
               case "Recruit":
                  m_godCampPanelDic[param1] = new BarracksInvitePanel();
                  break;
               case "Verify":
                  m_godCampPanelDic[param1] = new GodCampVerifyPanel();
                  break;
               case "Levelup":
                  m_godCampPanelDic[param1] = new GodCampLevelUp();
                  break;
               case "Donate":
                  m_godCampPanelDic[param1] = new GodCampDonate();
                  break;
               case "Announcement":
                  m_godCampPanelDic[param1] = new GodCampAnnouncePanel();
                  break;
               case "Position":
                  m_godCampPanelDic[param1] = new GodCampChangePosPanel();
                  break;
               case "Help":
                  m_godCampPanelDic[param1] = new GodCampHelpPanel();
                  break;
               case "SetIcon":
                  m_godCampPanelDic[param1] = new GodCampIconPanel();
                  break;
               case "BuyIcon":
                  m_godCampPanelDic[param1] = new GodCampBuyPanel();
            }
            return m_godCampPanelDic[param1];
         }
         return m_godCampPanelDic[param1] as GodCampBasePanel;
      }
      
      public function updateGodCampPanel(param1:String = "MainView", param2:int = 0) : void
      {
         getGodCampPanel(param1).refreshType = param2;
         getGodCampPanel(param1).readyToUpdateWhenMainData();
      }
      
      public function openGodCampPanel(param1:String = "MainView") : void
      {
         if(RoomControl.getInstance().isInRoom)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("房间内禁止打开神军营界面，要聊天请移步至世界聊天的军营频道");
            return;
         }
         getGodCampPanel(param1).show();
      }
      
      public function sendNote(param1:int = 1) : void
      {
         var _loc2_:String = "<" + param1 + ">";
         sendMessageBarracks(_loc2_);
      }
      
      public function requestCreate(param1:String = "人渣猫工作室", param2:int = 1) : void
      {
         GodCampSend.requestCreateBarracks(param1,param2);
      }
      
      private function sendMessageBarracks(param1:String) : void
      {
         var _loc2_:int = m_godCampFuncData.myMemberData.godCampId;
         var _loc3_:String = param1;
         ChatMessageControl.getInstance().sendChatMsg_Group(_loc2_,_loc3_);
      }
      
      public function updateAll() : void
      {
      }
      
      public function requestChangeName(param1:String, param2:Array) : void
      {
         var _changeName:String = param1;
         var _paramArr:Array = param2;
         var fnCallback:Function = function():void
         {
            var _str:String;
            var _prompt:PromptMsgCanCallBack;
            var realChange:*;
            if(StringUtil.getMaskWord().IsKeyWord(_changeName))
            {
               (_paramArr[0] as CommonInputText).setText(StringUtil.getMaskWord().KeyWord(_changeName));
               PromptControl.getInstance().autoDestroyTextAtMousePosition("创建的名字含有敏感词");
               return;
            }
            if(_changeName == "")
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("请输入神军营名字");
               return;
            }
            if(checkRenameRes())
            {
               realChange = function():void
               {
                  GodCampSend.request_rename_barracks(_changeName);
               };
               _str = "即将重命名神军营: " + _changeName;
               _prompt = new PromptMsgCanCallBack(_str,"系统提示",4);
               _prompt.yesLabel = "确认";
               _prompt.noLabel = "取消";
               _prompt.yesCallBack = realChange;
               PromptWindowControl.getInstance().prompt(_prompt);
            }
            else
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("你没有【军营改名卡】，请去商城购买");
            }
         };
         var failCallback:Function = function():void
         {
         };
         RickSociatyNameRequest.checkName(_changeName,fnCallback,failCallback,true,true);
      }
      
      private function checkRenameRes() : Boolean
      {
         if(GameData.g_goodsList.getCountByItemId(12192) > 0)
         {
            return true;
         }
         return false;
      }
      
      public function requestLevelUp(param1:int = 0) : void
      {
         var _loc3_:HomeBuildingData = null;
         var _loc2_:String = null;
         if(param1 == 0)
         {
            _loc3_ = KingdomDataControl.getInstance().getBuildingData_type_pid(1,godCampFuncData.generalMemberData.playerData.id) as HomeBuildingData;
            if(_loc3_.level == 1)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("批文未到, 请等待1至3秒后重试");
            }
            else if(_loc3_.level <= godCampFuncData.level)
            {
               _loc2_ = godCampFuncData.generalId == GameData.me.id ? "您" : "军营长";
               PromptControl.getInstance().autoDestroyTextAtMousePosition(_loc2_ + "的主城等级不足, 无法继续升级神军营");
            }
            else if(checkLevelUpResEnough())
            {
               GodCampSend.request_upgrade_barracks();
               getGodCampPanel("Levelup").hide();
            }
            else
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("神军营仓库资源不足，无法升级");
            }
         }
         else
         {
            requestBlessLevel(param1);
         }
      }
      
      public function openCurrentPanel() : void
      {
         if(staticCFG.currentFightArea != 0)
         {
            PromptControl.getInstance().autoDestroyText("战斗场景中无法进入军营");
            return;
         }
         if(m_godCampFuncData.myMemberData.godCampId != 0)
         {
            openGodCampPanel();
         }
         else if(KingdomDataControl.getInstance().getBuildingLevel(1) >= 5)
         {
            UnitedNationsModule.getInstance().switchTab(104,1);
         }
         else
         {
            openGodCampPanel("Search");
         }
      }
      
      public function openMentalMethodPanel() : void
      {
         if(m_godCampFuncData.myMemberData.godCampId != 0)
         {
            openGodCampPanel();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("需要加入神军营后才能研习心法");
            openGodCampPanel("Search");
         }
      }
      
      public function checkLevelUpResEnough() : Boolean
      {
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = m_godCampFuncData.level;
         var _loc3_:int = _loc2_ + 1 > 25 ? 25 : _loc2_ + 1;
         var _loc6_:Array = [33,34,36];
         var _loc4_:Array = KingdomDataControl.getInstance().getLevelUpCostByBuildingAndLevel(8,_loc3_);
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc1_ = int(_loc6_[_loc5_]);
            if(_loc4_[_loc1_] > m_godCampFuncData.getRes(_loc1_))
            {
               return false;
            }
            _loc5_++;
         }
         return true;
      }
      
      public function countDonate(param1:int, param2:int, param3:int) : int
      {
         var _loc4_:int = 0;
         _loc4_ = _loc4_ + param1;
         _loc4_ = _loc4_ + param2;
         return int(_loc4_ + param3 * 2000);
      }
      
      public function requestDonate(param1:Array) : void
      {
         var _resType:int;
         var _donateValue:int;
         var _str:String;
         var _tipContent:String;
         var _prompt:PromptMsgCanCallBack;
         var _paramArr:Array = param1;
         var realDonate:* = function():void
         {
            getGodCampPanel("Donate").hide();
            GodCampSend.request_barracks_donate(_resNumArr[33],_resNumArr[34],_resNumArr[36]);
         };
         var _resArr:Array = [33,34,36];
         var _resNumArr:Array = [];
         var i:int = 0;
         while(i < _resArr.length)
         {
            _resType = int(_resArr[i]);
            _resNumArr[_resType] = (_paramArr[i] as CommonNumberChoose).curNum;
            if(KingdomDataControl.getInstance().getRealResNumByType(_resType) < _resNumArr[_resType])
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("你并没有那么多的资源可以捐献");
               return;
            }
            i = i + 1;
         }
         _donateValue = countDonate(_resNumArr[33],_resNumArr[34],_resNumArr[36]);
         _tipContent = "";
         if(_donateValue + m_godCampFuncData.myMemberData.donateToday > 5000)
         {
            _str = StringUtil.format("是否捐献\n石头:{0}\n肉块:{1}\n神军石:{2}\n到神军营仓库",_resNumArr[33],_resNumArr[34],_resNumArr[36]);
            _tipContent = "贡献值超过当天上限";
         }
         else
         {
            _str = StringUtil.format("是否捐献\n石头:{0}\n肉块:{1}\n神军石:{2}\n到神军营仓库",_resNumArr[33],_resNumArr[34],_resNumArr[36]);
         }
         _prompt = new PromptMsgCanCallBack(_str,"系统提示",4);
         _prompt.tipContent = _tipContent;
         _prompt.yesLabel = "确认";
         _prompt.noLabel = "取消";
         _prompt.yesCallBack = realDonate;
         PromptWindowControl.getInstance().prompt(_prompt);
      }
      
      public function update(param1:int = 0) : void
      {
         switch(param1)
         {
            case 0:
               updateGodCampPanel("Recruit",param1);
               updateGodCampPanel("MainView",param1);
               updateGodCampPanel("Verify",param1);
               updateGodCampPanel("SetIcon",param1);
               UnitedNationsModule.getInstance().refresh(104);
               break;
            case 1:
               updateGodCampPanel("MainView",param1);
               UnitedNationsModule.getInstance().refresh(104);
               break;
            case 2:
               updateGodCampPanel("MainView",param1);
               UnitedNationsModule.getInstance().refresh(104);
               break;
            case 3:
               updateGodCampPanel("MainView",param1);
               UnitedNationsModule.getInstance().refresh(104);
               break;
            case 4:
               updateGodCampPanel("MainView",param1);
               break;
            case 5:
               updateGodCampPanel("Recruit",param1);
               break;
            case 6:
            case 7:
            case 8:
               updateGodCampPanel("MainView",param1);
               break;
            case 9:
               updateGodCampPanel("SetIcon",param1);
               updateGodCampPanel("MainView",param1);
               break;
            case 10:
            case 11:
            case 12:
               updateGodCampPanel("Search",param1);
         }
      }
      
      private function checkCreateRes(param1:int) : Boolean
      {
         var _loc2_:int = 12191;
         if(param1 == 0)
         {
            return MoneyControl.getInstance().copper >= 100000;
         }
         if(param1 == 1)
         {
            return GameData.g_goodsList.getCountByItemId(_loc2_) > 0;
         }
         return false;
      }
      
      public function createGodCamp(param1:Array) : void
      {
         var _createWay:int;
         var fnCallback:Function;
         var failCallback:Function;
         var _paramArr:Array = param1;
         var _campName:String = (_paramArr[0] as CommonInputText).getContentStr();
         if((_paramArr[1] as CommonCheckBoxGroup).getSelectedCheckBoxIndex().length <= 0)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("请选择使用铜币还是神军营卡进行创建");
            return;
         }
         _createWay = int((_paramArr[1] as CommonCheckBoxGroup).getSelectedCheckBoxIndex()[0]);
         fnCallback = function():void
         {
            var _str:String;
            var _prompt:PromptMsgCanCallBack;
            var realCreate:*;
            if(StringUtil.getMaskWord().IsKeyWord(_campName))
            {
               (_paramArr[0] as CommonInputText).setText(StringUtil.getMaskWord().KeyWord(_campName));
               PromptControl.getInstance().autoDestroyTextAtMousePosition("创建的名字含有敏感词");
               return;
            }
            if(_campName == "")
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("请输入神军营名字");
               return;
            }
            if(checkCreateRes(_createWay))
            {
               realCreate = function():void
               {
                  GodCampControl.getInstance().requestCreate(_campName,_createWay);
               };
               _str = "即将创建神军营: " + _campName;
               _prompt = new PromptMsgCanCallBack(_str,"系统提示",4);
               _prompt.yesLabel = "确认";
               _prompt.noLabel = "取消";
               _prompt.yesCallBack = realCreate;
               PromptWindowControl.getInstance().prompt(_prompt);
            }
            else
            {
               switch(_createWay)
               {
                  case 0:
                     PromptControl.getInstance().autoDestroyTextAtMousePosition("铜币不足");
                     break;
                  case 1:
                     PromptControl.getInstance().autoDestroyTextAtMousePosition("你没有神军营卡");
               }
            }
         };
         failCallback = function():void
         {
         };
         RickSociatyNameRequest.checkName(_campName,fnCallback,failCallback,true,true);
      }
      
      public function quit() : void
      {
         var realQuit:* = function():void
         {
            GodCampSend.request_quit_barracks();
         };
         var _str:String = "退出后你的贡献值将清零,是否退出";
         var _prompt:PromptMsgCanCallBack = new PromptMsgCanCallBack(_str,"警告",4);
         _prompt.yesLabel = "确认";
         _prompt.noLabel = "取消";
         _prompt.yesCallBack = realQuit;
         PromptWindowControl.getInstance().prompt(_prompt);
      }
      
      public function requestSearch(param1:String) : void
      {
         GodCampSend.request_search_barracks(param1);
         DelayManage.getInstance().doDelay(30000,showBtn);
      }
      
      private function showBtn() : void
      {
      }
      
      public function requestRemote() : void
      {
         GodCampSend.requestBarracksRemote();
      }
      
      public function closeAllPanel() : void
      {
         KingdomModule.getInstance().update(8);
         getGodCampPanel("MainView").hide();
         UnitedNationsModule.getInstance().closePanel();
      }
      
      public function requestDismiss() : void
      {
         var _sec:int;
         var _strTime:String;
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var realDismiss:* = function():void
         {
            GodCampSend.request_dismiss_barracks();
         };
         if(godCampFuncData.dismissTime != 0)
         {
            _sec = godCampFuncData.dismissTime - DateManage.getInstance().getTime().getTime() / 1000;
            _strTime = CommonUtils.getChangeTimeFormat(_sec,2);
            PromptControl.getInstance().autoDestroyTextAtMousePosition("距离军营正式解散还有" + _strTime);
            return;
         }
         _str = "解散后所有成员将会被遣返，仓库资源清空\n你确定要这么做？";
         _prompt = new PromptMsgCanCallBack(_str,"警告",4);
         _prompt.yesLabel = "确认";
         _prompt.noLabel = "取消";
         _prompt.yesCallBack = realDismiss;
         _prompt.tipContent = "确定解散后会有三天的缓冲时间";
         PromptWindowControl.getInstance().prompt(_prompt);
      }
      
      public function refreshMission() : void
      {
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var realRefresh:* = function():void
         {
            GodCampSend.request_refresh_barracks_mission();
         };
         if(godCampFuncData.getRes(36) < 3)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("神军石不足");
            return;
         }
         _str = "是否消耗军营仓库中的3个神军石刷新任务";
         _prompt = new PromptMsgCanCallBack(_str,"系统提示",4);
         _prompt.yesLabel = "确认";
         _prompt.noLabel = "取消";
         _prompt.tipContent = "请注意：军营内的成员的任务将会被重置";
         _prompt.yesCallBack = realRefresh;
         PromptWindowControl.getInstance().prompt(_prompt);
      }
      
      public function requestMissionReward(param1:int) : void
      {
         var _loc2_:GodCampMissionData = null;
         var _loc3_:PackRewardConfigDataItem = null;
         var _loc4_:int = int(godCampFuncData.missionList[param1 - 1]);
         if(godCampFuncData.missionDataDic[_loc4_])
         {
            _loc2_ = godCampFuncData.missionDataDic[_loc4_];
            _loc3_ = PackRewardConfigData.getInstance().getItem(_loc2_.rewardId);
            if(_loc3_ == null)
            {
               m_rewardTip = "奖励";
            }
            else
            {
               m_rewardTip = _loc3_.rawList[0].name + "x" + _loc3_.rawList[0].curHeapNum;
            }
         }
         GodCampSend.request_get_barracks_mission_reward(param1);
      }
      
      public function alterPosPanel(param1:PlayerData) : void
      {
         var _loc2_:String = null;
         var _loc3_:GodCampMemberData = godCampFuncData.getMemberData(param1.id);
         var _loc4_:int = DateManage.getInstance().getTime().time / 1000;
         if(_loc4_ - _loc3_.memberTypeChangeTime < 86400)
         {
            _loc2_ = CommonUtils.getChangeTimeFormat(_loc3_.memberTypeChangeTime + 86400 - _loc4_,2);
            PromptControl.getInstance().autoDestroyTextAtMousePosition("请等待冷却" + _loc2_);
         }
         else
         {
            (getGodCampPanel("Position") as GodCampChangePosPanel).role = param1;
            (getGodCampPanel("Position") as GodCampChangePosPanel).show();
         }
      }
      
      public function alterPos(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc3_:PlayerData = param1[0];
         var _loc2_:CommonCheckBoxGroup = param1[1];
         if(_loc2_.getSelectedCheckBoxIndex().length <= 0)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("请选择要设置的职位");
            return;
         }
         _loc4_ = _loc2_.getSelectedCheckBoxIndex()[0] + 1;
         if(_loc4_ == 1)
         {
            transferCamp(_loc3_);
         }
         else
         {
            GodCampSend.request_barracks_change_member_type(_loc3_.id,_loc4_);
         }
      }
      
      public function transferCamp(param1:PlayerData) : void
      {
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var realRename:*;
         var _role:PlayerData = param1;
         var _homeData:HomeBuildingData = KingdomDataControl.getInstance().getBuildingData_type_pid(1,_role.id) as HomeBuildingData;
         if(_homeData.level < godCampFuncData.level)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("该小武将的主城等级低于军营等级，无法转让");
         }
         else
         {
            realRename = function():void
            {
               GodCampSend.request_transfer_barracks(_role.id);
            };
            _str = "转让【军营长】之后，你将会变成普通成员，是否继续？";
            _prompt = new PromptMsgCanCallBack(_str,"系统提示",4);
            _prompt.yesLabel = "确认";
            _prompt.noLabel = "取消";
            _prompt.yesCallBack = realRename;
            PromptWindowControl.getInstance().prompt(_prompt);
         }
      }
      
      public function requestBlessCharge(param1:int) : void
      {
         if(GameData.me.nowExp < 100)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("充能需要100能量，你的能量不足");
         }
         else
         {
            GodCampSend.request_barracks_bless(param1);
         }
      }
      
      private function requestBlessLevel(param1:int) : void
      {
         if(GodCampBlessDataControl.getInstance().checkCanLevelUp(param1))
         {
            GodCampSend.request_upgrade_barracks_blessing(param1);
         }
         else
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("军营仓库资源不足");
         }
      }
      
      public function openLevelUpPanel(param1:int = 0) : void
      {
         m_levelUpType = param1;
         GodCampControl.getInstance().openGodCampPanel("Levelup");
      }
      
      public function getLevelUpCostArr(param1:int = 0) : Array
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc7_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:Array = [];
         if(param1 == 0)
         {
            _loc2_ = godCampFuncData.level;
            _loc3_ = _loc2_ + 1 > 25 ? 25 : _loc2_ + 1;
            _loc4_ = KingdomDataControl.getInstance().getLevelUpCostByBuildingAndLevel(8,_loc3_);
            _loc7_ = [33,34,36];
            _loc5_ = 0;
            while(_loc5_ < _loc7_.length)
            {
               _loc6_.push({
                  "resId":_loc7_[_loc5_],
                  "resNum":_loc4_[_loc7_[_loc5_]]
               });
               _loc5_++;
            }
         }
         else
         {
            _loc6_ = GodCampBlessDataControl.getInstance().getLevelUpCost(param1);
         }
         return _loc6_;
      }
      
      public function requestBlessPray(param1:int) : void
      {
         if(GameData.me.nowExp < 500)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("充能需要500能量，你的能量不足");
         }
         else
         {
            GodCampSend.request_bless_pray(param1);
         }
      }
      
      public function getIconBmp(param1:int, param2:int) : ResetBitmap
      {
         var _loc3_:String = null;
         switch(param1 - 1)
         {
            case 0:
               _loc3_ = "GodCamp_Icon_Beijing";
               break;
            case 1:
               _loc3_ = "GodCamp_Icon_Bianjie";
               break;
            case 2:
               _loc3_ = "GodCamp_Icon_Xiangzheng";
               break;
            case 3:
               _loc3_ = "GodCamp_Icon_Zimu";
               break;
            default:
               return null;
         }
         _loc3_ += param2;
         return new ResetBitmap(_loc3_);
      }
      
      public function requestSetIcon(param1:Array) : void
      {
         var _loc2_:GodCampIconHolder = param1[0] as GodCampIconHolder;
         if(_loc2_.checkCanSave())
         {
            GodCampSend.request_set_barracks_icon(_loc2_.resetBmpIndexDic);
         }
         else
         {
            (GodCampControl.getInstance().getGodCampPanel("BuyIcon") as GodCampBuyPanel).iconArr = _loc2_.resetBmpIndexDic;
            GodCampControl.getInstance().openGodCampPanel("BuyIcon");
         }
      }
      
      public function requestBuyAndUseIcon(param1:Array) : void
      {
         var _dataItem:GodCampIconConfigDataItem;
         var _iconArr:Array = param1;
         var requestSaveIcon:* = function():void
         {
            GodCampSend.request_set_barracks_icon(_iconArr);
         };
         var k:int = 1;
         while(k <= 4)
         {
            _dataItem = GodCampIconConfigData.getInstance().getItem(_iconArr[k]);
            if(_dataItem && GodCampControl.getInstance().myGodCampIconData.checkCanUse(_dataItem) != 0)
            {
               GodCampSend.request_buy_barracks_icon(_dataItem.id);
            }
            k = k + 1;
         }
         DelayManage.getInstance().doDelay(200,requestSaveIcon);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         m_deltaTime += param1;
         frameCount = frameCount + 1;
         frameTime += 33;
         if(frameTime >= 1000 || !needWait)
         {
            frameTime = 0;
            if(m_godCampPanel && m_godCampPanel.isPopUp)
            {
               m_godCampPanel.refreshImpeachList();
            }
         }
      }
      
      public function destroy() : void
      {
      }
   }
}

