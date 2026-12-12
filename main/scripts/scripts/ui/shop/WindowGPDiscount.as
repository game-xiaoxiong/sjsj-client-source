package ui.shop
{
   import cfg.Global;
   import control.mall.MallData;
   import cookie.CacheData;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.mallActivity.MallMainViewControl;
   import uiComponent.button.F_button;
   import uiComponent.checkBox.CheckBoxProxy;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import utils.DateManage;
   
   public class WindowGPDiscount extends F_window
   {
      
      private var m_mallData:MallData;
      
      private var m_btnNo:F_button;
      
      private var m_textDescribe:F_label;
      
      private var m_textTip:TextField;
      
      private var m_mcCheckBox:CheckBoxProxy;
      
      private var m_btnYes:F_button;
      
      public function WindowGPDiscount(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_barType = 2;
         m_layer = 9;
         m_resourceList = ["Mall_Main_Res"];
      }
      
      public function setMallData(param1:MallData) : void
      {
         m_mallData = param1;
         this.update();
      }
      
      override public function show() : void
      {
         this.x = 300;
         this.y = 100;
         super.show();
         this.update();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("MallMainRes_GPDiscount_Mc") as MovieClip;
         m_btnNo = new F_button(m_mainView["fla_btnNo"] as SimpleButton);
         m_textDescribe = new F_label(m_mainView["fla_textDescribe"] as TextField);
         m_textTip = m_mainView["fla_textTip"] as TextField;
         m_mcCheckBox = new CheckBoxProxy(m_mainView["fla_mcCheckBox"] as MovieClip);
         m_mcCheckBox.select = false;
         m_btnYes = new F_button(m_mainView["fla_btnYes"] as SimpleButton);
         m_btnYes.addEventListener("click",onYes);
         m_btnNo.addEventListener("click",onNo);
         super.createChildren();
         this.update();
      }
      
      private function onYes(param1:MouseEvent) : void
      {
         MallMainViewControl.getInstance().openToTab(5,1);
         this.windowClose();
      }
      
      private function onNo(param1:MouseEvent) : void
      {
         ShopControl.getInstance().checkAndOpenBuyWindow(m_mallData,false);
         this.windowClose();
      }
      
      override public function destroy() : void
      {
         if(m_mcCheckBox.select)
         {
            CacheData.getInstance().notOpenGPDiscount = DateManage.getInstance().getTime().time / 1000;
         }
         super.destroy();
      }
      
      public function update() : void
      {
         if(!this.m_loadCompleted)
         {
            return;
         }
         if(!this.isPopUp)
         {
            return;
         }
         if(!this.m_mallData)
         {
            return;
         }
         this.m_textTip.text = "GP剩余天数:" + GameData.me.vipDays;
         this.m_textDescribe.htmlText = "<p>4月4日-4月17日期间，</p><p><font color=\'#ff0000\'>GP剩余天数≥30天</font>，购买[" + this.m_mallData.prop.name + "]<font color=\'#ff0000\'>八折</font>，购买套装再送城池背景卡。是否要进入GP折扣区购物？</p>";
      }
   }
}

