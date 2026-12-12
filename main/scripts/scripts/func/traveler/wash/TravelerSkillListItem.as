package func.traveler.wash
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.traveler.TravelerControll;
   import uiComponent.text.F_label;
   
   public class TravelerSkillListItem
   {
      
      private var m_content:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_mcMask:MovieClip;
      
      private var m_mcSelect:MovieClip;
      
      private var m_index:int;
      
      public function TravelerSkillListItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtName = new F_label(m_content["fla_skillTxt"] as TextField);
         m_mcMask = m_content["fla_skillBg1"] as MovieClip;
         m_mcSelect = m_content["fla_skillBg2"] as MovieClip;
      }
      
      public function resetData(param1:int, param2:int) : void
      {
         if(param2 == 0)
         {
            resetView();
            return;
         }
         m_content.visible = true;
         m_mcMask.visible = m_index == 1;
         m_mcSelect.visible = m_index > 1;
         m_txtName.text = TravelerControll.instance.getSkillDesc(param1,param2);
      }
      
      private function resetView() : void
      {
         m_content.visible = false;
      }
      
      public function addAllListener() : void
      {
      }
      
      public function removeAllListener() : void
      {
      }
   }
}

