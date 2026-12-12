package func.superEvolution
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   
   public class OneEvolutionSelect
   {
      
      private var m_content:MovieClip;
      
      private var m_soulID:int;
      
      private var m_type:int;
      
      private var m_btnEvolution:F_button;
      
      private var m_skillVec:Vector.<OneEvolutionSelectSkillItem>;
      
      private var cfgSuper:SuperEvolutionCFG;
      
      public function OneEvolutionSelect(param1:MovieClip, param2:int, param3:int)
      {
         var _loc4_:int = 0;
         super();
         m_content = param1;
         m_soulID = param2;
         m_type = param3;
         m_btnEvolution = new F_button(m_content["fla_btnEvolution"] as SimpleButton);
         m_skillVec = new Vector.<OneEvolutionSelectSkillItem>();
         _loc4_ = 0;
         while(_loc4_ < 6)
         {
            m_skillVec.push(new OneEvolutionSelectSkillItem(m_content["fla_mcSkill" + (_loc4_ + 1)] as MovieClip));
            _loc4_++;
         }
         m_btnEvolution.addEventListener("click",onClick);
         init();
      }
      
      private function init() : void
      {
         var _loc2_:int = 0;
         cfgSuper = SuperEvolutionModule.getInstance().getCFGByID(this.m_soulID);
         var _loc1_:OneEvolution = cfgSuper.getEvolutionByIndex(this.m_type);
         _loc2_ = 0;
         while(_loc2_ < _loc1_.activeSkills.length)
         {
            if(m_skillVec[_loc2_])
            {
               m_skillVec[_loc2_].setSkillId(_loc1_.activeSkills[_loc2_]);
            }
            _loc2_++;
         }
         m_skillVec[5].setSkillId(_loc1_.passiveSkills[_loc1_.passiveSkills.length - 1]);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         SuperEvolutionModule.getInstance().openHintPanel(this.m_soulID,m_type,cfgSuper.typeArr[this.m_type - 1]);
      }
   }
}

