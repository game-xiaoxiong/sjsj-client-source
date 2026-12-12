package control.pass.alive
{
   import cfg.Global;
   import data.vip.VipEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import module.ModuleWithProgressBar;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   
   public class PassGPBuyWindow extends ModuleWithProgressBar
   {
      
      private static var m_instacne:PassGPBuyWindow;
      
      private var m_mainView:MovieClip;
      
      private var m_window:F_window;
      
      private var m_buyBtn:F_button;
      
      public function PassGPBuyWindow()
      {
         super();
      }
      
      public static function getInstance() : PassGPBuyWindow
      {
         if(!m_instacne)
         {
            m_instacne = new PassGPBuyWindow();
         }
         return m_instacne;
      }
      
      override public function init() : void
      {
         super.init();
         m_barType = 2;
         loadSwf("SOS_PanelGpBuy_Res");
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_SOS_PanelGpBuy") as MovieClip;
         m_window = new F_window(m_mainView);
         m_window.hasMask = true;
         m_buyBtn = new F_button(m_mainView["fla_mcMonthCard"]["fla_btnGPCardBuy"]);
         m_buyBtn.addEventListener("click",onBuyMonthCard);
         if(m_isOpen)
         {
            openPanel();
         }
      }
      
      private function onBuyMonthCard(param1:MouseEvent) : void
      {
         var _loc2_:VipEvent = new VipEvent("CLICK_BUY",1);
         Global.g_LocalEvents.dispatchEvent(_loc2_);
         closePanel();
      }
      
      override public function openPanel() : void
      {
         super.openPanel();
         if(!m_isComplete)
         {
            if(!m_isLoading)
            {
               init();
            }
            return;
         }
         if(!m_window.isPopUp)
         {
            m_window.move(300,160);
            m_window.show();
         }
      }
      
      override public function closePanel() : void
      {
         super.closePanel();
         if(!m_isComplete)
         {
            return;
         }
         if(m_window.isPopUp)
         {
            m_window.hide();
         }
      }
   }
}

