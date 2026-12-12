package func.mallActivity.fashionActivity.panel
{
   import cfg.Global;
   import flash.display.MovieClip;
   import func.mallActivity.MallMainViewControl;
   import uiComponent.window.F_refreshWindow;
   
   public class MallFashionActivityPanel1 extends F_refreshWindow
   {
      
      public function MallFashionActivityPanel1()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         hasMask = true;
         m_barType = 2;
         moveable = false;
         super.initialize();
         m_resourceList = ["MallActivity_Fashion"];
         m_pageClass = [MallFashionActivityShowPart1];
         m_pageNames = ["ShowPart"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_MallAcitivity_Fashion") as MovieClip;
         m_mainView.x = 10;
         this.initName();
         super.createChildren();
      }
      
      private function initName() : void
      {
      }
      
      override public function show() : void
      {
         super.show();
         MallMainViewControl.getInstance().canTryFashion = true;
      }
   }
}

