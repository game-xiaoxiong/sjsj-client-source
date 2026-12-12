package func.WaterComeBack
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.Event;
   import ui.commonComponent.CommonAnimationWithStoryUI;
   import ui.commonComponent.CommonWindow;
   import ui.story.NewStoryEvent;
   import ui.story.NewStoryModule;
   import utils.baseAnimation.event.AnimationEvent;
   
   public class WaterComeBackContainer extends CommonWindow
   {
      
      private var m_animationContainer:MovieClip;
      
      private var m_panelContainer:MovieClip;
      
      private var m_animation:CommonAnimationWithStoryUI;
      
      private var m_panel:WaterComeBackPanel;
      
      public function WaterComeBackContainer(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_animation = new CommonAnimationWithStoryUI(null,this,0);
         m_panel = new WaterComeBackPanel(null,this,0);
         m_panel.startLoad();
         m_animation.addEventListener("complete",onAnimationComplete);
         m_animation.startLoad();
         Global.g_LocalEvents.addEventListener("STORY_OVER",showDialogEnd);
         m_animationContainer = m_mainView["fla_mcAnimation"];
         m_panelContainer = m_mainView["fla_mcPanel"];
      }
      
      protected function showDialogEnd(param1:NewStoryEvent) : void
      {
         m_panelContainer.addChild(m_panel.content);
         m_panel.mcContent.gotoAndPlay(1);
      }
      
      private function onAnimationComplete(param1:Event) : void
      {
         m_animationContainer.addChild(m_animation.content);
         m_animation.addEventListener("CHANGE",onAnimationChange);
      }
      
      private function onAnimationChange(param1:AnimationEvent) : void
      {
         var _loc2_:int = int(param1.changeCount);
         if(_loc2_ == 1)
         {
            NewStoryModule.getInstance().startStory(500076);
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ComeBack";
         mainViewClass = "ComeBack_Container";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
         WaterComeBackControl.getInstance().setDispVisible(2,false);
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_animation.playAnimation();
      }
   }
}

