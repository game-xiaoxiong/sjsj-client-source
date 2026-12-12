package control.ui
{
   import cfg.Global;
   import control.TweenControl;
   import control.prompt.PromptWindowControl;
   import data.ButtonLogCfg;
   import data.GameData;
   import data.IroleData;
   import data.PlayerData;
   import data.friendData.FriendRoleData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.utils.getTimer;
   import module.ModuleWithProgressBar;
   import net.protocol.chat.Send;
   import ui.PopUpControl;
   import ui.masterApprentice.MasterApprenticeControl;
   import ui.masterApprentice.MasterApprenticeSend;
   import ui.messageWindow.icon.AddFriendMessageIcon;
   import ui.options.OptionsControl;
   import ui.prompt.PromptControl;
   import ui.roleFind.PanelRoleFind;
   import ui.social.EditFriendNotesPanel;
   import ui.social.FriendApplyListPanel;
   import ui.social.GotAddFriendReqMsgBoxImp;
   import ui.social.PanelBla;
   import ui.social.PanelInv;
   import ui.social.SocialDescPanel;
   import ui.social.SocialMainPanel;
   import ui.social.relation.BatchGiveGiftPanel;
   import ui.social.relation.FriendRelationApplyPanel;
   import ui.social.relation.FriendRelationRewardPanel;
   import ui.social.relation.GiveGiftPanel;
   import ui.social.relation.RelationData;
   import ui.social.relation.SocialRelationPanel;
   import utils.HashMap;
   
   public final class SocialControl extends ModuleWithProgressBar
   {
      
      private static var m_instance:SocialControl;
      
      public static var REQUEST_COOL_DOWN:int = 300;
      
      private var m_socialPanel:SocialMainPanel;
      
      private var m_roleFindPanel:PanelRoleFind;
      
      private var m_inv:PanelInv;
      
      private var m_blaPanel:PanelBla;
      
      private var m_blackPanel:PanelBla;
      
      private var m_addFriendIcon:AddFriendMessageIcon;
      
      private var m_newRequest:Boolean = false;
      
      private var m_adds:HashMap;
      
      public var totalFriendCount:int;
      
      public var relationApplyList:Array = [];
      
      public var relationRewardData:Array = [];
      
      public var relationRewarCFG:Array;
      
      private var m_lastGetTime:int = -REQUEST_COOL_DOWN;
      
      private var m_hasGet:Boolean;
      
      private var m_editPanel:EditFriendNotesPanel;
      
      private var m_giveGiftPanel:GiveGiftPanel;
      
      private var m_batchGivePanel:BatchGiveGiftPanel;
      
      private var m_applyPanel:FriendApplyListPanel;
      
      public var relationData:RelationData = new RelationData();
      
      private var m_relationPanel:SocialRelationPanel;
      
      private var m_applyRelationPanel:FriendRelationApplyPanel;
      
      private var m_descPanel:SocialDescPanel;
      
      private var m_relationRewardPanel:FriendRelationRewardPanel;
      
      public function SocialControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例出错");
         }
         this.m_adds = new HashMap();
      }
      
      public static function getInstance() : SocialControl
      {
         if(m_instance == null)
         {
            m_instance = new SocialControl();
         }
         return m_instance;
      }
      
      public static function tryToAddAFriend(param1:PlayerData) : void
      {
         if(!param1)
         {
            return;
         }
         if(param1.id == GameData.g_id)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("你不能添加自己为好友");
         }
         else if(GameData.g_friendList.getValue(param1.name))
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("对方已经在你的好友列表里");
         }
         else
         {
            Send.findFriendByName(param1.name);
         }
      }
      
      override public function init() : void
      {
         super.init();
         m_barType = 2;
         loadSwf("GPIntroduce_AddFriend",false);
         loadSwf("Friend_Res");
      }
      
      private function getFriendList() : void
      {
         var _loc1_:int = getTimer() / 1000;
         if(_loc1_ - m_lastGetTime > REQUEST_COOL_DOWN)
         {
            m_lastGetTime = _loc1_;
            Send.readyFriendList(0);
         }
      }
      
      public function set hasGet(param1:Boolean) : void
      {
         m_hasGet = true;
      }
      
      public function requestAllData() : void
      {
         if(!m_hasGet)
         {
            Send.readyFriendList(0);
            Send.readyBlacklist();
            Send.readyRecentlist();
            Send.readyReclist();
            Send.readyNewList();
         }
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         m_socialPanel = new SocialMainPanel();
         m_blackPanel = new PanelBla();
         if(m_isOpen)
         {
            openSocialPanel();
         }
      }
      
      public function openOrCloseSocialPanel() : void
      {
         if(m_isComplete == false)
         {
            openSocialPanel();
            return;
         }
         if(!this.m_socialPanel.isPopUp)
         {
            openSocialPanel();
         }
         else
         {
            closeSocialPanel();
         }
      }
      
      public function openSocialPanel() : void
      {
         this.getFriendList();
         MasterApprenticeControl.getInstance().initTaskCfg();
         MasterApprenticeSend.requestMasterApprenticeData();
         MasterApprenticeSend.requestGetRelationApplyList();
         m_isOpen = true;
         if(m_isComplete == false)
         {
            if(m_isLoading == false)
            {
               init();
            }
            return;
         }
         if(!this.m_socialPanel)
         {
            this.m_socialPanel = new SocialMainPanel();
         }
         if(!this.m_socialPanel.isPopUp)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.Friend]));
            m_socialPanel.show();
            m_socialPanel.move(665,14);
         }
      }
      
      public function closeSocialPanel() : void
      {
         m_isOpen = false;
         if(m_isComplete == false)
         {
            return;
         }
         if(this.m_socialPanel.isPopUp)
         {
            m_socialPanel.hide();
         }
      }
      
      public function updateChat() : void
      {
         if(!this.m_socialPanel)
         {
            return;
         }
         m_socialPanel.updateChat();
      }
      
      public function openOrCloseRoleFindPandel(param1:int) : void
      {
         if(this.m_roleFindPanel == null)
         {
            this.m_roleFindPanel = new PanelRoleFind();
            this.m_roleFindPanel.move(180,91);
         }
         if(!this.m_roleFindPanel.isPopUp)
         {
            m_roleFindPanel.show();
            m_roleFindPanel.openInit();
         }
         else
         {
            m_roleFindPanel.hide();
         }
      }
      
      public function openEditPanel(param1:int) : void
      {
         if(!m_editPanel)
         {
            m_editPanel = new EditFriendNotesPanel();
         }
         m_editPanel.m_friendId = param1;
         if(!m_editPanel.isPopUp)
         {
            m_editPanel.show();
         }
      }
      
      public function closeEditPanel() : void
      {
         if(m_editPanel && m_editPanel.isPopUp)
         {
            m_editPanel.hide();
         }
      }
      
      public function openGiveGiftPanel(param1:IroleData) : void
      {
         if(!this.m_giveGiftPanel)
         {
            this.m_giveGiftPanel = new GiveGiftPanel();
         }
         this.m_giveGiftPanel.roleData = param1;
         if(this.m_giveGiftPanel && !this.m_giveGiftPanel.isPopUp)
         {
            this.m_giveGiftPanel.show();
         }
      }
      
      public function openBatchGiveGiftPanel(param1:PropBaseData, param2:int) : void
      {
         if(!this.m_batchGivePanel)
         {
            this.m_batchGivePanel = new BatchGiveGiftPanel();
         }
         this.m_batchGivePanel.setData(param1,param2);
         if(this.m_batchGivePanel && !this.m_batchGivePanel.isPopUp)
         {
            this.m_batchGivePanel.show();
         }
      }
      
      public function openFriendApplyPanel() : void
      {
         if(!this.m_applyPanel)
         {
            this.m_applyPanel = new FriendApplyListPanel();
         }
         if(!this.m_applyPanel.isPopUp)
         {
            this.m_applyPanel.show();
         }
      }
      
      public function updateRelationApplyList(param1:Array) : void
      {
         if(this.m_applyPanel && this.m_applyPanel.isPopUp)
         {
            this.m_applyPanel.updateRelationApplyList(param1);
         }
      }
      
      public function updateMyApplyRelationList(param1:Array) : void
      {
         if(this.m_applyPanel && this.m_applyPanel.isPopUp)
         {
            this.m_applyPanel.updateApplyList(param1);
         }
      }
      
      public function openOrCloseInvPandel(param1:int) : void
      {
         if(this.m_inv == null)
         {
            this.m_inv = new PanelInv();
            this.m_inv.move(180,91);
         }
         if(!this.m_inv.isPopUp)
         {
            m_inv.openInit();
            PopUpControl.addPopUp(this.m_inv);
         }
         else
         {
            PopUpControl.removePopUp(this.m_inv);
         }
      }
      
      public function openOrCloseBlaPandel() : void
      {
         if(this.m_blackPanel == null)
         {
            this.m_blackPanel = new PanelBla();
         }
         if(!this.m_blackPanel.isPopUp)
         {
            m_blackPanel.show();
            m_blackPanel.openInit();
         }
         else
         {
            m_blackPanel.hide();
         }
      }
      
      public function updateDMsclosedMenu(param1:Array) : void
      {
         if(this.m_blackPanel)
         {
            this.m_blackPanel.updateDMsclosedMenu(param1);
         }
      }
      
      public function openRelationPanel(param1:int) : void
      {
         if(!this.m_relationPanel)
         {
            this.m_relationPanel = new SocialRelationPanel();
         }
         MasterApprenticeSend.sendGetRelationData(param1);
      }
      
      public function updateRelationPanel() : void
      {
         if(this.m_applyRelationPanel && this.m_applyRelationPanel.isPopUp)
         {
            this.m_applyRelationPanel.update();
         }
         else if(this.m_relationPanel && !this.m_relationPanel.isPopUp)
         {
            this.m_relationPanel.show();
         }
      }
      
      public function updatePriorShowMark() : void
      {
         if(this.m_relationPanel && this.m_relationPanel.isPopUp)
         {
            this.m_relationPanel.updatePriorShowMark();
         }
      }
      
      public function openApplyRelationPanel(param1:IroleData) : void
      {
         if(!this.m_applyRelationPanel)
         {
            this.m_applyRelationPanel = new FriendRelationApplyPanel();
         }
         m_applyRelationPanel.roleData = param1;
         if(this.m_applyRelationPanel && !this.m_applyRelationPanel.isPopUp)
         {
            this.m_applyRelationPanel.show();
         }
         MasterApprenticeSend.sendGetRelationData(GameData.me.id);
      }
      
      public function closeApplyRelationPanel() : void
      {
         if(this.m_applyRelationPanel && this.m_applyRelationPanel.isPopUp)
         {
            this.m_applyRelationPanel.hide();
         }
      }
      
      public function openDescPanel(param1:int) : void
      {
         if(!this.m_descPanel)
         {
            this.m_descPanel = new SocialDescPanel();
         }
         if(!this.m_descPanel.isPopUp)
         {
            this.m_descPanel.channel = param1;
            this.m_descPanel.show();
         }
      }
      
      public function updateApplyRed() : void
      {
         if(this.m_socialPanel && this.m_socialPanel.isPopUp)
         {
            this.m_socialPanel.updateApplyRed();
         }
      }
      
      public function openRelationRewardPanel() : void
      {
         if(!this.m_relationRewardPanel)
         {
            this.m_relationRewardPanel = new FriendRelationRewardPanel();
         }
         if(!this.m_relationRewardPanel.isPopUp)
         {
            this.m_relationRewardPanel.show();
         }
      }
      
      public function updateRelationRewardRed() : void
      {
         if(this.m_socialPanel && this.m_socialPanel.isPopUp)
         {
            this.m_socialPanel.refreshRelationRewardRed();
         }
      }
      
      public function checkRelationRewardRed() : Boolean
      {
         var _loc5_:Object = null;
         var _loc3_:Object = null;
         var _loc1_:Object = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         if(!relationRewarCFG)
         {
            relationRewarCFG = [];
            _loc3_ = Global.g_ResourcesManager.getResXMLObject("propRelationshipReward");
            for each(_loc5_ in _loc3_)
            {
               if(_loc5_ && !(_loc5_ is String))
               {
                  relationRewarCFG.push(_loc5_);
               }
            }
         }
         _loc4_ = 0;
         while(_loc4_ < this.relationRewarCFG.length)
         {
            _loc1_ = this.relationRewarCFG[_loc4_];
            _loc2_ = int(_loc1_["Id"]);
            if(!relationRewardData[_loc2_] && checkRewardCanGet(_loc1_))
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      public function checkRewardHasGet(param1:int) : Boolean
      {
         if(relationRewardData[param1])
         {
            return true;
         }
         return false;
      }
      
      public function checkRewardCanGet(param1:Object) : Boolean
      {
         var _loc5_:FriendRoleData = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = int(param1["Type"]);
         var _loc8_:int = int(param1["Level"]);
         var _loc4_:int = int(param1["Num"]);
         var _loc2_:Array = GameData.g_friendList.values();
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc5_ = _loc2_[_loc7_];
            if(_loc5_.relation == _loc3_ && _loc5_.relationLv >= _loc8_)
            {
               _loc6_++;
            }
            if(_loc6_ >= _loc4_)
            {
               return true;
            }
            _loc7_++;
         }
         return false;
      }
      
      public function getRelationRewardList() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:Array = this.relationRewarCFG;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            _obj = _loc1_[_loc2_];
            _rewardId = int(_obj["Id"]);
            _obj.status = 1;
            if(relationRewardData[_rewardId])
            {
               _obj.status = 0;
            }
            else if(checkRewardCanGet(_obj))
            {
               _obj.status = 2;
            }
            _loc2_++;
         }
         _loc1_.sort(compareReward);
         return _loc1_;
      }
      
      private function compareReward(param1:Object, param2:Object) : int
      {
         if(param1.status == param2.status)
         {
            return int(param1["Id"]) - int(param2["Id"]);
         }
         return param2.status - param1.status;
      }
      
      public function updatePlayerList(param1:FriendRoleData) : void
      {
         if(this.m_roleFindPanel)
         {
            this.m_roleFindPanel.update_list(param1);
         }
         OptionsControl.getInstance().addFriendHandler(param1.name,param1.id);
      }
      
      public function receiveAddFriendReq(param1:int, param2:String) : void
      {
         var _loc3_:Array = [];
         if(this.m_adds.containsKey(param2))
         {
            _loc3_ = this.m_adds.getValue(param2) as Array;
         }
         else
         {
            _loc3_ = [0,param2];
            this.m_adds.put(param2,_loc3_);
         }
         _loc3_.push(param2);
         _loc3_.push(param1);
         this.m_newRequest = true;
         this.refreshAddFriendIcon();
      }
      
      private function refreshAddFriendIcon() : void
      {
         if(this.m_adds && this.m_adds.size() > 0)
         {
            if(!this.m_addFriendIcon)
            {
               this.m_addFriendIcon = new AddFriendMessageIcon();
               this.m_addFriendIcon.x = 0 + 564;
               this.m_addFriendIcon.y = 169.5;
               Global.g_SceneManager.addChildToScene(this.m_addFriendIcon,8);
            }
            this.m_addFriendIcon.updateData(this.m_adds);
            if(this.m_newRequest)
            {
               TweenControl.getInstance().addTween(this.m_addFriendIcon);
               this.m_newRequest = false;
            }
         }
         else if(this.m_addFriendIcon)
         {
            this.m_addFriendIcon.updateData(this.m_adds);
            Global.g_Stage.focus = null;
            Global.g_SceneManager.removeChildFromScene(this.m_addFriendIcon,8);
            this.m_addFriendIcon = null;
         }
      }
      
      public function closeWin(param1:String) : void
      {
         this.m_adds.remove(param1);
         this.refreshAddFriendIcon();
      }
      
      public function openAddFriendMessageWindow(param1:String) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc2_:String = null;
         var _loc6_:GotAddFriendReqMsgBoxImp = null;
         var _loc3_:String = param1;
         if(this.m_adds.containsKey(_loc3_))
         {
            _loc5_ = this.m_adds.getValue(_loc3_) as Array;
            if(_loc5_)
            {
               _loc2_ = _loc5_[2] as String;
               _loc4_ = _loc5_[3] as int;
               if(PromptWindowControl.getInstance().isLock())
               {
                  return;
               }
               _loc6_ = new GotAddFriendReqMsgBoxImp();
               _loc6_.fromPlayerId = _loc4_;
               _loc6_.fromPlayerName = _loc2_;
               PromptWindowControl.getInstance().prompt(_loc6_);
            }
            this.m_adds.remove(_loc3_);
         }
         this.refreshAddFriendIcon();
      }
      
      public function refreshPlayerList() : void
      {
         if(this.m_roleFindPanel)
         {
            this.m_roleFindPanel.refreshList();
         }
      }
      
      public function checkIsFriend(param1:PlayerData) : Boolean
      {
         if(GameData.g_friendList.getValue(param1.name))
         {
            return true;
         }
         return false;
      }
      
      public function updateMasterApprenticeInfo() : void
      {
         if(this.m_socialPanel && this.m_socialPanel.isPopUp)
         {
            this.m_socialPanel.updateMasterApprenticeInfo();
         }
      }
      
      public function updateRewardState() : void
      {
         if(this.m_socialPanel && this.m_socialPanel.isPopUp)
         {
            this.m_socialPanel.updateRewardState();
         }
      }
      
      public function updateTasklist() : void
      {
         if(this.m_socialPanel && this.m_socialPanel.isPopUp)
         {
            this.m_socialPanel.updateTasklist();
         }
      }
      
      public function refreshMasterApprentice() : void
      {
         if(this.m_socialPanel && this.m_socialPanel.isPopUp)
         {
            this.m_socialPanel.checkNeedSendRequest();
         }
      }
   }
}

