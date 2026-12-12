package wx.component
{
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import wx.component.supportClasses.TextBase;
   
   public class Text extends TextBase
   {
      
      private var _leading:int;
      
      public function Text()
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
      }
      
      public function get textWidth() : int
      {
         return tf.textWidth;
      }
      
      public function get textHeight() : int
      {
         return tf.textHeight;
      }
      
      public function get leading() : int
      {
         return this._leading;
      }
      
      public function set leading(param1:int) : void
      {
         this._leading = param1;
         var _loc2_:TextFormat = tf.getTextFormat();
         _loc2_.leading = this._leading;
         tf.setTextFormat(_loc2_);
      }
   }
}

