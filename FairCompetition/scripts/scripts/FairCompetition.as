package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="30")]
   public class FairCompetition extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function FairCompetition()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["FairCompetition_MainPanel"] = getDefinitionByName("FairCompetition_MainPanel") as Class;
         this.resourceDic["SJ_FairCompetition_HelpPanel"] = getDefinitionByName("SJ_FairCompetition_HelpPanel") as Class;
         this.resourceDic["SJ_FairCompetition_NormalReward"] = getDefinitionByName("SJ_FairCompetition_NormalReward") as Class;
         this.resourceDic["SJ_FairCompetition_RankPanel"] = getDefinitionByName("SJ_FairCompetition_RankPanel") as Class;
         this.resourceDic["SJ_FairRace_MatchPanel"] = getDefinitionByName("SJ_FairRace_MatchPanel") as Class;
         this.resourceDic["SJ_ShopExchange_Mc"] = getDefinitionByName("SJ_ShopExchange_Mc") as Class;
         this.resourceDic["SJ_FairCompetition_AdjustPanel"] = getDefinitionByName("SJ_FairCompetition_AdjustPanel") as Class;
      }
   }
}

