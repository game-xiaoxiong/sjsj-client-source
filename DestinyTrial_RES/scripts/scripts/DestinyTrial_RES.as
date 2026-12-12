package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class DestinyTrial_RES extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function DestinyTrial_RES()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_DestinyTrialMain"] = getDefinitionByName("SJ_DestinyTrialMain") as Class;
         this.resourceDic["SJ_LevelRewardRender"] = getDefinitionByName("SJ_LevelRewardRender") as Class;
         this.resourceDic["SJ_TaskRewardRender"] = getDefinitionByName("SJ_TaskRewardRender") as Class;
         this.resourceDic["SJ_TaskFriendRender"] = getDefinitionByName("SJ_TaskFriendRender") as Class;
      }
   }
}

