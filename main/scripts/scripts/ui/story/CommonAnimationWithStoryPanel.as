package ui.story
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.Event;
   import ui.commonComponent.CommonAnimationWithStoryUI;
   import ui.commonComponent.CommonWindow;
   import utils.DisplayObjectUtils;
   import utils.baseAnimation.event.AnimationEvent;
   
   public class CommonAnimationWithStoryPanel extends CommonWindow
   {
      
      private var m_storyIdArr:Array;
      
      private var m_popArr:Array;
      
      private var m_resName:String;
      
      private var m_asLink:String;
      
      private var m_function:Function;
      
      private var m_mcUI:CommonAnimationWithStoryUI;
      
      public function CommonAnimationWithStoryPanel(param1:Array, param2:String, param3:String, param4:Function, param5:MovieClip = null)
      {
         m_storyIdArr = param1;
         m_function = param4;
         m_resName = param2;
         m_asLink = param3;
         super(param5);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcUI = new CommonAnimationWithStoryUI(m_mainView,this,0);
         Global.g_LocalEvents.addEventListener("STORY_OVER",showDialogEnd);
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            DisplayObjectUtils.stopMovieClip(_loc2_);
            this.hide();
            m_mcUI.content.removeEventListener("enterFrame",onEnterFrame);
         }
      }
      
      protected function showDialogEnd(param1:NewStoryEvent) : void
      {
         var _loc2_:MovieClip = m_mcUI.content as MovieClip;
         if(_loc2_.currentFrame >= _loc2_.totalFrames)
         {
            m_mcUI.removeEventListener("CHANGE",onStoryPoint);
         }
         else
         {
            m_mcUI.continueAnimation();
         }
      }
      
      private function onStoryPoint(param1:AnimationEvent) : void
      {
         if(m_popArr.length > 0)
         {
            NewStoryModule.getInstance().startStory(m_popArr.shift());
            m_mcUI.pauseAnimation();
         }
         else
         {
            m_mcUI.stopAnimation();
            if(m_function != null)
            {
               m_function(2147483647);
            }
         }
         if(m_function != null)
         {
            m_function(param1.changeCount);
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = m_resName;
         mainViewClass = m_asLink;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
         DisplayObjectUtils.stopMovieClip(m_mainView);
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_mainView.x = 0;
         m_mainView.y = 0;
         m_popArr = m_storyIdArr.concat();
         m_mcUI.addEventListener("CHANGE",onStoryPoint);
         DisplayObjectUtils.playMovieClip(m_mainView);
         m_mcUI.content.addEventListener("enterFrame",onEnterFrame);
         m_mcUI.playAnimation();
      }
   }
}

