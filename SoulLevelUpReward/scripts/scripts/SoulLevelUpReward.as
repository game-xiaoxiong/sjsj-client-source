package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class SoulLevelUpReward extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SoulLevelUpReward()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_Soul_LevelUp_Mc"] = getDefinitionByName("Fla_Soul_LevelUp_Mc") as Class;
      }
   }
}

