package wx.component
{
   import flash.events.FocusEvent;
   import flash.system.IME;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFieldType;
   import wx.component.supportClasses.TextBase;
   
   public class TextArea extends TextBase
   {
      
      private var _editable:Boolean = false;
      
      public function TextArea()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         tf.type = TextFieldType.DYNAMIC;
         tf.autoSize = TextFieldAutoSize.NONE;
         tf.wordWrap = true;
         tf.multiline = true;
         tf.border = false;
         autoSize = false;
         tf.addEventListener(FocusEvent.FOCUS_IN,this.onFocusIn);
         tf.addEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
      }
      
      override protected function commitProperties() : void
      {
         super.commitProperties();
         if(this.editable)
         {
            tf.type = TextFieldType.INPUT;
            tf.selectable = true;
         }
         else
         {
            tf.type = TextFieldType.DYNAMIC;
            tf.selectable = false;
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
      
      public function get maxChars() : int
      {
         return tf.maxChars;
      }
      
      public function set maxChars(param1:int) : void
      {
         tf.maxChars = param1;
      }
      
      private function onFocusIn(param1:FocusEvent) : void
      {
         IME.enabled = true;
      }
      
      private function onFocusOut(param1:FocusEvent) : void
      {
         IME.enabled = false;
      }
   }
}

