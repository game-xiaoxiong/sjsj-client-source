package uiComponent.button
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.F_displayPlugin;
   
   public class MySimpleButton extends F_displayPlugin
   {
      
      private var _m_button:MovieClip;
      
      private var _m_tag:Object;
      
      private var _m_text:String;
      
      private var _m_x:Number;
      
      private var _m_y:Number;
      
      private var _visible:Boolean;
      
      private var m_textField:TextField;
      
      public function MySimpleButton(param1:MovieClip)
      {
         super(param1);
         this.m_button = param1;
         this.m_textField = this.m_button["fla_mcBtnLab"] as TextField;
         this.m_textField.mouseEnabled = false;
      }
      
      public function get m_button() : MovieClip
      {
         return this._m_button;
      }
      
      public function set m_button(param1:MovieClip) : void
      {
         this._m_button = param1;
      }
      
      public function get m_tag() : Object
      {
         return this._m_tag;
      }
      
      public function set m_tag(param1:Object) : void
      {
         this._m_tag = param1;
      }
      
      public function get m_text() : String
      {
         return this.m_textField.text;
      }
      
      public function set m_text(param1:String) : void
      {
         this.m_textField.text = param1;
      }
      
      public function get m_x() : Number
      {
         return this.m_button.x;
      }
      
      public function set m_x(param1:Number) : void
      {
         this.m_button.x = param1;
      }
      
      public function get m_y() : Number
      {
         return this.m_button.y;
      }
      
      public function set m_y(param1:Number) : void
      {
         this.m_button.y = param1;
      }
      
      override public function get visible() : Boolean
      {
         return this.m_button.visible;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         this.m_button.visible = param1;
      }
   }
}

