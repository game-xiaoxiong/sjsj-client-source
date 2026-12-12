package ui.fieldGuide
{
   import flash.display.MovieClip;
   import wx.core.UIComponent;
   
   public class ClothesPanel extends UIComponent
   {
      
      private var m_view:MovieClip;
      
      public function ClothesPanel(param1:MovieClip)
      {
         super();
         this.m_view = param1;
      }
      
      public function openOrClosePanel(param1:Boolean) : void
      {
         this.m_view.visible = param1;
      }
   }
}

