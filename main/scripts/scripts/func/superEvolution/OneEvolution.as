package func.superEvolution
{
   import utils.StringUtil;
   
   public class OneEvolution
   {
      
      private var m_id:int;
      
      private var m_soulId:int;
      
      private var m_evolutionLevel:int;
      
      private var m_evolutionType:int;
      
      private var m_talentSkill:Array;
      
      private var m_activeSkills:Array;
      
      private var m_passiveSkills:Array;
      
      private var m_awakeSkill:Array;
      
      private var m_unlockSkill:Array;
      
      private var m_resReward:Array;
      
      private var m_expReward:int;
      
      private var m_skillName:String;
      
      private var m_soulName:String;
      
      public function OneEvolution(param1:Object)
      {
         super();
         m_id = param1.Index;
         m_soulId = param1.SoulId;
         m_evolutionLevel = param1.EvolLv;
         m_evolutionType = param1.EvolType;
         m_talentSkill = StringUtil.ToIntArray(param1.TalentSkill);
         m_activeSkills = StringUtil.ToIntArray(param1.ActiveSkills);
         m_passiveSkills = StringUtil.ToIntArray(param1.PassiveSkills);
         m_awakeSkill = StringUtil.ToIntArray(param1.awakeSkill);
         m_unlockSkill = StringUtil.extractStringToArrayArr(param1.UnlockSkill);
         m_resReward = StringUtil.extractStringToIntArray(param1.ResReward);
         m_expReward = param1.ExpReward;
         m_soulName = param1.SoulName;
         m_skillName = param1.SkillName;
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function get soulId() : int
      {
         return m_soulId;
      }
      
      public function get evolutionLevel() : int
      {
         return m_evolutionLevel;
      }
      
      public function get evolutionType() : int
      {
         return m_evolutionType;
      }
      
      public function get talentSkill() : Array
      {
         return m_talentSkill;
      }
      
      public function get activeSkills() : Array
      {
         return m_activeSkills;
      }
      
      public function get awakeSkill() : Array
      {
         return m_awakeSkill;
      }
      
      public function get passiveSkills() : Array
      {
         return m_passiveSkills;
      }
      
      public function get unlockSkill() : Array
      {
         return m_unlockSkill;
      }
      
      public function get resReward() : Array
      {
         return m_resReward;
      }
      
      public function get expReward() : int
      {
         return m_expReward;
      }
      
      public function get skillName() : String
      {
         return m_skillName;
      }
      
      public function get soulName() : String
      {
         return m_soulName;
      }
   }
}

