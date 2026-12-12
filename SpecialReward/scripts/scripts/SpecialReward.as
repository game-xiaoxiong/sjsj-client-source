package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class SpecialReward extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function SpecialReward()
      {
         super();
         this.resourceDic["Fla_RewardPanel_Mc"] = getDefinitionByName("Fla_RewardPanel_Mc") as Class;
      }
   }
}

