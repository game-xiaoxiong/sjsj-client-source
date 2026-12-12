package ui.conquer
{
   import cfg.Global;
   import flash.display.Bitmap;
   import wx.core.UIComponent;
   
   public class ConquerEvaluateMask extends UIComponent
   {
      
      private var m_backGround:Bitmap;
      
      public function ConquerEvaluateMask()
      {
         super();
         m_backGround = new Bitmap(Global.g_ResourcesManager.getResForBitmap("Fla_ConquerBackground_Png"));
         this.addChild(m_backGround);
      }
   }
}

