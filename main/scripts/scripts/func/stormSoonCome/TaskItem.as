package func.stormSoonCome
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import func.ZhouYuActivity.ZhouYuActivityControl;
   import func.ZhouYuActivity.ZhouYuActivitySend;
   import newFunc.dailyQuestioning.DailyQuestioningCallback;
   import newFunc.dailyQuestioning.DailyQuestioningControl;
   import newFunc.scorpion.scorpionControl;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class TaskItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_btnTask:F_button;
      
      private var m_btnCompound:F_button;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var filter:Array = [new GlowFilter(16766720,0.4,20,20,6,1,true)];
      
      private var m_mcPicture:MovieClip;
      
      private var m_mcBg:MovieClip;
      
      public function TaskItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_btnTask = new F_button(m_content["fla_btnTask"] as SimpleButton);
         m_btnTask.addEventListener("click",onBtnTask);
         this.update();
      }
      
      private function onBtnTask(param1:MouseEvent) : void
      {
         switch(m_index)
         {
            case 0:
               if(DailyQuestioningCallback.judge == 1)
               {
                  PromptControl.getInstance().autoDestroyText("今日答题已完成,明天再来");
               }
               else
               {
                  DailyQuestioningControl.getInstance().openPanel();
               }
               break;
            case 1:
               AdventureMapContorl.getInstance().openToPass(181192);
               StormSoonComeControl.getInstance().closePanel();
               scorpionControl.getInstance().closePanel();
               break;
            case 2:
               AdventureMapContorl.getInstance().openToPass(181202);
               StormSoonComeControl.getInstance().closePanel();
               scorpionControl.getInstance().closePanel();
         }
      }
      
      private function onBtnCompound(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         switch(m_index)
         {
            case 0:
               _loc2_ = 30289;
               break;
            case 1:
               _loc2_ = 30288;
               break;
            case 2:
               _loc2_ = 30290;
         }
         ZhouYuActivitySend.requestTrial(_loc2_);
      }
      
      private function onMouseOver1(param1:MouseEvent) : void
      {
         m_content.filters = filter;
         this.AnimationStart();
      }
      
      private function onMouseOut1(param1:MouseEvent) : void
      {
         m_content.filters = [];
         m_mcBg.gotoAndPlay(1);
         m_mcBg.visible = false;
      }
      
      public function update() : void
      {
         if(!m_content)
         {
            return;
         }
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Array = [];
         _loc1_ = ZhouYuActivityControl.getInstance().injectList;
      }
      
      public function checkIsHadKey(param1:int) : void
      {
         if(param1 >= 1)
         {
            m_btnCompound.enabled = false;
         }
         else
         {
            m_btnCompound.enabled = true;
         }
      }
      
      public function AnimationStart() : void
      {
         m_mcBg.addEventListener("enterFrame",onEnterFrame);
         m_mcBg.gotoAndPlay(1);
         m_mcBg.visible = true;
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            _loc2_.gotoAndStop(1);
            m_mcBg.visible = false;
            _loc2_.removeEventListener("enterFrame",onEnterFrame);
         }
      }
   }
}

