package data.skill
{
   public class SkillReleaseData
   {
      
      private static var g_uid:int = 0;
      
      public var uid:int;
      
      public var skillId:int;
      
      public var absValue:int;
      
      public var realValue:int;
      
      public var complete:Boolean = false;
      
      public function SkillReleaseData()
      {
         super();
         uid = g_uid++;
      }
      
      public function toString() : String
      {
         return "[" + uid + "]:" + absValue + "-" + realValue;
      }
   }
}

