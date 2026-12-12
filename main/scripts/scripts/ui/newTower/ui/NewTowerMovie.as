package ui.newTower.ui
{
   import flash.events.Event;
   import ui.commonComponent.CommonWindow;
   import ui.newTower.NewTowerControl;
   
   public class NewTowerMovie extends CommonWindow
   {
      
      public function NewTowerMovie()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         pushMovingObject(m_mainView);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "NewTower";
         mainViewClass = "NewTower_Movie_Mc";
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
         m_mainView.gotoAndPlay(1);
         m_mainView.addEventListener("enterFrame",onEnterFrame);
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         if(m_mainView.currentFrame >= m_mainView.totalFrames)
         {
            this.hide();
            NewTowerControl.getInstance().openNewTowerPanel();
            m_mainView.removeEventListener("enterFrame",onEnterFrame);
         }
      }
   }
}

