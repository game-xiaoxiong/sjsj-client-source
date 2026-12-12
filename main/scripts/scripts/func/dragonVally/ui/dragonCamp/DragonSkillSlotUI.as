package func.dragonVally.ui.dragonCamp
{
   import data.GameData;
   import data.skill.SkillData;
   import flash.display.MovieClip;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   
   public class DragonSkillSlotUI
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_skillData:SkillData;
      
      private var m_grid:F_absGrid;
      
      private var m_skillId:int;
      
      private var m_mcTip:F_itemTip;
      
      public function DragonSkillSlotUI(param1:MovieClip, param2:int)
      {
         var _loc3_:String = null;
         super();
         m_content = param1;
         m_index = param2;
         m_grid = new F_absGrid(param2,m_content["fla_mcGrid"]);
         m_mcTip = new F_itemTip(m_content["fla_mcTip"]);
         m_grid.tipEnabled = false;
         switch(param2 - 1)
         {
            case 0:
               _loc3_ = "流星火雨";
               m_skillId = 25300201;
               break;
            case 1:
               _loc3_ = "波纹";
               m_skillId = 20680201;
               break;
            case 2:
               _loc3_ = "荆天棘地";
               m_skillId = 10210201;
               break;
            case 3:
               _loc3_ = "暴风雪";
               m_skillId = 5055002;
         }
         m_mcTip.tipContent = _loc3_;
         m_skillData = GameData.g_skillAll.getSkill(m_skillId);
         m_grid.addOrUpdateIcon(m_skillData,6,false);
      }
   }
}

