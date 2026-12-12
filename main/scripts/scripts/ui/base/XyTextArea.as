package ui.base
{
   import ui.skin.TextAreaSkin;
   import wx.component.TextArea;
   
   public class XyTextArea extends TextArea
   {
      
      public function XyTextArea()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         skin = TextAreaSkin;
      }
   }
}

