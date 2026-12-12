package func.gpActivity._20140919
{
   import cfg.Global;
   import data.vip.VipEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.window.F_refreshWindow;
   
   public class GPActivity20140919Panel extends F_refreshWindow
   {
      
      private var m_btnOpenGP:SimpleButton;
      
      public function GPActivity20140919Panel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         hasMask = true;
         m_barType = 2;
         moveable = false;
         super.initialize();
         m_resourceList = ["GPActivity_20140919"];
         m_pageClass = [GPActivitySubPage,GPActivitySubPage];
         m_pageNames = ["GetGift","ExchangeFashion"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_GPActivity_MainView") as MovieClip;
         this.initName();
         super.createChildren();
      }
      
      private function initName() : void
      {
         m_mainView.x = 40;
         m_mainView.y = -20;
         var _loc1_:SimpleButton = m_mainView["fla_btnExchangeFashion"] as SimpleButton;
         _loc1_.visible = false;
         var _loc2_:SimpleButton = m_mainView["fla_btnGetGift"] as SimpleButton;
         _loc2_.visible = false;
         m_btnOpenGP = m_mainView["fla_btnOpenGP"] as SimpleButton;
         m_btnOpenGP.visible = false;
         this.pushMovingObject(m_btnOpenGP);
      }
      
      override protected function addInit() : void
      {
         super.addInit();
         m_btnOpenGP.addEventListener("click",onClickGP);
      }
      
      override protected function removeInit() : void
      {
         super.removeInit();
         m_btnOpenGP.removeEventListener("click",onClickGP);
      }
      
      private function onClickGP(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_BECOME_GP_EVENT"));
      }
   }
}

