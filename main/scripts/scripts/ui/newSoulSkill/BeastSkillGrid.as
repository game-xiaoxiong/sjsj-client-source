package ui.newSoulSkill
{
   import data.AbsIconData;
   import data.GameData;
   import flash.display.MovieClip;
   import ui.base.UIFactory;
   import ui.setting.value.GameSetMemoryData;
   import uiComponent.grid.F_GridQuick;
   
   public class BeastSkillGrid
   {
      
      private var m_content:MovieClip;
      
      private var m_id:int;
      
      private var m_grid:F_GridQuick;
      
      public function BeastSkillGrid(param1:MovieClip)
      {
         super();
         m_content = param1;
         this.initName();
      }
      
      private function initName() : void
      {
         m_grid = new F_GridQuick(this.m_id,this.m_content);
         m_grid.setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill6_keyCode));
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:AbsIconData = null;
         _loc2_ = GameData.g_skillAll.getSkill(param1);
         m_grid.addOrUpdateIcon(_loc2_,1,true);
         m_grid.m_iconHolder.filters = null;
      }
   }
}

