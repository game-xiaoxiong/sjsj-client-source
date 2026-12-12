package funcFreshMan72
{
   import cfg.Global;
   import control.TimeManage;
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.text.TextField;
   import func.specialReward.SpecialRewardControl;
   import funcFreshMan72.data.FreshMan72Data;
   import funcFreshMan72.protocal.FreshManSend;
   import funcFreshMan72.ui.FreshMan72Panel;
   import ui.activity.PromptMsgCanCallBack;
   import ui.mainUI.MainUIContorl;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryEvent;
   import ui.story.NewStoryModule;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.HashMap;
   import utils.baseAnimation.AnimationFactory;
   import utils.baseAnimation.animation.AnimationItem;
   import utils.baseAnimation.flow.IFlow;
   
   public class FreshMan72Control
   {
      
      public static const CANNOT_REWARD:int = 0;
      
      public static const CAN_REWARD:int = 1;
      
      public static const REWARDED:int = 2;
      
      private static var g_instance:FreshMan72Control;
      
      private var m_funcData:FreshMan72Data;
      
      private var m_panel:FreshMan72Panel;
      
      private var isCounting:Boolean = false;
      
      private var delayNum:int = 0;
      
      private var delayDeadLine:int = 2;
      
      public function FreshMan72Control()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_funcData = new FreshMan72Data();
         m_panel = new FreshMan72Panel();
      }
      
      public static function getInstance() : FreshMan72Control
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new FreshMan72Control();
         return g_instance;
      }
      
      public function get funcData() : FreshMan72Data
      {
         return m_funcData;
      }
      
      public function set funcData(param1:FreshMan72Data) : void
      {
         m_funcData = param1;
      }
      
      private function checkRewarded() : Boolean
      {
         return false;
      }
      
      public function requestSubReward(param1:int) : void
      {
         FreshManSend.request_taoyuan_encounter_cond_reward(param1);
      }
      
      public function receiveWhenStart() : void
      {
         requestMainData();
      }
      
      protected function onCallBack(param1:NewStoryEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("STORY_OVER",onCallBack);
         openPanel();
      }
      
      public function getDistanceTime() : int
      {
         var _loc1_:int = m_funcData.startTime + 259200;
         return int(_loc1_ - DateManage.getInstance().getTime().getTime() / 1000);
      }
      
      public function getTickCountStr(param1:int = 4) : String
      {
         var _loc3_:String = null;
         var _loc2_:int = getDistanceTime();
         if(_loc2_ <= 0)
         {
            _loc3_ = "------";
         }
         else
         {
            _loc3_ = CommonUtils.getChangeTimeFormat(_loc2_,2,param1);
         }
         return _loc3_;
      }
      
      private function updateTopButton() : void
      {
         var _loc2_:MovieClip = TopButtonControl.getInstance().getButton(41) as MovieClip;
         if(!_loc2_)
         {
            return;
         }
         var _loc1_:MovieClip = _loc2_["fla_mcCountDown"] as MovieClip;
         var _loc4_:TextField = _loc2_["fla_mcCountDown"]["fla_textCountDown"] as TextField;
         var _loc3_:int = getDistanceTime();
         _loc4_.text = getTickCountStr(2);
         if(_loc3_ <= 0)
         {
            stopTickCount();
            _loc4_.text = "00:00:00";
            m_panel.updateTickCount();
            _loc1_.visible = false;
         }
         else
         {
            m_panel.updateTickCount();
            _loc1_.visible = true;
         }
      }
      
      public function receiveWhenEnd() : void
      {
      }
      
      public function receiveMainData(param1:int, param2:int, param3:HashMap, param4:int, param5:HashMap) : void
      {
         var _loc6_:int = 0;
         m_funcData.startTime = param1;
         m_funcData.endTime = param2;
         m_funcData.rewardedHashMap = param3;
         m_funcData.finalRewardStatus = param4;
         m_funcData.progressHashMap = param5;
         SpecialRewardControl.getInstance().updateCount(21,m_funcData.getLeaveRewardNum());
         _loc6_ = getDistanceTime();
         if(m_funcData.isShowButton)
         {
            TopButtonControl.getInstance().addDynamicBtn(41);
         }
         else
         {
            if(_loc6_ == 0 && m_funcData.getLeaveRewardNum() <= 0 && m_funcData.checkAllMissionCompelete() == false)
            {
               m_panel.hide();
               afterPityReward();
            }
            m_panel.hide();
            TopButtonControl.getInstance().removeDynamicButton(41);
         }
         if(m_funcData.isStart && isCounting == false && _loc6_ > 0)
         {
            startTickCount();
         }
         else if(_loc6_ <= 0)
         {
            updateTopButton();
         }
         m_panel.readyToUpdateWhenMainData();
      }
      
      public function startMovie() : void
      {
         var _loc2_:Array = [];
         var _loc5_:Array = [];
         var _loc3_:int = int(Global.g_Stage.mouseX);
         var _loc4_:int = int(Global.g_Stage.mouseY);
         _loc2_ = [new AnimationItem(3,["NewInterface_LightAppear_Mc"],new Point(_loc3_,_loc4_))];
         _loc5_ = [new AnimationItem(2,["NewInterface_LightFly_Mc",1,0,1000,0],new Point(_loc3_,_loc4_),new Point(231,328))];
         var _loc6_:Array = [[_loc2_],[_loc5_],[new AnimationItem(5,[afterMovie])]];
         var _loc1_:IFlow = AnimationFactory.getAnimationByParam(_loc6_);
         _loc1_.start();
      }
      
      private function afterMovie() : void
      {
         m_panel.alpha = 1;
      }
      
      public function afterSubRewardSuccess() : void
      {
         if(m_funcData.checkIsFirstReward())
         {
            MainUIContorl.getInstance().setTabIndex(1);
            m_panel.hide();
            startMovie();
         }
         if(m_funcData.checkAllMissionCompelete())
         {
            afterAllRewardSuccess();
            m_panel.hide();
         }
      }
      
      private function afterPityReward() : void
      {
         PromptControl.getInstance().autoDestroyText("荀彧：“相信你在神将世界将会有更多有趣的奇遇”");
      }
      
      private function afterAllRewardSuccess() : void
      {
         var _loc2_:String = "桃源奇遇记完成！\n相信你在神将世界里将会有更多的奇遇！";
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"恭喜你",3);
         _loc1_.yesLabel = "确认";
         PromptWindowControl.getInstance().prompt(_loc1_);
         PromptControl.getInstance().autoDestroyText("所有奖励领取完毕");
      }
      
      public function openPanel() : void
      {
      }
      
      private function stopTickCount() : void
      {
         isCounting = false;
         TimeManage.getInstance().remove(updateTopButton);
      }
      
      private function startTickCount() : void
      {
         isCounting = true;
         TimeManage.getInstance().add(1000,updateTopButton);
      }
      
      public function requestFinalReward() : void
      {
         FreshManSend.request_taoyuan_encounter_final_reward();
      }
      
      public function requestMainData() : void
      {
         FreshManSend.request_taoyuan_encounter_data();
      }
      
      public function readyOpenFirstPanel() : void
      {
         Global.g_LocalEvents.addEventListener("STORY_OVER",onCallBack);
         NewStoryModule.getInstance().startStory(500073);
         delayNum = 0;
      }
      
      public function afterFinalRewardSuccess() : void
      {
         NewStoryModule.getInstance().startStory(500074);
      }
   }
}

