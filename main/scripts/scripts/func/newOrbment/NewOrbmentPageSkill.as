package func.newOrbment
{
   import flash.display.MovieClip;
   import func.orbment.OrbmentSlotView;
   
   public class NewOrbmentPageSkill
   {
      
      private var m_content:MovieClip;
      
      private var m_viewSkill:NewOrbmentSkill;
      
      private var m_viewInlay:NewOrbmentInlay;
      
      private var m_viewSoul:OrbmentSlotView;
      
      private var m_viewAttr:NewOrbmentAttr;
      
      public function NewOrbmentPageSkill(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_viewSoul = new OrbmentSlotView(m_content["fla_mcSoulView"] as MovieClip,1);
         m_viewInlay = new NewOrbmentInlay(m_content["fla_mcInlayList"] as MovieClip);
         m_viewSkill = new NewOrbmentSkill(m_content["fla_mcSkillList"] as MovieClip);
         m_viewAttr = new NewOrbmentAttr(m_content["fla_mcAttr"] as MovieClip);
      }
      
      public function addAllEventListener() : void
      {
         m_viewInlay.addAllEventListener();
         m_viewSkill.addAllEventListener();
      }
      
      public function removeAllEventListener() : void
      {
         m_viewInlay.removeAllEventListener();
         m_viewSkill.removeAllEventListener();
      }
      
      public function refresh(param1:int = 0) : void
      {
         if(NewOrbmentControl.getInstance().panelData.currentShowType != 1)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         switch(param1 - 11)
         {
            case 0:
               m_viewSkill.refresh();
               break;
            case 1:
               m_viewInlay.refresh();
               break;
            case 4:
               m_viewSoul.refresh();
               break;
            case 5:
               m_viewAttr.refresh();
               break;
            case 7:
               m_viewInlay.refresh(param1);
            default:
               m_viewSoul.refresh();
               m_viewAttr.refresh();
               m_viewSkill.refresh();
               m_viewInlay.refresh();
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
   }
}

