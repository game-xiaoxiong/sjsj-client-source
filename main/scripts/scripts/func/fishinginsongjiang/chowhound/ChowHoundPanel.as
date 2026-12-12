package func.fishinginsongjiang.chowhound
{
   import cfg.Global;
   import control.DelayManage;
   import control.room.RoomControl;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   
   public class ChowHoundPanel extends CommonWindow
   {
      
      private const IBATTLEID:int = 128501;
      
      private var m_btnStart:F_button;
      
      private var m_txtNum:F_label;
      
      private var m_mcTips:MovieClip;
      
      private var m_txtLeft:F_label;
      
      public function ChowHoundPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         if(initialized)
         {
            return;
         }
         tabEnabled = false;
         addResourceArr(["ChowHoundUI"]);
         mainViewClass = "SJ_ChowHound_Main";
         m_barType = 2;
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
         initListener();
         DelayManage.getInstance().doDelay(1000,this.initListener);
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         this.windowClose();
         removeListener();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnStart = new F_button(m_mainView["fla_btnStart"]);
         m_txtNum = new F_label(m_mainView["fla_txtNum"]);
         m_mcTips = m_mainView["fla_mcTips"];
         m_txtLeft = new F_label(m_mainView["fla_txtLeft"]);
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      private function initListener() : void
      {
         m_btnStart.addEventListener("click",onStart);
         var _loc1_:int = getBattleLeftEnterTime();
         if(_loc1_ > 0)
         {
            m_btnStart.enabled = true;
            m_mcTips.visible = false;
         }
         else
         {
            m_btnStart.enabled = false;
            m_mcTips.visible = true;
         }
         m_txtNum.text = "" + getBattleEnterTime();
         m_txtLeft.text = "" + getBattleLeftEnterTime();
      }
      
      private function getBattleLeftEnterTime() : int
      {
         var _loc2_:int = int(GameData.g_comPassList.getPassComCount(128501));
         var _loc1_:int = getBattleEnterTime();
         return _loc1_ - _loc2_;
      }
      
      private function getBattleEnterTime() : int
      {
         var _loc1_:Array = AdventureModel.getInstance().getDataById(128501).countList;
         return int(_loc1_[0]);
      }
      
      private function removeListener() : void
      {
         m_btnStart.removeEventListener("click",onStart);
      }
      
      private function onStart(param1:MouseEvent) : void
      {
         if(!CommonUtils.checkBagEnoughWithNum(2,0))
         {
            PromptControl.getInstance().autoDestroyText("背包格子不够，整理背包再来哦");
            return;
         }
         RoomControl.getInstance().requestAccessToOnePass(128501);
         this.hide();
         Global.g_NetEvents.addEventListener("GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS",exitToWorld);
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
         DelayManage.getInstance().doDelay(3000,onShowMovie);
      }
      
      private function onShowMovie() : void
      {
         NewStoryModule.getInstance().onPlayStoryMovie("ChowHound",null,false,340,120,0,0);
      }
      
      private function exitToWorld(param1:GameEvent) : void
      {
         Global.g_NetEvents.removeEventListener("GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS",exitToWorld);
         this.show();
      }
   }
}

