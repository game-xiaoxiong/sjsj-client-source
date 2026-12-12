package ui.newSoulSkill
{
   import data.AbsIconData;
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import ui.base.UIFactory;
   import ui.setting.value.GameSetMemoryData;
   import uiComponent.grid.F_GridQuick;
   
   public class OneOrbmentSkillGrid
   {
      
      private var m_content:MovieClip;
      
      private var m_id:int;
      
      private var m_grid:F_GridQuick;
      
      public function OneOrbmentSkillGrid(param1:MovieClip)
      {
         super();
         m_content = param1;
         this.initName();
      }
      
      private function initName() : void
      {
         m_grid = new F_GridQuick(this.m_id,this.m_content);
         m_grid.setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill4_keyCode));
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:AbsIconData = null;
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(param1);
         if(_loc3_)
         {
            _loc2_ = GameData.g_skillAll.getSkill(_loc3_.ball.orbmentSkill);
            m_grid.addOrUpdateIcon(_loc2_,1,true);
         }
      }
   }
}

