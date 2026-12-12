package func.chengong
{
   import cfg.Global;
   import flash.display.MovieClip;
   import uiComponent.window.F_window;
   
   public class ChenGongView extends F_window
   {
      
      public function ChenGongView(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = false;
         moveable = false;
         m_resourceList = ["ChenGongView"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_ChenGong_MainView") as MovieClip;
         super.createChildren();
         ChenGongController.instance.updateMianView();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         m_mainView.play();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         m_mainView.stop();
      }
      
      public function getMianView() : MovieClip
      {
         return m_mainView;
      }
   }
}

