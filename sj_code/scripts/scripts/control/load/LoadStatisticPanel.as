package control.load
{
   import control.AbsSceneManager;
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import wx.core.UIComponent;
   
   public class LoadStatisticPanel extends UIComponent
   {
      
      private var m_bg:Sprite;
      
      private var m_textField:TextField;
      
      public function LoadStatisticPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         this.layer = AbsSceneManager.LAYER_ALERT;
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.m_bg = new Sprite();
         this.m_bg.graphics.beginFill(0,0.5);
         this.m_bg.graphics.drawRect(0,0,300,150);
         this.m_bg.graphics.endFill();
         this.addChild(this.m_bg);
         this.m_textField = new TextField();
         this.m_textField.x = 5;
         this.m_textField.y = 5;
         var _loc1_:TextFormat = new TextFormat(null,null,16777215,true);
         this.m_textField.defaultTextFormat = _loc1_;
         this.m_textField.width = 280;
         this.m_textField.height = 130;
         this.addChild(this.m_textField);
         this.m_textField.mouseWheelEnabled = true;
         this.m_textField.text = "";
      }
      
      public function addInfo(param1:String) : void
      {
         this.m_textField.appendText(param1);
         if(this.m_textField.textHeight > this.m_textField.height)
         {
            this.m_textField.y = 135 - this.m_textField.textHeight;
            this.m_textField.height = this.m_textField.textHeight + 5;
         }
      }
      
      public function clear() : void
      {
         this.m_textField.text = "";
         this.m_textField.y = 135 - this.m_textField.textHeight;
      }
   }
}

