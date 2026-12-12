package ui.social
{
   import control.ui.SocialControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import ui.masterApprentice.MasterApprenticePanel;
   import ui.masterApprentice.MasterApprenticeSend;
   import uiComponent.button.F_button;
   
   public final class SocialMainPanel extends CommonWindow
   {
      
      private var m_bg:MovieClip;
      
      private var m_vecTabBtn:Vector.<F_button>;
      
      private var m_tabIndex:int = 0;
      
      private var m_mcBg:MovieClip;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_btnRelation:SimpleButton;
      
      private var m_friendPanel:FriendPanel;
      
      private var m_masterApprentice:MasterApprenticePanel;
      
      public function SocialMainPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initUI();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "Friend_Res";
         mainViewClass = "SJ_FriendPanel";
         hasMask = false;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
      
      protected function initUI() : void
      {
         var _loc1_:int = 0;
         m_bg = m_mainView;
         m_mainView.x = -598;
         m_mainView.y = 10;
         m_mcBg = m_mainView["fla_mcPanelBg"];
         m_mcBg.gotoAndStop(1);
         m_btnHelp = m_mainView["fla_btnHelp"] as SimpleButton;
         m_btnHelp.addEventListener("click",helpClick);
         m_btnRelation = m_mainView["fla_btnRelation"] as SimpleButton;
         m_btnRelation.addEventListener("click",relationClick);
         m_vecTabBtn = new Vector.<F_button>();
         _loc1_ = 1;
         while(_loc1_ < 3)
         {
            m_vecTabBtn.push(new F_button(m_mainView["fla_btnTab" + _loc1_]));
            m_vecTabBtn[_loc1_ - 1].index = _loc1_;
            m_vecTabBtn[_loc1_ - 1].addEventListener("click",OnBtnTabClicked);
            _loc1_++;
         }
         m_friendPanel = new FriendPanel(m_bg["fla_mcFriend"]);
         m_masterApprentice = new MasterApprenticePanel(m_bg["fla_mcMasterApprentice"]);
         m_masterApprentice.visible = false;
         switchTab(1);
      }
      
      private function relationClick(param1:MouseEvent) : void
      {
         SocialControl.getInstance().openRelationPanel(GameData.me.id);
      }
      
      private function helpClick(param1:MouseEvent) : void
      {
         SocialControl.getInstance().openDescPanel(this.m_tabIndex);
      }
      
      private function OnBtnTabClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         if(this.m_tabIndex != _loc2_.index)
         {
            switchTab(_loc2_.index);
         }
      }
      
      public function switchTab(param1:int) : void
      {
         if(this.m_mainView)
         {
            for each(var _loc2_:F_button in m_vecTabBtn)
            {
               _loc2_.selected = false;
            }
            if(this.m_tabIndex != param1)
            {
               this.m_tabIndex = param1;
               m_mcBg.gotoAndStop(this.m_tabIndex);
            }
            m_vecTabBtn[this.m_tabIndex - 1].selected = true;
            this.refreshView();
         }
      }
      
      public function refreshView() : void
      {
         this.m_friendPanel.visible = this.m_tabIndex == 1;
         this.m_masterApprentice.visible = this.m_tabIndex == 2;
         switch(this.m_tabIndex - 1)
         {
            case 0:
               this.m_friendPanel.updatePanel();
               break;
            case 1:
               sendRequest();
         }
      }
      
      public function checkNeedSendRequest() : void
      {
         if(this.m_tabIndex == 2)
         {
            sendRequest();
         }
      }
      
      public function sendRequest() : void
      {
         MasterApprenticeSend.requestMasterApprenticeData();
         MasterApprenticeSend.sendGetRewardDataState();
         MasterApprenticeSend.requestGetTaskList();
      }
      
      public function updateMasterApprenticeInfo() : void
      {
         if(this.m_masterApprentice)
         {
            this.m_masterApprentice.updateInfo();
         }
      }
      
      public function updateRewardState() : void
      {
         this.m_masterApprentice.updateRewardState();
      }
      
      public function updateTasklist() : void
      {
         this.m_masterApprentice.updateTasklist();
      }
      
      public function updateChat() : void
      {
         this.m_friendPanel.updateChat();
      }
      
      public function refreshRelationRewardRed() : void
      {
         this.m_friendPanel.checkRewardRed();
      }
      
      public function updateApplyRed() : void
      {
         this.m_friendPanel.checkFriendApplyRed();
      }
      
      override protected function measure() : void
      {
         super.measure();
         measuredHeight = 466;
         measuredWidth = 255;
      }
      
      override public function show() : void
      {
         super.show();
         switchTab(1);
      }
      
      override public function hide() : void
      {
         super.hide();
      }
   }
}

