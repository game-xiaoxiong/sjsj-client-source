package ui.base
{
   import ui.skin.CheckBoxSkin;
   import wx.component.CheckBox;
   
   public class XyCheckBox extends CheckBox
   {
      
      public function XyCheckBox()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         skin = CheckBoxSkin;
         buttonMode = true;
         textColor = 0;
      }
   }
}

