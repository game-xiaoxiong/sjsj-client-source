package func.superEvolution
{
   import data.GameData;
   import data.skill.SkillData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class OneEvolutionSelectSkillItem
   {
      
      private var m_content:MovieClip;
      
      private var m_skillIcon:F_absGrid;
      
      private var m_textSkillName:F_label;
      
      private var m_textSkillDesc:F_label;
      
      public function OneEvolutionSelectSkillItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_skillIcon = new F_absGrid(0,m_content["fla_mcSkillIcon"] as MovieClip);
         m_textSkillName = new F_label(m_content["fla_textSkillName"] as TextField);
         m_textSkillDesc = new F_label(m_content["fla_textSkillDesc"] as TextField);
      }
      
      public function setSkillId(param1:int) : void
      {
         var _loc2_:SkillData = GameData.g_skillAll.getSkill(param1);
         m_skillIcon.addOrUpdateIcon(_loc2_);
         if(_loc2_)
         {
            m_textSkillName.text = _loc2_.name;
            m_textSkillDesc.htmlText = _loc2_.learnItem.skillDesc;
         }
      }
   }
}

