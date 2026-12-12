package func.pumpkinCity.ui
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.prompt.PromptWindowControl;
   import cookie.CacheData;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.mission.MissionModule;
   import func.pumpkinCity.data.PumpkinCityData;
   import func.sports.OneAnnounce;
   import soundPlayer.BackGroundSound;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.story.NewStoryEvent;
   import ui.story.NewStoryModule;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class PumpkinCityView extends CommonWindow implements ITween
   {
      
      private var m_funcData:PumpkinCityData;
      
      private var m_btnVec:Vector.<CityBtnItem> = new Vector.<CityBtnItem>();
      
      private var m_announceBar:OneAnnounce;
      
      private var m_mcPvpTip:MovieClip;
      
      private var m_txtPvp:F_label;
      
      private var m_txtPumpkin:F_label;
      
      private var m_counter:Number = 55000;
      
      private var m_total:Number = 60000;
      
      public function PumpkinCityView()
      {
         super();
         isExclusive = true;
         exclusiveType = 1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            m_btnVec.push(new CityBtnItem(m_mainView["fla_btn" + _loc1_],_loc1_));
            m_btnVec[_loc1_ - 1].addEventListener("mouseOver",onMouseOver);
            m_btnVec[_loc1_ - 1].addEventListener("mouseOut",onMouseOut);
            pushMovingObject(m_mainView["fla_btn" + _loc1_]);
            _loc1_++;
         }
         m_announceBar = new OneAnnounce(1,m_mainView["fla_mcAnnounceBar"],this);
         setGhostBar();
         update();
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
      }
      
      private function updatePumpkinTip() : void
      {
         var _loc1_:F_label = m_txtPumpkin;
      }
      
      private function updatePvpTip() : void
      {
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         this.moveable = false;
         resourceName = "PumpkinCity";
         mainViewClass = "PumpkinCity_MainView_Mc";
      }
      
      override public function show() : void
      {
         super.show();
         BackGroundSound.getInstance().playPanelMusic("halloween");
         setGhostBar();
         TweenControl.getInstance().addTween(this);
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         MissionModule.getInstance().taskListVisible = false;
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         MissionModule.getInstance().taskListVisible = true;
         BackGroundSound.getInstance().stopPanelMusic("halloween");
         TweenControl.getInstance().removeTween(this);
      }
      
      public function updateGhostBar(param1:int) : void
      {
      }
      
      public function setGhostBar() : void
      {
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         m_counter += param1;
         if(m_counter > m_total)
         {
            m_counter = 0;
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         if(CacheData.getInstance().seeHellStory != 2)
         {
            _loc1_ = 1;
            while(_loc1_ < 5)
            {
               m_btnVec[_loc1_].setEnabled(false);
               _loc1_++;
            }
         }
         else
         {
            _loc1_ = 1;
            while(_loc1_ < 5)
            {
               m_btnVec[_loc1_].setEnabled(true);
               _loc1_++;
            }
         }
      }
      
      private function showPumpkinStory() : void
      {
         var _loc1_:Date = DateManage.getInstance().getTime();
         if(_loc1_.month == 10 && (_loc1_.date == 20 || _loc1_.date == 21))
         {
            Global.g_LocalEvents.addEventListener("STORY_OVER",onCallBack);
            NewStoryModule.getInstance().startStory(500072);
         }
      }
      
      private function onCallBack(param1:NewStoryEvent) : void
      {
         var _loc4_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         var _loc3_:PropBaseData = null;
         Global.g_LocalEvents.removeEventListener("STORY_OVER",onCallBack);
         _loc4_ = "";
         _loc2_ = new PromptMsgCanCallBack(_loc4_,"花鬘的谢礼",3,rewardB);
         _loc3_ = GameData.g_propList.getProp(14023);
         _loc3_.curHeapNum = 3;
         _loc2_.pustProp(_loc3_);
         _loc3_ = GameData.g_propList.getProp(30136);
         _loc3_.curHeapNum = 1000;
         _loc2_.pustProp(_loc3_);
         _loc3_ = GameData.g_propList.getProp(22003);
         _loc3_.curHeapNum = 1;
         _loc2_.pustProp(_loc3_);
         _loc3_ = GameData.g_propList.getProp(12007);
         _loc3_.curHeapNum = 30;
         _loc2_.pustProp(_loc3_);
         _loc2_.yesLabel = "领取";
         _loc2_.noCallBack = rewardB;
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function rewardB() : void
      {
      }
   }
}

