package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class TheRevenantPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function TheRevenantPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_TheRevenantPanel_Main"] = getDefinitionByName("SJ_TheRevenantPanel_Main") as Class;
         this.resourceDic["SJ_TheRevenantPanel_Rank"] = getDefinitionByName("SJ_TheRevenantPanel_Rank") as Class;
         this.resourceDic["SJ_TheRevenantPanel_Shop"] = getDefinitionByName("SJ_TheRevenantPanel_Shop") as Class;
         this.resourceDic["SJ_TheRevenantPanel_Share"] = getDefinitionByName("SJ_TheRevenantPanel_Share") as Class;
         this.resourceDic["SJ_TheRevenantPanel_HelpReward"] = getDefinitionByName("SJ_TheRevenantPanel_HelpReward") as Class;
         this.resourceDic["SJ_TheRevenantPanel_HelpItem"] = getDefinitionByName("SJ_TheRevenantPanel_HelpItem") as Class;
         this.resourceDic["SJ_TheRevenantExchange_MC"] = getDefinitionByName("SJ_TheRevenantExchange_MC") as Class;
      }
   }
}

