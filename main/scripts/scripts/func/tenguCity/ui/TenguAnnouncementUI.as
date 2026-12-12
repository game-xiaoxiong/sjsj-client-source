package func.tenguCity.ui
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.tenguCity.TenguCityModule;
   import func.tenguCity.data.AchievementConfigData;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.button.F_buttonWithTip;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class TenguAnnouncementUI
   {
      
      private var m_txtAchievementAll:TextField;
      
      private var m_txtAchievementToday:TextField;
      
      private var m_txtDay:TextField;
      
      private var m_txtMessage:F_label;
      
      private var m_btnAward:F_buttonWithTip;
      
      private var m_content:MovieClip;
      
      private var m_days:int;
      
      private var m_achievementAll:int;
      
      private var m_achievementToday:int;
      
      private var m_message:String;
      
      private var m_mcEffect:MovieClip;
      
      private var m_mcOpenTime:MovieClip;
      
      private var m_mcPresentBox:MovieClip;
      
      public function TenguAnnouncementUI(param1:MovieClip)
      {
         var _loc2_:int = 0;
         super();
         m_content = param1;
         m_txtAchievementAll = m_content["fla_txtAchievementAll"];
         m_txtAchievementToday = m_content["fla_txtAchievementToday"];
         m_txtDay = m_content["fla_txtDay"];
         m_btnAward = new F_buttonWithTip(m_content["fla_btnAward"]);
         m_btnAward.tipContent = "明天将会根据今日战功论功行赏，一定要过来领取哦。";
         m_txtMessage = new F_label(m_content["fla_txtMessage"]);
         m_mcEffect = m_content["fla_mcEffect"];
         m_btnAward.addEventListener("click",onAwardClick);
         m_txtMessage.bold = true;
         m_mcOpenTime = m_content["fla_mcOpenTime"];
         m_mcPresentBox = m_content["fla_mcPresentBox"] as MovieClip;
         m_mcPresentBox.buttonMode = true;
         m_mcPresentBox.addEventListener("click",onBoxClick);
         if(DateManage.getInstance().isHoliday)
         {
            m_mcOpenTime.gotoAndStop(2);
         }
         else
         {
            m_mcOpenTime.gotoAndStop(1);
         }
         var _loc4_:Number = Number(DateManage.getInstance().getTime().time);
         var _loc5_:Number = Number(DateManage.getInstance().getDateByStr("2013/9/28 23:59:00").time);
         var _loc3_:Number = _loc4_ - _loc5_;
         if(_loc4_ >= _loc5_)
         {
            _loc2_ = Math.ceil(_loc3_ / 86400000);
            if(_loc2_ > 9)
            {
               m_txtDay.text = "夺月之战";
            }
            else
            {
               m_txtDay.text = "夺月之战第 " + _loc2_.toString() + " 天";
            }
         }
      }
      
      protected function onBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:Number = AchievementConfigData.getInstance().finalRewardItem.timeStamp * 1000;
         var _loc3_:Number = Number(DateManage.getInstance().getTime().time);
         if(_loc3_ < _loc2_ || m_achievementAll <= 0)
         {
            showConfirmPresentDialog();
         }
         else
         {
            showGetPresentDialog();
         }
      }
      
      private function showGetPresentDialog() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         _loc2_ = "你在夺月之战中英勇杀敌，帮助月亮回归，为表感谢，孙权赠送给你一份丰厚的礼物";
         _loc1_ = new PromptMsgCanCallBack(_loc2_,"孙权的报酬",3,getThePresent);
         _loc1_.yesLabel = "领取";
         _loc1_.pustProp(AchievementConfigData.getInstance().finalRewardItem.prop);
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private function showConfirmPresentDialog() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         _loc2_ = "将月亮送回天上之后，曾经获得过战功的小武将将获得神秘奖励。请加油夺回月亮吧。";
         _loc1_ = new PromptMsgCanCallBack(_loc2_,"孙权的报酬",3,null);
         _loc1_.yesLabel = "确认";
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private function getThePresent() : void
      {
         TenguCityModule.getInstance().requestFinalReward(AchievementConfigData.getInstance().finalRewardItem.rewardId);
      }
      
      protected function onAwardClick(param1:MouseEvent) : void
      {
         TenguCityModule.getInstance().openAwardPanel();
      }
      
      public function set message(param1:String) : void
      {
         m_message = param1;
         m_txtMessage.text = m_message.toString();
      }
      
      public function set achievementToday(param1:int) : void
      {
         m_achievementToday = param1;
         m_txtAchievementToday.text = m_achievementToday.toString();
      }
      
      public function set achievementAll(param1:int) : void
      {
         m_achievementAll = param1;
         m_txtAchievementAll.text = m_achievementAll.toString();
      }
      
      public function get days() : int
      {
         return m_days;
      }
      
      public function set days(param1:int) : void
      {
         m_days = param1;
         m_txtDay.text = m_days.toString();
      }
      
      public function updateWhenProtocal() : void
      {
         achievementToday = TenguCityModule.getInstance().tenguAchieveData.todayAchieve;
         achievementAll = TenguCityModule.getInstance().tenguAchieveData.allAchieve;
         var _loc2_:int = TenguCityModule.getInstance().tenguAchieveData.yesterdayAchieve;
         var _loc1_:Date = TenguCityModule.getInstance().tenguAchieveData.rewardDate;
         updatePresentBox();
         if(DateManage.getInstance().getCheckedTime().dateUTC == _loc1_.date || _loc2_ <= 0)
         {
            m_mcEffect.visible = false;
            m_mcEffect.removeEventListener("click",onAwardClick);
         }
         else
         {
            m_mcEffect.visible = true;
            m_mcEffect.buttonMode = true;
            m_mcEffect.addEventListener("click",onAwardClick);
         }
         if(TenguCityModule.getInstance().tenguCityData.isOpenTime)
         {
         }
      }
      
      private function checkPresentBox() : int
      {
         var _loc1_:Number = AchievementConfigData.getInstance().finalRewardItem.timeStamp * 1000;
         var _loc2_:Number = Number(DateManage.getInstance().getTime().time);
         if(TenguCityModule.getInstance().tenguAchieveData.isFinalRewarded)
         {
            return 3;
         }
         if(_loc2_ < _loc1_)
         {
            return 1;
         }
         if(m_achievementAll <= 0)
         {
            return 2;
         }
         return 0;
      }
      
      private function updatePresentBox() : void
      {
         switch(checkPresentBox())
         {
            case 0:
               m_mcPresentBox.visible = true;
               m_mcPresentBox.gotoAndStop(2);
               break;
            case 1:
               m_mcPresentBox.gotoAndStop(1);
               m_mcPresentBox.visible = true;
               break;
            case 2:
               m_mcPresentBox.visible = false;
               break;
            case 3:
               m_mcPresentBox.visible = false;
         }
      }
   }
}

