package ui.commonComponent
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import utils.baseAnimation.event.AnimationEvent;
   import wx.core.UIComponent;
   
   public class CommonAnimationWithStoryUI extends CommonSubUI
   {
      
      public static const WILL_STOP:int = 1;
      
      public static const WILL_PLAY:int = 2;
      
      private var m_willDo:int = 0;
      
      private var m_animation:MovieClip;
      
      private var m_pointCount:int;
      
      public function CommonAnimationWithStoryUI(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      public function get animation() : MovieClip
      {
         return m_content as MovieClip;
      }
      
      public function stopAnimation() : void
      {
         m_willDo = 1;
         readyToUpdate();
      }
      
      public function playAnimation() : void
      {
         m_willDo = 2;
         m_pointCount = 0;
         readyToUpdate();
      }
      
      public function pauseAnimation() : void
      {
         (m_content as MovieClip).stop();
      }
      
      public function continueAnimation() : void
      {
         (m_content as MovieClip).play();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         switch(m_willDo - 1)
         {
            case 0:
               m_content.removeEventListener("StoryPoint",isStoryPoint);
               (m_content as MovieClip).gotoAndStop(1);
               break;
            case 1:
               m_content.addEventListener("StoryPoint",isStoryPoint);
               (m_content as MovieClip).gotoAndPlay(1);
         }
      }
      
      private function isStoryPoint(param1:Event) : void
      {
         m_pointCount = m_pointCount + 1;
         dispatchEvent(new AnimationEvent("CHANGE",m_pointCount));
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "ComeBack";
         m_className = "ComeBack_Animation";
      }
   }
}

