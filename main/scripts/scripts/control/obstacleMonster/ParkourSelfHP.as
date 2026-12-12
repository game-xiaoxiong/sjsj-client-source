package control.obstacleMonster
{
   import cfg.Global;
   import flash.display.MovieClip;
   import wx.core.UIComponent;
   
   public class ParkourSelfHP extends UIComponent
   {
      
      private var m_HP1:MovieClip;
      
      private var m_HP2:MovieClip;
      
      private var m_HP:int;
      
      public function ParkourSelfHP()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         m_HP1 = Global.g_ResourcesManager.getResForDisObj("Fla_CompeteCount_mc") as MovieClip;
         m_HP2 = Global.g_ResourcesManager.getResForDisObj("Fla_CompeteCount_mc") as MovieClip;
         m_HP2.x = m_HP1.width;
         this.addChild(m_HP1);
         this.addChild(m_HP2);
         m_HP1.gotoAndStop(0);
         m_HP2.gotoAndStop(0);
      }
      
      public function set HP(param1:int) : void
      {
         if(m_HP != param1)
         {
            m_HP = param1;
            m_HP1.gotoAndStop(param1 + 1);
            m_HP2.gotoAndStop(param1 - 1);
         }
      }
   }
}

