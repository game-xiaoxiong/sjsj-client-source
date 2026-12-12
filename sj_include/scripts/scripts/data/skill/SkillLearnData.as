package data.skill
{
   public class SkillLearnData
   {
      
      public var id:int;
      
      public var name:String;
      
      public var careerID:int;
      
      public var skillLevel:int;
      
      public var skills:Array;
      
      public var levelLimit:int;
      
      public var needExp:Array;
      
      public var price:int;
      
      public var currSkillDesc:String = "";
      
      public var skillDesc:String = "";
      
      public var desc:String = "";
      
      public var extraSkills:Array;
      
      public var canLevelUp:Boolean = true;
      
      public function SkillLearnData()
      {
         super();
      }
   }
}

