package wx.component
{
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import wx.component.supportClasses.TextBase;
   
   public class WrapLabel extends TextBase
   {
      
      private var _textAlign:String;
      
      private var _bold:Boolean;
      
      public function WrapLabel()
      {
         super();
         mouseChildren = false;
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         tf.autoSize = TextFieldAutoSize.NONE;
         tf.alwaysShowSelection = false;
         tf.wordWrap = true;
         tf.tabEnabled = false;
         tf.selectable = false;
         tf.type = "dynamic";
      }
      
      public function get textWidth() : int
      {
         return tf.textWidth;
      }
      
      public function get textHeight() : int
      {
         return tf.textHeight;
      }
      
      public function get textAlign() : String
      {
         return this._textAlign;
      }
      
      public function set textAlign(param1:String) : void
      {
         this._textAlign = param1;
         var _loc2_:TextFormat = tf.defaultTextFormat;
         _loc2_.align = param1;
         tf.setTextFormat(_loc2_);
         tf.defaultTextFormat = _loc2_;
      }
      
      public function get bold() : Boolean
      {
         return this._bold;
      }
      
      public function set bold(param1:Boolean) : void
      {
         this._bold = param1;
         var _loc2_:TextFormat = tf.defaultTextFormat;
         _loc2_.bold = param1;
         tf.setTextFormat(_loc2_);
         tf.defaultTextFormat = _loc2_;
      }
      
      public function setBorder(param1:uint) : void
      {
         this.tf.border = true;
         this.tf.borderColor = param1;
      }
   }
}

