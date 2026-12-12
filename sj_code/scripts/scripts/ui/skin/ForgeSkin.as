package ui.skin
{
   import control.load.ResetBitmap;
   import wx.core.ISkin;
   
   public class ForgeSkin extends PanelSkin implements ISkin
   {
      
      private var m_bg:ResetBitmap;
      
      public function ForgeSkin()
      {
         super();
         this.m_bg = new ResetBitmap("scene_ui_duanzao");
         addChildAt(this.m_bg,0);
         this.m_bg.x = -68;
         this.m_bg.y = -119;
         mouseEnabled = false;
         mouseChildren = false;
      }
   }
}

