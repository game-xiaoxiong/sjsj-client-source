package ui.base
{
   import ui.skin.TextInputSkin;
   import wx.component.TextInput;
   
   public class XyTextInput extends TextInput
   {
      
      public function XyTextInput()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         skin = TextInputSkin;
      }
   }
}

