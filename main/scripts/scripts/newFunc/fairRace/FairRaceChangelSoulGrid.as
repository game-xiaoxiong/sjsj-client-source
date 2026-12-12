package newFunc.fairRace
{
   import cfg.Global;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import uiComponent.grid.F_absGridSoul;
   import uiComponent.text.F_label;
   
   public class FairRaceChangelSoulGrid extends F_absGridSoul
   {
      
      protected var m_level:F_label;
      
      private var m_mcIndex:MovieClip;
      
      private var m_order:int;
      
      public function FairRaceChangelSoulGrid(param1:MovieClip)
      {
         super(param1);
      }
      
      override protected function initUI() : void
      {
         super.initUI();
         m_level = new F_label(m_grid["fla_textLevel"]);
         m_level.visible = false;
         m_mcIndex = m_grid["fla_mcIndex"] as MovieClip;
         Global.g_LocalEvents.addEventListener("SOUL_LEVEL_CHANGED",updateLevel);
      }
      
      override public function update(param1:SoulSlotData) : void
      {
         if(!param1 || param1.itemId == 0)
         {
            clear();
            return;
         }
         super.update(param1);
         updateLevel();
         m_avatarHolder.filters = null;
      }
      
      private function updateLevel(param1:LocalEvent = null) : void
      {
         if(!m_data || !m_data.ball)
         {
            return;
         }
         m_level.text = "Lv." + m_data.ball.soulBallLv;
      }
      
      public function updateOrder(param1:int) : void
      {
         if(!m_data || !m_data.ball)
         {
            return;
         }
         m_order = param1;
         m_mcIndex.visible = m_order > 0;
         if(m_order > 0)
         {
            m_mcIndex.gotoAndStop(m_order);
         }
      }
      
      public function getOrder() : int
      {
         return m_order;
      }
      
      override public function clear() : void
      {
         super.clear();
         m_level.text = "";
         m_mcIndex.visible = false;
      }
   }
}

