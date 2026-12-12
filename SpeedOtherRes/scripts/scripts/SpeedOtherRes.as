package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class SpeedOtherRes extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SpeedOtherRes()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_SpeedMyReward_Mc"] = getDefinitionByName("Fla_SpeedMyReward_Mc") as Class;
         this.resourceDic["Fla_SpeedRule_Mc"] = getDefinitionByName("Fla_SpeedRule_Mc") as Class;
         this.resourceDic["Fla_SpeedReward_Mc"] = getDefinitionByName("Fla_SpeedReward_Mc") as Class;
         this.resourceDic["Fla_SpeedRank_Mc"] = getDefinitionByName("Fla_SpeedRank_Mc") as Class;
      }
   }
}

