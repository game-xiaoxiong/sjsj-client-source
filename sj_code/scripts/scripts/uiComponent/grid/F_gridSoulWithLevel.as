package uiComponent.grid
{
   import cfg.Global;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import uiComponent.text.F_label;
   
   public class F_gridSoulWithLevel extends F_absGridSoul
   {
      
      protected var m_level:F_label;
      
      public function F_gridSoulWithLevel(param1:MovieClip)
      {
         super(param1);
      }
      
      override protected function initUI() : void
      {
         super.initUI();
         this.m_level = new F_label(m_grid["fla_textLevel"]);
         Global.g_LocalEvents.addEventListener(LocalEvent.SOUL_LEVEL_CHANGED,this.updateLevel);
      }
      
      override public function update(param1:SoulSlotData) : void
      {
         if(!param1 || param1.itemId == 0)
         {
            this.clear();
            return;
         }
         super.update(param1);
         this.updateLevel();
      }
      
      private function updateLevel(param1:LocalEvent = null) : void
      {
         if(!m_data || !m_data.ball)
         {
            return;
         }
         this.m_level.text = "Lv." + m_data.ball.soulBallLv;
      }
      
      override public function clear() : void
      {
         super.clear();
         this.m_level.text = "";
      }
   }
}

