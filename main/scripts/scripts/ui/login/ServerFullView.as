package ui.login
{
   import Loading.AdvertiseControl;
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import module.ModuleWithProgressBar;
   
   public class ServerFullView extends ModuleWithProgressBar
   {
      
      private var m_mainView:MovieClip;
      
      private var m_btnStart:SimpleButton;
      
      private var m_btnRegister:SimpleButton;
      
      private var m_btnFavorites:SimpleButton;
      
      private var m_btnGWSJ:SimpleButton;
      
      private var m_btnNJK:SimpleButton;
      
      private var m_btnNJK2:SimpleButton;
      
      private var m_btnDownLoad:SimpleButton;
      
      public function ServerFullView()
      {
         super();
         loadSwf("ServerFull_Res");
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         initUI();
         pushAllMovingObjects();
      }
      
      override protected function pushAllMovingObjects() : void
      {
         super.pushAllMovingObjects();
         pushMovingObject(m_btnFavorites);
      }
      
      private function initUI() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_SelectedServer_AllFull") as MovieClip;
         addElement(m_mainView);
         m_btnGWSJ = m_mainView["fla_btnGWSJ"];
         m_btnNJK = m_mainView["fla_btnNJK"];
         m_btnDownLoad = m_mainView["fla_btnDownLoad"];
         m_btnNJK2 = m_mainView["m_nkStudiosBtn"];
         m_btnFavorites = m_mainView["fla_btnFavorites"];
         m_btnFavorites.addEventListener("click",onMouseClickHandle);
         m_btnGWSJ.addEventListener("click",onMouseClickHandle);
         m_btnNJK2.addEventListener("click",onMouseClickHandle);
         m_btnNJK.addEventListener("click",onMouseClickHandle);
         m_btnDownLoad.addEventListener("click",onMouseClickHandle);
      }
      
      private function onMouseClickHandle(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         switch(param1.currentTarget)
         {
            case m_btnFavorites:
               AdvertiseControl.onFavoritesBtnClick();
               break;
            case m_btnGWSJ:
               navigateToURL(new URLRequest("http://news.4399.com/guaiwushijie/"),"_blank");
               break;
            case m_btnDownLoad:
               AdvertiseControl.onDownLoadBtnClick();
               break;
            case m_btnNJK2:
            case m_btnNJK:
               navigateToURL(new URLRequest("http://www.renzhemao.com/"),"_blank");
               break;
            default:
               return;
         }
      }
   }
}

