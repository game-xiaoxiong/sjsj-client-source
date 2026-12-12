package ui.profile.pk3v3
{
   import flash.display.Bitmap;
   import ui.base.UIFactory;
   import ui.profile.HpProgressBar;
   import wx.core.UIComponent;
   
   public class PK3v3HpMp extends UIComponent
   {
      
      private var m_HPBar:HpProgressBar;
      
      private var m_backGround:Bitmap;
      
      public function PK3v3HpMp()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_HPBar = new HpProgressBar();
         m_HPBar.setBar(UIFactory.getBitmap("SJ_PK3v3_HpProgressBar"));
         m_HPBar.x = 6;
         m_HPBar.y = 28;
         m_backGround = UIFactory.getBitmap("SJ_PK3v3_ProfileFrame");
         addElement(m_backGround);
         addElement(m_HPBar);
      }
      
      public function updateHp(param1:int, param2:int, param3:Boolean = true) : void
      {
         if(param1 < 0)
         {
            param1 = 0;
         }
         m_HPBar.maxValue = param2;
         if(param3)
         {
            m_HPBar.minusHp = param1;
         }
         else
         {
            m_HPBar.setNowHp(param1);
         }
      }
   }
}

