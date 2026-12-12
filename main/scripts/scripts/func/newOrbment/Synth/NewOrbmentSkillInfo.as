package func.newOrbment.Synth
{
   import data.GameData;
   import data.skill.SkillData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.newOrbment.NewOrbmentControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class NewOrbmentSkillInfo
   {
      
      private var m_content:MovieClip;
      
      private var m_name:F_label;
      
      private var m_item:F_absGrid;
      
      public function NewOrbmentSkillInfo(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_name = new F_label(m_content["fla_txtName"] as TextField);
         m_item = new F_absGrid(0,m_content["fla_mcItem"] as MovieClip);
      }
      
      public function resetData(param1:int) : void
      {
         var _loc2_:SkillData = GameData.g_skillAll.getSkill(param1);
         if(_loc2_)
         {
            if(NewOrbmentControl.getInstance().getIfAwakeSkillById(_loc2_.id))
            {
               _loc2_.quality = 4;
            }
            m_item.addOrUpdateIcon(_loc2_);
            m_name.text = _loc2_.name;
         }
      }
   }
}

