package wx.component
{
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import wx.component.supportClasses.TextBase;
   
   public class Label extends TextBase
   {
      
      private var m_textAlign:String;
      
      private var m_bold:Boolean;
      
      public function Label()
      {
         super();
         mouseChildren = false;
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         tf.type = TextFieldType.DYNAMIC;
         tf.autoSize = TextFieldAutoSize.NONE;
         tf.wordWrap = false;
         tf.multiline = false;
         tf.border = false;
         tf.alwaysShowSelection = false;
         tf.tabEnabled = false;
         tf.selectable = false;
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
         return this.m_textAlign;
      }
      
      public function set textAlign(param1:String) : void
      {
         this.m_textAlign = param1;
         var _loc2_:TextFormat = tf.defaultTextFormat;
         _loc2_.align = param1;
         tf.setTextFormat(_loc2_);
         tf.defaultTextFormat = _loc2_;
      }
      
      public function get bold() : Boolean
      {
         return this.m_bold;
      }
      
      public function set bold(param1:Boolean) : void
      {
         this.m_bold = param1;
         var _loc2_:TextFormat = tf.defaultTextFormat;
         _loc2_.bold = param1;
         tf.setTextFormat(_loc2_);
         tf.defaultTextFormat = _loc2_;
      }
      
      public function setBorder(param1:uint) : void
      {
         tf.border = true;
         tf.borderColor = param1;
      }
      
      public function setWrap() : void
      {
         tf.multiline = true;
         tf.wordWrap = true;
      }
   }
}

