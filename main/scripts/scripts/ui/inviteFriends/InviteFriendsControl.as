package ui.inviteFriends
{
   import cfg.Global;
   import common.php_interface.JsUtil;
   import control.prompt.PromptWindowControl;
   import data.ButtonLogCfg;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.barracks.invite.BarracksInviteModule;
   import func.specialReward.SpecialRewardControl;
   import net.protocol.inviteFriends.Send;
   import ui.activity.PromptMsgCanCallBack;
   import utils.StringUtil;
   
   public class InviteFriendsControl
   {
      
      private static var m_instance:InviteFriendsControl;
      
      private var m_mainPanel:InviteFriendsPanel;
      
      private var m_mainUIBtn:SimpleButton;
      
      private var m_prom:PromptMsgCanCallBack;
      
      private var m_newPlayerReward:int;
      
      private var m_rewardArr:Array;
      
      public var flybackNum:int;
      
      public var isFlyback:Boolean;
      
      public var taskNum:int;
      
      public var totalCharge:int;
      
      public var flybackRewardList:Array = [];
      
      public var taskRewardList:Array = [];
      
      public var chargeList:Array = [];
      
      private var rewardTageList:Array = [];
      
      public var allRedPoints:int = 0;
      
      public var taskRedPoints:int = 0;
      
      public var chargeRedPoint:int = 0;
      
      public var rewardCfgList:Object;
      
      private var taskCfgList:Object;
      
      private var chargeCfgList:Object;
      
      public function InviteFriendsControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         initReward();
         initRewardCFG();
         initTaskCFG();
         initChargeCFG();
         this.getRewardCFG();
         Global.g_LocalEvents.addEventListener("NEW_CLOSE_PANEL",onClose);
      }
      
      public static function getInstance() : InviteFriendsControl
      {
         if(!m_instance)
         {
            m_instance = new InviteFriendsControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_mainPanel)
         {
            m_mainPanel = new InviteFriendsPanel();
         }
         if(!m_mainPanel.isPopUp)
         {
            m_mainPanel.show();
         }
         InviteFriendsSend.requestAllData();
      }
      
      public function updatePanel() : void
      {
         if(m_mainPanel)
         {
            m_mainPanel.upCurrent();
         }
      }
      
      public function closePanel() : void
      {
         if(m_mainPanel && m_mainPanel.isPopUp)
         {
            m_mainPanel.hide();
         }
      }
      
      public function onClose(param1:GameEvent) : void
      {
         closePanel();
      }
      
      private function onActivityBtnClick(param1:MouseEvent) : void
      {
         Send.getInitPanel();
         getInstance().openPanel();
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.InviteFriend]));
      }
      
      public function getInviteFriendsUIDID() : int
      {
         var _loc1_:Object = JsUtil.getUrlParamsUIDObject();
         if(_loc1_ && _loc1_.hasOwnProperty("uid") && !_loc1_.hasOwnProperty("username"))
         {
            return Encrypt.decryptNumber(int(_loc1_["uid"]));
         }
         return -1;
      }
      
      public function getInviteFriendsID() : int
      {
         var _loc1_:Object = JsUtil.getUrlParamsObject();
         if(_loc1_ && _loc1_.hasOwnProperty("uid") && !_loc1_.hasOwnProperty("username"))
         {
            return Encrypt.decryptNumber(int(_loc1_["uid"]));
         }
         return -1;
      }
      
      public function updateBtn() : void
      {
         BarracksInviteModule.getInstance().refresh(1);
         if(!m_mainPanel)
         {
            return;
         }
         m_mainPanel.upCurrent();
      }
      
      public function openTipPanel() : void
      {
         var _loc2_:String = "邀请大使提示";
         var _loc1_:String = "";
         var _loc3_:uint = 3;
         switch(InviteFriendsData.tipPanelType - 1)
         {
            case 0:
               _loc3_ = 2;
               _loc1_ = "\t亲爱的神将邀请大使，你所邀请的<font color=\'#0000FF\'>" + InviteFriendsData.newPlayerName + "</font>已经成功进入游戏，快与Ta打个招呼吧\n" + "<font color=\'#0000FF\'>温馨提示：你已成功邀请" + InviteFriendsData.inviteTotal + "位好友</font>";
               m_prom = new PromptMsgCanCallBack(_loc1_,_loc2_,_loc3_,null);
               m_prom.yesLabel = " 我知道了";
               m_prom.noLabel = "打开邀请面板";
               m_prom.noCallBack = openPanel;
         }
         PromptWindowControl.getInstance().prompt(m_prom);
      }
      
      public function getNewPlayer() : void
      {
         Send.getNewPlayerReward(m_newPlayerReward);
      }
      
      public function isOpenPane() : Boolean
      {
         if(m_mainPanel && m_mainPanel.isPopUp)
         {
            return true;
         }
         return false;
      }
      
      public function sortTask() : void
      {
         this.taskRewardList.sort(compareTask);
      }
      
      private function compareTask(param1:Array, param2:Array) : int
      {
         var _loc6_:Object = null;
         var _loc3_:Object = null;
         var _loc5_:int = checkStarTaskStatus(param1);
         var _loc4_:int = checkStarTaskStatus(param2);
         if(_loc5_ == _loc4_)
         {
            _loc6_ = getTaskCFG(param1[0]);
            _loc3_ = getTaskCFG(param2[0]);
            return int(_loc6_["SN"]) - int(_loc3_["SN"]);
         }
         return _loc4_ - _loc5_;
      }
      
      public function checkStarTaskStatus(param1:Array) : int
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 1;
         if(param1[2] == 1)
         {
            _loc4_ = 0;
         }
         else
         {
            _loc2_ = getTaskCFG(param1[0]);
            _loc3_ = int(_loc2_["Progress"]);
            if(param1[1] >= _loc3_)
            {
               _loc4_ = 2;
            }
         }
         return _loc4_;
      }
      
      public function updateInviteFriendsReadRedot() : void
      {
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc1_:Array = null;
         _loc9_ = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         var _loc3_:int = 0;
         var _loc12_:Array = taskRewardList;
         _loc9_ = 0;
         while(_loc9_ < _loc12_.length)
         {
            switch(this.checkStarTaskStatus(_loc12_[_loc9_]) - 2)
            {
               case 0:
                  _loc3_ += 1;
            }
            _loc9_++;
         }
         taskRedPoints = _loc3_;
         _loc4_ = 0;
         var _loc7_:Array = [];
         var _loc8_:Array = [];
         var _loc2_:int = 0;
         var _loc11_:int = 0;
         _loc10_ = 0;
         while(_loc10_ < flybackRewardList.length)
         {
            _loc7_.push(flybackRewardList[_loc10_][4]);
            _loc8_ = _loc7_[0];
            _loc2_ = int(flybackRewardList[_loc10_][2]);
            _loc1_ = [];
            if(_loc2_)
            {
               _loc9_ = 0;
               while(_loc9_ < 5)
               {
                  if(_loc2_ >= rewardTageList[_loc9_])
                  {
                     _loc1_.push(rewardTageList[_loc9_]);
                  }
                  _loc9_++;
               }
            }
            _loc4_ = _loc1_.length - _loc8_.length;
            _loc11_ += _loc4_;
            _loc7_ = [];
            _loc2_ = 0;
            _loc10_++;
         }
         _loc4_ = 0;
         _loc6_ = 0;
         while(_loc6_ < 6)
         {
            _loc5_ = this.getChargeCFG(_loc6_ + 1);
            if(this.totalCharge >= int(_loc5_["Charge"]))
            {
               _loc4_ += 1;
            }
            _loc6_++;
         }
         chargeRedPoint = _loc4_ -= this.chargeList.length;
         allRedPoints = _loc3_ + _loc11_;
         SpecialRewardControl.getInstance().updateCount(106,allRedPoints + _loc4_);
      }
      
      public function initReward() : Array
      {
         var _loc8_:XML = null;
         var _loc5_:XMLList = null;
         var _loc4_:XML = null;
         var _loc2_:Array = null;
         var _loc1_:Array = null;
         var _loc9_:Array = null;
         var _loc3_:Array = null;
         var _loc6_:Array = null;
         var _loc7_:Array = null;
         if(!m_rewardArr)
         {
            _loc8_ = Global.g_ResourcesManager.getResXML("propInvite");
            _loc5_ = _loc8_..item;
            _loc2_ = [];
            for each(_loc4_ in _loc5_)
            {
               _loc1_ = [];
               _loc9_ = StringUtil.extractStringToArray(_loc4_.@ToItemList,";");
               _loc3_ = StringUtil.extractStringToNumberInArray(_loc4_.@FriendCount);
               _loc6_ = StringUtil.extractStringToArray(_loc9_[0]);
               _loc7_ = StringUtil.extractStringToArray(_loc9_[1]);
               _loc1_.push(_loc3_);
               _loc1_.push(_loc6_);
               _loc1_.push(_loc7_);
               _loc2_.push(_loc1_);
            }
            m_rewardArr = _loc2_;
         }
         return m_rewardArr;
      }
      
      private function initRewardCFG() : void
      {
         rewardCfgList = Global.g_ResourcesManager.getResXMLObject("propReturnInvites");
      }
      
      private function initTaskCFG() : void
      {
         taskCfgList = Global.g_ResourcesManager.getResXMLObject("propReturnInvitesTask");
      }
      
      public function getTaskCFG(param1:int) : Object
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         for each(_loc2_ in taskCfgList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["SN"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      private function getRewardCFG() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:int = 0;
         _loc3_ = 1;
         while(_loc3_ <= 5)
         {
            _loc2_ = this.rewardCfgList[_loc3_];
            _loc1_ = int(_loc2_["Progress"]);
            this.rewardTageList.push(_loc1_);
            _loc3_++;
         }
      }
      
      private function initChargeCFG() : void
      {
         chargeCfgList = Global.g_ResourcesManager.getResXMLObject("propInviteCharge");
      }
      
      public function getChargeCFG(param1:int) : Object
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         for each(_loc2_ in chargeCfgList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
   }
}

