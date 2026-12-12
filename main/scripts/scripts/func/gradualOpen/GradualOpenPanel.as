package func.gradualOpen
{
   import cfg.Global;
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class GradualOpenPanel extends F_window
   {
      
      private var m_data:OneOpenItem;
      
      private var m_btnOK:SimpleButton;
      
      private var m_iconHolder:MovieClip;
      
      private var m_bitmapFunc:ResetBitmap;
      
      private var m_txtFuncName:F_label;
      
      private var m_isBtnClicked:Boolean;
      
      public function GradualOpenPanel()
      {
         super();
         layer = 10;
         m_barType = 2;
         hasMask = true;
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_GradualOpen_Mc") as MovieClip;
         m_btnOK = m_mainView["fla_btnOK"] as SimpleButton;
         m_iconHolder = m_mainView["fla_mcIconHolder"] as MovieClip;
         m_bitmapFunc = new ResetBitmap();
         m_iconHolder.addChild(m_bitmapFunc);
         m_txtFuncName = new F_label(m_mainView["fla_txtFuncName"] as TextField);
         var _loc1_:TextFormat = m_txtFuncName.textField.defaultTextFormat;
         _loc1_.bold = true;
         m_txtFuncName.textField.defaultTextFormat = _loc1_;
         super.createChildren();
         this.pushMovingObject(m_btnOK);
      }
      
      override public function show() : void
      {
         super.show();
         this.addInit();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.removeInit();
      }
      
      private function addInit() : void
      {
         m_btnOK.addEventListener("click",onOK);
      }
      
      private function removeInit() : void
      {
         m_btnOK.removeEventListener("click",onOK);
      }
      
      private function onOK(param1:MouseEvent) : void
      {
         if(!m_isBtnClicked)
         {
            m_isBtnClicked = true;
            GradualOpenModule.getInstance().showMovieStep1();
         }
      }
      
      public function setData(param1:OneOpenItem) : void
      {
         m_isBtnClicked = false;
         m_data = param1;
         this.refreshPage();
      }
      
      private function refreshPage() : void
      {
         if(m_data)
         {
            m_bitmapFunc.getBitmapDataByStr("Fla_GradualOpen_Btn" + m_data.openId);
            m_txtFuncName.text = m_data.describe;
         }
      }
   }
}

