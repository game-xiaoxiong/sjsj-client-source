package control.SoulChoice
{
   import cfg.Global;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import uiComponent.grid.F_absGridSoul;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class SoulChoiceGrid extends F_absGridSoul
   {
      
      protected var m_level:F_label;
      
      private var m_mcIndex:MovieClip;
      
      private var m_mcHolder:int;
      
      private var m_mcSeleted:MovieClip;
      
      public function SoulChoiceGrid(param1:MovieClip)
      {
         super(param1);
      }
      
      override protected function initUI() : void
      {
         super.initUI();
         m_level = new F_label(m_grid["fla_textLevel"]);
         m_mcSeleted = m_grid["fla_mcGridSelectEff"];
         m_mcSeleted.visible = false;
         m_mcSeleted.enabled = false;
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
      }
      
      private function updateLevel(param1:LocalEvent = null) : void
      {
         if(!m_data || !m_data.ball)
         {
            return;
         }
         m_level.text = "Lv." + m_data.ball.soulBallLv;
      }
      
      override public function clear() : void
      {
         super.clear();
         m_level.text = "";
      }
      
      public function set seletSoul(param1:Boolean) : void
      {
         if(!m_mcSeleted)
         {
            if(param1)
            {
               m_grid.filters = [ColorTool.YELLOW_GLOWFILTER];
            }
            else
            {
               m_grid.filters = [];
            }
            return;
         }
         m_mcSeleted.visible = param1;
      }
   }
}

