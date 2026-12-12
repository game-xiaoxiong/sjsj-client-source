package func.barracks.invite
{
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.system.System;
   import flash.text.TextField;
   import flash.utils.Timer;
   import func.barracks.godCamp.ui.GodCampBasePanel;
   import func.gradualOpen.GradualOpenModule;
   import func.mission.MissionModule;
   import ui.inviteFriends.Encrypt;
   import ui.inviteFriends.InviteFriendsData;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.text.F_playerName;
   import utils.DateManage;
   import wx.utils.StringUtil;
   
   public class BarracksInvitePanel extends GodCampBasePanel
   {
      
      private var m_mcTitle:MovieClip;
      
      private var m_textPlayerName:F_playerName;
      
      private var m_btnClose:F_button;
      
      private var m_mcPlayerVec:Vector.<BarracksInviteOnePlayerItem>;
      
      private var m_mcInviteFriendRewardVec:Vector.<BarracksInviteOneAmbassadorItem>;
      
      private var m_btnCopyWord:F_button;
      
      private var m_textInvitedFriend:F_label;
      
      private var m_btnRefreshList:F_button;
      
      private var m_textCoolDown:F_label;
      
      private var m_text:String = "";
      
      private var m_timer:Timer;
      
      public function BarracksInvitePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mcTitle = m_mainView["fla_mcTitle"] as MovieClip;
         m_textPlayerName = new F_playerName(m_mcTitle["fla_textPlayerName"]);
         m_textPlayerName.showFrame = true;
         m_mcPlayerVec = new Vector.<BarracksInviteOnePlayerItem>();
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_mcPlayerVec.push(new BarracksInviteOnePlayerItem(m_mainView["fla_mcPlayer" + (_loc1_ + 1)] as MovieClip,this,_loc1_ + 1));
            _loc1_++;
         }
         m_mcInviteFriendRewardVec = new Vector.<BarracksInviteOneAmbassadorItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_mcInviteFriendRewardVec.push(new BarracksInviteOneAmbassadorItem(m_mainView["fla_mcInviteFriendReward" + (_loc1_ + 1)] as MovieClip,_loc1_));
            _loc1_++;
         }
         m_textInvitedFriend = new F_label(m_mainView["fla_textInvitedFriend"] as TextField);
         m_btnRefreshList = new F_button(m_mainView["fla_btnRefreshList"] as SimpleButton);
         m_textCoolDown = new F_label(m_mainView["fla_textCoolDown"] as TextField);
         m_btnCopyWord = new F_button(m_mainView["fla_btnCopyWord"] as SimpleButton);
         m_btnCopyWord.visible = false;
         this.m_btnRefreshList.addEventListener("click",onRefreshList);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         this.moveable = false;
         hasMask = true;
         m_barType = 2;
         m_text = "世外桃源，冒险奏鸣！\\(^o^)/邀请你一起闯荡神州大陆，征战四方！马上跟我变身三国武将，http://sjsj.4399.com/#uid=" + Encrypt.encryptNumber(GameData.me.id);
         resourceName = "Barracks_Invite";
         mainViewClass = "Fla_Barracks_Invite_Mc";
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
         m_textPlayerName.update(GameData.me);
         switch(m_refreshType)
         {
            case 0:
               this.refreshList();
               this.refreshInvite();
               this.startTimer();
               break;
            case 1:
               this.refreshInvite();
               break;
            case 2:
               this.refreshList();
               break;
            case 3:
               this.startTimer();
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         MissionModule.getInstance().openOrCloseTaskList(false);
         GradualOpenModule.getInstance().setPreOpenVisible(false);
         invalidateDisplayList();
         refresh();
      }
      
      private function onClickCopy(param1:MouseEvent) : void
      {
      }
      
      public function refresh(param1:int = 0) : void
      {
         if(!m_loadCompleted || !this.isPopUp)
         {
            return;
         }
      }
      
      private function refreshList() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_mcPlayerVec[_loc1_].resetData(BarracksInviteDataControl.getInstance().getPlayerByIndex(_loc1_));
            _loc1_++;
         }
      }
      
      private function refreshInvite() : void
      {
         var _loc1_:int = 0;
         m_textInvitedFriend.text = InviteFriendsData.inviteTotal.toString();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_mcInviteFriendRewardVec[_loc1_].refresh();
            _loc1_++;
         }
      }
      
      private function startTimer() : void
      {
         var _loc1_:int = BarracksInviteDataControl.getInstance().nextRefreshDelay;
         if(_loc1_ > 0)
         {
            if(!m_timer)
            {
               m_timer = new Timer(1000);
               m_timer.addEventListener("timer",onTimer);
               m_timer.start();
            }
         }
         this.onTimer(null);
      }
      
      private function stopTimer() : void
      {
         if(m_timer)
         {
            m_timer.stop();
            m_timer.removeEventListener("timer",onTimer);
            m_timer = null;
         }
      }
      
      private function onTimer(param1:TimerEvent) : void
      {
         var _loc2_:int = BarracksInviteDataControl.getInstance().nextRefreshDelay;
         if(_loc2_ > 0)
         {
            this.m_textCoolDown.text = "冷却时间  " + StringUtil.formToTimeString(_loc2_);
            this.m_btnRefreshList.enabled = false;
         }
         else
         {
            this.m_textCoolDown.text = "冷却时间  00:00:00";
            this.stopTimer();
            this.m_btnRefreshList.enabled = true;
         }
      }
      
      private function onRefreshList(param1:MouseEvent) : void
      {
         var _loc2_:int = BarracksInviteDataControl.getInstance().nextRefreshDelay;
         if(_loc2_ <= 0)
         {
            BarracksInviteDataControl.getInstance().nextRefreshTime = DateManage.getInstance().getTime().getTime() / 1000 + 60;
            BarracksInviteModule.getInstance().requestPlayerList();
            BarracksInviteModule.getInstance().refresh(3);
         }
      }
   }
}

