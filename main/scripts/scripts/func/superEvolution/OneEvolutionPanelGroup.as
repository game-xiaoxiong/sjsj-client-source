package func.superEvolution
{
   public class OneEvolutionPanelGroup
   {
      
      private var m_hintPanel:SuperEvolutionHintPanel;
      
      private var m_skillPanel:Vector.<SuperEvolutionSkillPanel>;
      
      private var m_selectPanel:SuperEvolutionSelectPanel;
      
      private var m_passPanel:SuperEvolutionPassPanel;
      
      private var m_soulID:int;
      
      public function OneEvolutionPanelGroup(param1:int)
      {
         super();
         m_soulID = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc2_:int = 0;
         m_hintPanel = new SuperEvolutionHintPanel(m_soulID);
         m_skillPanel = new Vector.<SuperEvolutionSkillPanel>();
         var _loc1_:SuperEvolutionCFG = SuperEvolutionModule.getInstance().getCFGByID(m_soulID);
         _loc2_ = 0;
         while(_loc2_ < _loc1_.typeArr.length)
         {
            m_skillPanel.push(new SuperEvolutionSkillPanel(m_soulID,_loc2_ + 1));
            _loc2_++;
         }
         m_selectPanel = new SuperEvolutionSelectPanel(m_soulID);
         m_passPanel = new SuperEvolutionPassPanel(m_soulID);
      }
      
      public function update() : void
      {
         for each(var _loc1_:SuperEvolutionSkillPanel in m_skillPanel)
         {
            _loc1_.readyToUpdateWhenMainData();
         }
         m_selectPanel.readyToUpdateWhenMainData();
         m_passPanel.readyToUpdateWhenMainData();
      }
      
      public function openHintPanel(param1:int, param2:int) : void
      {
         m_hintPanel.setType(param1,param2);
         m_hintPanel.show();
      }
      
      public function openSkillPanel(param1:int) : void
      {
         if(param1 <= m_skillPanel.length)
         {
            m_skillPanel[param1 - 1].show();
         }
      }
      
      public function openSelectPanel() : void
      {
         m_selectPanel.show();
      }
      
      public function openPassPanel() : void
      {
         m_passPanel.show();
      }
      
      public function closeAll() : void
      {
         for each(var _loc1_:SuperEvolutionSkillPanel in m_skillPanel)
         {
            _loc1_.hide();
         }
         m_selectPanel.hide();
         m_passPanel.hide();
      }
   }
}

