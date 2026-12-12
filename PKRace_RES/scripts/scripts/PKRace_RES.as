package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="30")]
   public class PKRace_RES extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function PKRace_RES()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_PKRace_MainPanel"] = getDefinitionByName("SJ_PKRace_MainPanel") as Class;
         this.resourceDic["SJ_PKRace_MatchPanel"] = getDefinitionByName("SJ_PKRace_MatchPanel") as Class;
         this.resourceDic["SJ_PKRace_ChangePanel"] = getDefinitionByName("SJ_PKRace_ChangePanel") as Class;
         this.resourceDic["SJ_PKRace_HelpPanel"] = getDefinitionByName("SJ_PKRace_HelpPanel") as Class;
         this.resourceDic["SJ_PKRace_VotePanel"] = getDefinitionByName("SJ_PKRace_VotePanel") as Class;
         this.resourceDic["SJ_PKRace_MyGroup"] = getDefinitionByName("SJ_PKRace_MyGroup") as Class;
         this.resourceDic["SJ_PKRace_AllGroup"] = getDefinitionByName("SJ_PKRace_AllGroup") as Class;
         this.resourceDic["SJ_PKRace_RankReward"] = getDefinitionByName("SJ_PKRace_RankReward") as Class;
         this.resourceDic["SJ_PKRace_NormalReward"] = getDefinitionByName("SJ_PKRace_NormalReward") as Class;
         this.resourceDic["SJ_PKRace_Record_Rank"] = getDefinitionByName("SJ_PKRace_Record_Rank") as Class;
      }
   }
}

