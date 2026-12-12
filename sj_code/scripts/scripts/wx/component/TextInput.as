package wx.component
{
   import cfg.Global;
   import flash.events.FocusEvent;
   import flash.events.MouseEvent;
   import flash.system.IME;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import wx.component.supportClasses.TextBase;
   
   public class TextInput extends TextBase
   {
      
      private var _editable:Boolean = true;
      
      private var _textAlign:String;
      
      public function TextInput()
      {
         super();
         autoSize = false;
         selectable = true;
         addEventListener(MouseEvent.MOUSE_DOWN,this.downHandler);
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         tf.type = TextFieldType.INPUT;
         tf.autoSize = TextFieldAutoSize.NONE;
         tf.wordWrap = false;
         tf.multiline = false;
         tf.border = false;
         tf.addEventListener(FocusEvent.FOCUS_IN,this.onFocusIn);
         tf.addEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
      }
      
      override protected function measure() : void
      {
         super.measure();
      }
      
      override protected function commitProperties() : void
      {
         if(this.editable)
         {
            tf.type = TextFieldType.INPUT;
            selectable = true;
         }
         else
         {
            tf.type = TextFieldType.DYNAMIC;
            selectable = false;
         }
         super.commitProperties();
      }
      
      private function downHandler(param1:MouseEvent) : void
      {
         if(this.editable == true)
         {
            this.setFocus(true);
         }
         else
         {
            this.setFocus(false);
         }
      }
      
      public function get editable() : Boolean
      {
         return this._editable;
      }
      
      public function set editable(param1:Boolean) : void
      {
         this._editable = param1;
         invalidateProperties();
      }
      
      public function get displayAsPassword() : Boolean
      {
         return tf.displayAsPassword;
      }
      
      public function set displayAsPassword(param1:Boolean) : void
      {
         tf.displayAsPassword = param1;
      }
      
      public function get maxChars() : int
      {
         return tf.maxChars;
      }
      
      public function set maxChars(param1:int) : void
      {
         tf.maxChars = param1;
      }
      
      public function get restrict() : String
      {
         return tf.restrict;
      }
      
      public function set restrict(param1:String) : void
      {
         tf.restrict = param1;
      }
      
      public function get textAlign() : String
      {
         return tf.getTextFormat().align;
      }
      
      public function set textAlign(param1:String) : void
      {
         this._textAlign = param1;
         var _loc2_:TextFormat = tf.defaultTextFormat;
         _loc2_.align = param1;
         tf.setTextFormat(_loc2_);
         tf.defaultTextFormat = _loc2_;
      }
      
      public function get selectionBeginIndex() : int
      {
         return tf.selectionBeginIndex;
      }
      
      public function get selectionEndIndex() : int
      {
         return tf.selectionEndIndex;
      }
      
      public function setSelection(param1:int, param2:int) : void
      {
         this.setFocus(true);
         tf.setSelection(param1,param2);
      }
      
      override public function setFocus(param1:Boolean) : void
      {
         if(param1)
         {
            Global.g_Stage.focus = tf;
         }
         else
         {
            Global.g_Stage.focus = null;
         }
      }
      
      private function onFocusIn(param1:FocusEvent) : void
      {
         IME.enabled = true;
      }
      
      protected function onFocusOut(param1:FocusEvent) : void
      {
         IME.enabled = false;
      }
   }
}

