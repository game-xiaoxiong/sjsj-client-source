package uiComponent.text
{
   import flash.text.TextField;
   import flash.text.TextFormat;
   import uiComponent.F_displayPlugin;
   
   public class F_textBase extends F_displayPlugin
   {
      
      protected var m_text:TextField;
      
      private var m_textColor:uint;
      
      public function F_textBase(param1:TextField)
      {
         var _loc2_:TextFormat = null;
         this.m_text = param1;
         this.m_text.mouseWheelEnabled = false;
         if(this.m_text.text.indexOf("B=T") != -1)
         {
            _loc2_ = this.m_text.defaultTextFormat;
            _loc2_.bold = true;
            this.m_text.defaultTextFormat = _loc2_;
            this.m_text.text = "";
         }
         super(param1);
         if(!param1)
         {
            throw Error("TextField不能为空");
         }
      }
      
      public function set textColor(param1:uint) : void
      {
         this.m_textColor = param1;
         this.m_text.textColor = param1;
      }
      
      public function set bold(param1:Object) : void
      {
         var _loc2_:TextFormat = this.m_text.defaultTextFormat;
         _loc2_.bold = param1;
         this.m_text.defaultTextFormat = _loc2_;
      }
      
      public function set multiline(param1:Boolean) : void
      {
         this.m_text.multiline = param1;
      }
      
      public function get textField() : TextField
      {
         return this.m_text;
      }
      
      public function set text(param1:String) : void
      {
         this.m_text.text = param1;
      }
      
      public function get text() : String
      {
         return this.m_text.text;
      }
      
      public function set htmlText(param1:String) : void
      {
         this.m_text.htmlText = param1;
      }
      
      public function get htmlText() : String
      {
         return this.m_text.htmlText;
      }
      
      public function set width(param1:Number) : void
      {
         this.m_text.width = param1;
      }
   }
}

