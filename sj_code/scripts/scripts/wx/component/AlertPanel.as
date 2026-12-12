package wx.component
{
   import control.prompt.Alert;
   import control.prompt.IPromptMessage;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import ui.PopUpControl;
   import ui.skin.ButtonSkin;
   import wx.events.CloseEvent;
   
   public class AlertPanel extends TitleWindow
   {
      
      private var m_textField:TextField;
      
      private var m_buttons:Array = [];
      
      private var m_messageChanged:Boolean = false;
      
      public var m_buttonFlags:uint = 4;
      
      private var m_yesLabel:String = "是";
      
      private var m_noLabel:String = "否";
      
      private var m_okLabel:String = "确定";
      
      private var m_cancelLabel:String = "取消";
      
      private var m_message:String = "";
      
      public var m_promptMessage:IPromptMessage;
      
      private var textWidth:int;
      
      private var textHeight:int;
      
      public function AlertPanel(param1:uint)
      {
         this.m_buttonFlags = param1;
         super();
      }
      
      public function get yesLabel() : String
      {
         return this.m_yesLabel;
      }
      
      public function set yesLabel(param1:String) : void
      {
         this.m_yesLabel = param1;
         this.changeButtonLabel(param1,"YES");
      }
      
      public function get noLabel() : String
      {
         return this.m_noLabel;
      }
      
      public function set noLabel(param1:String) : void
      {
         this.m_noLabel = param1;
         this.changeButtonLabel(param1,"NO");
      }
      
      public function get okLabel() : String
      {
         return this.m_okLabel;
      }
      
      public function set okLabel(param1:String) : void
      {
         this.m_okLabel = param1;
         this.changeButtonLabel(param1,"OK");
      }
      
      public function get cancelLabel() : String
      {
         return this.m_cancelLabel;
      }
      
      public function set cancelLabel(param1:String) : void
      {
         this.m_cancelLabel = param1;
         this.changeButtonLabel(param1,"CANCEL");
      }
      
      public function get message() : String
      {
         return this.m_message;
      }
      
      public function set message(param1:String) : void
      {
         this.m_message = param1;
         this.m_messageChanged = true;
         invalidateProperties();
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:String = null;
         var _loc2_:Button = null;
         super.createChildren();
         this.m_textField = new TextField();
         this.m_textField.selectable = false;
         this.m_textField.autoSize = TextFieldAutoSize.LEFT;
         this.m_textField.textColor = 16777215;
         this.m_textField.text = "";
         addChild(this.m_textField);
         if(Boolean(this.m_buttonFlags & Alert.OK))
         {
            _loc1_ = this.m_okLabel;
            _loc2_ = this.createButton(_loc1_,"OK");
         }
         if(Boolean(this.m_buttonFlags & Alert.YES))
         {
            _loc1_ = this.m_yesLabel;
            _loc2_ = this.createButton(_loc1_,"YES");
         }
         if(Boolean(this.m_buttonFlags & Alert.NO))
         {
            _loc1_ = this.m_noLabel;
            _loc2_ = this.createButton(_loc1_,"NO");
         }
         if(Boolean(this.m_buttonFlags & Alert.CANCEL))
         {
            _loc1_ = this.m_cancelLabel;
            _loc2_ = this.createButton(_loc1_,"CANCEL");
         }
      }
      
      override protected function commitProperties() : void
      {
         super.commitProperties();
         if(this.m_messageChanged)
         {
            this.m_messageChanged = false;
            this.m_textField.htmlText = this.m_message;
         }
         invalidateSize();
         invalidateDisplayList();
      }
      
      override protected function measure() : void
      {
         super.measure();
         this.textWidth = this.m_textField.textWidth + 4;
         this.textHeight = this.m_textField.textHeight + 4;
         measuredWidth = 216;
         if(this.textWidth < 216)
         {
            this.m_textField.multiline = false;
            this.m_textField.wordWrap = false;
            measuredHeight = this.textHeight + this.m_buttons[0].height + 3 * 8;
         }
         else
         {
            this.m_textField.wordWrap = true;
            this.m_textField.multiline = true;
            this.m_textField.width = measuredWidth;
            this.textWidth = measuredWidth;
            this.textHeight = this.m_textField.textHeight + 4;
            measuredHeight = this.m_textField.textHeight + 4 + Button(this.m_buttons[0]).height + 3 * 8;
         }
         if(Boolean(m_skinInstance))
         {
            measuredWidth += m_skinInstance.edgeMetrics.left + m_skinInstance.edgeMetrics.right;
            measuredHeight += m_skinInstance.edgeMetrics.top + m_skinInstance.edgeMetrics.bottom;
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:int = 0;
         super.updateDisplayList(param1,param2);
         if(Boolean(m_skinInstance))
         {
            _loc3_ = param2 - Button(this.m_buttons[0]).height - m_skinInstance.edgeMetrics.bottom;
            _loc4_ = this.m_buttons.length * (this.m_buttons[0].width + 8) - 8;
            _loc5_ = Math.round((param1 - _loc4_) / 2);
            _loc6_ = 0;
            while(_loc6_ < this.m_buttons.length)
            {
               this.m_buttons[_loc6_].move(_loc5_,_loc3_);
               this.m_buttons[_loc6_].tabIndex = _loc6_ + 1;
               _loc5_ = _loc5_ + this.m_buttons[_loc6_].width + 8;
               _loc6_++;
            }
            this.m_textField.x = (param1 - this.textWidth) / 2;
            this.m_textField.y = (param2 - this.textHeight) / 2;
            this.m_textField.width = Math.min(this.textWidth,216);
            this.m_textField.height = this.textHeight;
         }
         else
         {
            this.m_textField.width = param1;
            this.m_textField.x = 0;
            this.m_textField.y = 0;
         }
      }
      
      private function createButton(param1:String, param2:String) : Button
      {
         var _loc3_:Button = new Button();
         _loc3_.name = param2;
         _loc3_.skin = ButtonSkin;
         _loc3_.labelText = param1;
         _loc3_.textColor = 16777215;
         _loc3_.fontSize = 12;
         _loc3_.addEventListener(MouseEvent.CLICK,this.clickHandler);
         _loc3_.addEventListener(KeyboardEvent.KEY_DOWN,this.keyDownHandler);
         _loc3_.owner = parent;
         addChild(_loc3_);
         _loc3_.setActualSize(50,22);
         this.m_buttons.push(_loc3_);
         return _loc3_;
      }
      
      private function changeButtonLabel(param1:String, param2:String) : void
      {
         var _loc3_:Button = null;
         for each(_loc3_ in this.m_buttons)
         {
            if(_loc3_.name == param2)
            {
               _loc3_.labelText = param1;
            }
         }
      }
      
      protected function keyDownHandler(param1:KeyboardEvent) : void
      {
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:String = Button(param1.currentTarget).name;
         var _loc3_:AlertPanel = AlertPanel(param1.currentTarget.parent);
         var _loc4_:CloseEvent = new CloseEvent(CloseEvent.CLOSE);
         _loc3_.visible = false;
         if(_loc2_ == "YES")
         {
            _loc4_.detail = Alert.YES;
         }
         else if(_loc2_ == "NO")
         {
            _loc4_.detail = Alert.NO;
         }
         else if(_loc2_ == "OK")
         {
            _loc4_.detail = Alert.OK;
         }
         else if(_loc2_ == "CANCEL")
         {
            _loc4_.detail = Alert.CANCEL;
         }
         _loc3_.dispatchEvent(_loc4_);
         PopUpControl.removePopUp(_loc3_);
      }
   }
}

