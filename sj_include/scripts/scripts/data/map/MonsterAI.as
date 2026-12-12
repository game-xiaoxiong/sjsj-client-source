package data.map
{
   public class MonsterAI
   {
      
      public static var AI_IDEL_STATE:int = 0;
      
      public static var AI_TRACE_STATE:int = 1;
      
      public static var AI_ATTACK_STATE:int = 2;
      
      public static var AI_ESCAPE_STATE:int = 3;
      
      public static var AI_AVOID_STATE:int = 4;
      
      public var monId:int;
      
      public var name:String;
      
      public var traceTime:int;
      
      public var attackTime:int;
      
      public var avoidTime:int;
      
      public var escapeTime:int;
      
      public var priorSkillList:Array;
      
      public var comboSkillList:Array;
      
      public var lastTraceTime:Number = 0;
      
      public var lastAttackTime:Number = 0;
      
      public var lastEscapeTime:Number = 0;
      
      public var aiState:int;
      
      public var currComboSkillList:Array;
      
      public var comboSkillIndex:int;
      
      public var lastComboSkillId:int;
      
      public function MonsterAI()
      {
         super();
      }
      
      public function checkDoTrace(param1:Number) : Boolean
      {
         if(this.aiState == AI_IDEL_STATE || this.aiState == AI_TRACE_STATE)
         {
            if(param1 - this.lastTraceTime > this.traceTime)
            {
               this.lastTraceTime = param1;
               return true;
            }
         }
         return false;
      }
      
      public function canCheckAttack(param1:Number) : Boolean
      {
         if(this.aiState == AI_IDEL_STATE || this.aiState == AI_TRACE_STATE)
         {
            if(param1 - this.lastAttackTime > this.attackTime)
            {
               this.lastAttackTime = param1;
               return true;
            }
         }
         if(this.aiState == AI_ATTACK_STATE)
         {
            return true;
         }
         return false;
      }
      
      public function checkCompleteComboSkill(param1:int) : Boolean
      {
         if(this.lastComboSkillId == param1)
         {
            this.doEscapeState();
            return true;
         }
         return false;
      }
      
      public function doEscapeState() : void
      {
         this.lastComboSkillId = 0;
         this.comboSkillIndex = 0;
         this.currComboSkillList = null;
         this.aiState = AI_ESCAPE_STATE;
      }
      
      public function refreshEscapeTime(param1:Number) : void
      {
         if(this.aiState == AI_ESCAPE_STATE)
         {
            if(param1 - this.lastEscapeTime > this.escapeTime)
            {
               this.aiState = AI_IDEL_STATE;
            }
         }
      }
   }
}

