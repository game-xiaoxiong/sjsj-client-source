package ui.newSoulSkill
{
   import data.AbsIconData;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import ui.base.UIFactory;
   import ui.setting.value.GameSetMemoryData;
   import uiComponent.grid.F_GridQuick;
   import utils.ColorTool;
   
   public class ComboSkillGrid
   {
      
      private var m_content:MovieClip;
      
      private var m_id:int;
      
      private var m_grid:F_GridQuick;
      
      public function ComboSkillGrid(param1:MovieClip)
      {
         super();
         m_content = param1;
         this.initName();
      }
      
      private function initName() : void
      {
         m_grid = new F_GridQuick(this.m_id,this.m_content);
         m_grid.setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill5_keyCode));
      }
      
      public function refresh(param1:int, param2:Boolean) : void
      {
         var _loc3_:AbsIconData = null;
         m_grid.m_iconHolder.filters = null;
         var _loc4_:PropBaseData = SoulSkillControl.getInstance().getCurrentSoul().ball;
         if(param2)
         {
            m_grid.setGridText("H");
            if(!SoulSkillControl.getInstance().checkActiveHSkill(_loc4_))
            {
               m_grid.m_iconHolder.filters = ColorTool.FILTER_GREY_COLOR;
            }
            _loc3_ = GameData.g_skillAll.getSkill(param1);
         }
         else if(SoulSkillControl.getInstance().checkPeerlessBall(_loc4_))
         {
            m_grid.setGridText("F");
            if(!SoulSkillControl.getInstance().checkActivePeerlessSkill(_loc4_))
            {
               m_grid.m_iconHolder.filters = ColorTool.FILTER_GREY_COLOR;
               _loc3_ = GameData.g_skillAll.getSkill(param1);
            }
            else
            {
               _loc3_ = GameData.g_skillAll.getSkill(_loc4_.soulBallSkillArr[5]);
            }
         }
         else
         {
            m_grid.setGridText("N");
            if(!SoulSkillControl.getInstance().checkActiveSpSkill(_loc4_))
            {
               m_grid.m_iconHolder.filters = ColorTool.FILTER_GREY_COLOR;
               _loc3_ = GameData.g_skillAll.getSkill(param1);
            }
            else
            {
               _loc3_ = GameData.g_skillAll.getSkill(_loc4_.soulBallSkillArr[5]);
            }
         }
         m_grid.addOrUpdateIcon(_loc3_,1,true);
      }
   }
}

