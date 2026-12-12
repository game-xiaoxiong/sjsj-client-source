package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class RewardPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function RewardPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_PassReward_RewordBox"] = getDefinitionByName("SJ_PassReward_RewordBox") as Class;
         this.resourceDic["SJ_PassReward_RewordItem"] = getDefinitionByName("SJ_PassReward_RewordItem") as Class;
         this.resourceDic["Fla_CountDownNum_Png"] = getDefinitionByName("Fla_CountDownNum_Png") as Class;
         this.resourceDic["SJ_PassReward_RewordItem1"] = getDefinitionByName("SJ_PassReward_RewordItem1") as Class;
      }
   }
}

