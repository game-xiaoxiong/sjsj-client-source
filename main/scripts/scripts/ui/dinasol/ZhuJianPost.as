package ui.dinasol
{
   import cfg.Global;
   import control.conquer.ConquerControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.mallActivity.MallMainViewControl;
   import uiComponent.window.F_window;
   
   public class ZhuJianPost extends F_window
   {
      
      public function ZhuJianPost(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = true;
         m_barType = 2;
         m_resourceList = ["ClothesGoOut"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("ClothesGoOut_MianUI") as MovieClip;
         m_mainView.x = 160;
         m_mainView.y = 70;
         this.initName();
         super.createChildren();
      }
      
      private function initName() : void
      {
         m_mainView.addChildAt(m_mainView["fla_btnClose"],m_mainView.numChildren - 1);
         var _loc1_:SimpleButton = m_mainView["activityBtn"];
         _loc1_.addEventListener("click",onBtnClick1);
      }
      
      protected function onBtnClick1(param1:MouseEvent) : void
      {
         this.hide();
         MallMainViewControl.getInstance().openToTab(3,6);
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      protected function onBtnClick2(param1:MouseEvent) : void
      {
         this.hide();
         ConquerControl.getInstance().openChoosePanel();
      }
      
      protected function onBtnClick3(param1:MouseEvent) : void
      {
         this.hide();
      }
   }
}

