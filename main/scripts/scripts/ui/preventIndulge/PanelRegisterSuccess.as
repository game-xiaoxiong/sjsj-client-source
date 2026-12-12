package ui.preventIndulge
{
   import cfg.GlobalResource;
   import control.GameStateControl;
   import control.ui.UILoginControl;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.base.XyTextButton;
   import ui.base.XyTitleWindow;
   
   public class PanelRegisterSuccess extends XyTitleWindow
   {
      
      private var m_textField:TextField;
      
      private var m_bgImg:DisplayObject;
      
      private var m_cancel:XyTextButton;
      
      private var m_success:Boolean;
      
      public function PanelRegisterSuccess()
      {
         super();
         this.hasMask = true;
         init();
      }
      
      private function init() : void
      {
         this.title = "信息认证成功";
         this.layer = 9;
         this.setToDefaultPosition();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_textField = new TextField();
         m_textField.text = "default text!";
         m_textField.width = 240;
         m_textField.textColor = 0;
         m_textField.wordWrap = true;
         m_bgImg = GlobalResource.getDisplayObject(GlobalResource.TEXTAREA);
         m_cancel = new XyTextButton();
         m_cancel.labelText = "我知道了";
         m_cancel.setActualSize(60,20);
         this.addChild(m_bgImg);
         this.addChild(m_textField);
         this.addChild(m_cancel);
         m_cancel.addEventListener("click",this.onClose);
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
      }
      
      public function setToDefaultPosition() : void
      {
         this.x = 450;
         this.y = 150;
      }
      
      public function autoSize() : void
      {
         this.setActualSize(320,this.m_bgImg.height + m_cancel.height + 100);
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         if(GameStateControl.getInstance().currentStateType != 6 && m_success)
         {
            UILoginControl.getInstance().returnLogin();
         }
         PreventIndulgeControl.getInstance().closeRegisterSuccessPanel();
      }
      
      private function resetPanelPosition() : void
      {
         m_textField.x = 35;
         m_textField.y = 55;
         m_textField.height = m_textField.textHeight + 4;
         if(m_bgImg)
         {
            m_bgImg.width = m_textField.width + 10;
            m_bgImg.height = m_textField.textHeight + 10;
            m_bgImg.x = m_textField.x - 5;
            m_bgImg.y = m_textField.y - 5;
         }
         this.m_cancel.move(120,m_bgImg.y + m_bgImg.height + 17);
      }
      
      public function setPanelTextMode(param1:Boolean) : void
      {
         this.title = "信息认证成功";
         this.m_cancel.labelText = "我知道了";
         m_success = true;
         if(param1)
         {
            this.m_textField.text = "您的防沉迷系统认证结果为未成年人，将受到防沉迷限制，请合理安排游戏时间。";
         }
         else
         {
            this.m_textField.text = "您的防沉迷身份认证结果为成年人，不会受到防沉迷限制，祝您游戏愉快。";
         }
         resetPanelPosition();
         this.autoSize();
      }
      
      public function setToUnsuccessMode(param1:String) : void
      {
         this.title = "信息认证失败";
         this.m_textField.text = param1;
         this.m_cancel.labelText = "确定";
         m_success = false;
         resetPanelPosition();
         this.autoSize();
      }
   }
}

