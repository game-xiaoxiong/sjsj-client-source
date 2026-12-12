package func.chuochuowo.newChuoChuo.ui
{
   import cfg.Global;
   import common.php_interface.PayJs;
   import control.gp.GPControl;
   import data.ButtonLogCfg;
   import data.vip.VipEvent;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoModule;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class KaiTongGpPanel extends F_window
   {
      
      private var m_textField:F_label;
      
      private var m_btnShop:SimpleButton;
      
      public function KaiTongGpPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["KaiTongGpPanel"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.update();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_kaiTongGpPanel") as MovieClip;
         this.initName();
         super.createChildren();
      }
      
      private function initName() : void
      {
         this.m_textField = new F_label(m_mainView["fla_kaiTongText"] as TextField);
         this.m_btnShop = m_mainView["fla_GoToShopBtn"];
         this.addEvents();
         this.update();
      }
      
      private function addEvents() : void
      {
         m_btnShop.addEventListener("click",onShopClick);
      }
      
      private function onShopClick(param1:MouseEvent) : void
      {
         this.hide();
         PayJs.ShowPayView();
      }
      
      private function onSingleBtnClicked(param1:MouseEvent) : void
      {
         GPControl.getInstance().openQuickPayPanel();
         this.hide();
      }
      
      private function onKaiTongSixClicked(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.GainGP_FastBuy]));
         Global.g_LocalEvents.dispatchEvent(new VipEvent("CLICK_BUY",3));
         this.hide();
      }
      
      private function update() : void
      {
         var _loc2_:int = ChuoChuoWoModule.getInstance().funcData.charge;
         var _loc1_:int = 800 - _loc2_ % 800;
         this.m_textField.text = _loc1_ + "";
      }
   }
}

