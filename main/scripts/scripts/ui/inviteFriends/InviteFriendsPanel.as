package ui.inviteFriends
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class InviteFriendsPanel extends CommonWindow
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_invite:InvitePanel;
      
      private var m_flyback:FlyBackTaskPanel;
      
      private var m_chargeReward:InviteChargePanel;
      
      private var m_btnGo:F_button;
      
      private var m_redPoints:MovieClip;
      
      private var m_redPoints1:MovieClip;
      
      public function InviteFriendsPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = 30;
         m_mainView.y = 0;
         m_redPoints = m_mainView["fla_mcRedPoints"];
         m_redPoints1 = m_mainView["fla_mcRedPoints1"];
         m_invite = new InvitePanel(m_mainView["fla_mc1"] as MovieClip);
         m_flyback = new FlyBackTaskPanel(m_mainView["fla_mc2"] as MovieClip);
         m_chargeReward = new InviteChargePanel(m_mainView["fla_mc3"] as MovieClip);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage3"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "InviteFriends_RES";
         mainViewClass = "SJ_InviteFriends_Main";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         upCurrent();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         upCurrent();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.upCurrent();
      }
      
      public function upCurrent() : void
      {
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_invite.isHidePanel(true);
               m_flyback.visible = false;
               m_chargeReward.visible = false;
               m_invite.updateReward();
               break;
            case 1:
               m_invite.isHidePanel(false);
               m_flyback.visible = true;
               m_chargeReward.visible = false;
               m_flyback.update();
               break;
            case 2:
               m_invite.isHidePanel(false);
               m_flyback.visible = false;
               m_chargeReward.visible = true;
               m_chargeReward.update();
         }
         m_redPoints.visible = InviteFriendsControl.getInstance().allRedPoints > 0;
         m_redPoints1.visible = InviteFriendsControl.getInstance().chargeRedPoint > 0;
      }
   }
}

