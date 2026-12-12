package ui.shop
{
   import cfg.Global;
   import control.gp.GPControl;
   import control.mall.MallData;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class WindowGPNotEnough extends F_window
   {
      
      private var m_mallData:MallData;
      
      private var m_textDescribe:F_label;
      
      private var m_textTip:TextField;
      
      private var m_btnOK:F_button;
      
      public function WindowGPNotEnough(param1:MovieClip = null)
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
         m_mainView = Global.g_ResourcesManager.getResForDisObj("MallMainRes_GPNotEnough_Mc") as MovieClip;
         m_textDescribe = new F_label(m_mainView["fla_textDescribe"] as TextField);
         m_textTip = m_mainView["fla_textTip"] as TextField;
         m_btnOK = new F_button(m_mainView["fla_btnOk"] as SimpleButton);
         m_btnOK.addEventListener("click",onOK);
         super.createChildren();
         this.update();
      }
      
      private function onOK(param1:MouseEvent) : void
      {
         GPControl.getInstance().openQuickPayPanel();
         this.windowClose();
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
         this.m_textDescribe.htmlText = "<p><font color=\'#ff0000\'>GP剩余天数≥30天</font>，购买[" + this.m_mallData.prop.name + "]八折。</p>";
      }
   }
}

