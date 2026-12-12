package ui
{
   import wx.core.UIComponent;
   
   public class WindowNotClose extends UIComponent
   {
      
      public function WindowNotClose()
      {
         super();
         closeByEsc = false;
      }
   }
}

