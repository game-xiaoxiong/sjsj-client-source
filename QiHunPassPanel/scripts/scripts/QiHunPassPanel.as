package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class QiHunPassPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function QiHunPassPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_QiHunPass_Main"] = getDefinitionByName("SJ_QiHunPass_Main") as Class;
         this.resourceDic["SJ_QiHunPass_Reward"] = getDefinitionByName("SJ_QiHunPass_Reward") as Class;
         this.resourceDic["SJ_QiHunPass_RewardItem"] = getDefinitionByName("SJ_QiHunPass_RewardItem") as Class;
         this.resourceDic["SJ_QiHunPass_Team"] = getDefinitionByName("SJ_QiHunPass_Team") as Class;
         this.resourceDic["SJ_QiHunPass_End"] = getDefinitionByName("SJ_QiHunPass_End") as Class;
      }
   }
}

