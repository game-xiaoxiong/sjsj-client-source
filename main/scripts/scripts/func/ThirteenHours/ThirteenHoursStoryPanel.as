package func.ThirteenHours
{
   import cookie.CacheData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.utils.setTimeout;
   import ui.commonComponent.CommonWindow;
   import ui.story.NewStoryModule;
   
   public class ThirteenHoursStoryPanel extends CommonWindow
   {
      
      private var m_mcText:MovieClip;
      
      private var m_mcBg:MovieClip;
      
      private var frame:int = 1;
      
      private var frameBg:int = 1;
      
      public function ThirteenHoursStoryPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcText = m_mainView["fla_mcAnimationText"];
         m_mcText.gotoAndStop(1);
         m_mcText.visible = false;
         m_mcBg = m_mainView["fla_mcAnimationBg"];
         m_mcBg.gotoAndStop(1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ThirteenHoursPanel";
         mainViewClass = "SJ_ThirteenHours_Story";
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
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      private function AnimationStart() : void
      {
         m_mcText.visible = true;
         m_mcText.addEventListener("enterFrame",onEnterFrame);
         m_mcText.gotoAndStop(1);
         frame = 1;
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         if(frame == m_mcText.totalFrames)
         {
            m_mcText.gotoAndStop(m_mcText.totalFrames);
            m_mcText.removeEventListener("enterFrame",onEnterFrame);
            m_mcText.visible = true;
            this.playStory();
         }
         else
         {
            frame += 1;
            m_mcText.gotoAndStop(frame);
         }
      }
      
      private function AnimationBgEnter() : void
      {
         m_mcBg.addEventListener("enterFrame",onEnterFrameBg);
         m_mcBg.gotoAndStop(1);
         frameBg = 1;
      }
      
      protected function onEnterFrameBg(param1:Event) : void
      {
         if(frameBg == m_mcBg.totalFrames)
         {
            m_mcBg.gotoAndStop(m_mcBg.totalFrames);
            m_mcBg.removeEventListener("enterFrame",onEnterFrameBg);
            this.hide();
            ThirteenHoursControl.getInstance().openPanel();
         }
         else
         {
            frameBg += 1;
            m_mcBg.gotoAndStop(frameBg);
         }
      }
      
      public function update() : void
      {
         m_mcText.visible = false;
         m_mcText.gotoAndStop(1);
         m_mcBg.gotoAndStop(1);
         frame = 1;
         frameBg = 1;
         if(!m_mainView)
         {
            return;
         }
         this.AnimationStart();
         setTimeout(function():void
         {
            m_mcText.visible = false;
            AnimationBgEnter();
         },2100);
      }
      
      private function playStory() : void
      {
         if(CacheData.getInstance().getCache(" NEWSTORY_13HOURS") != 2)
         {
            NewStoryModule.getInstance().startStory(200571);
            CacheData.getInstance().setCache(" NEWSTORY_13HOURS",2);
         }
      }
   }
}

