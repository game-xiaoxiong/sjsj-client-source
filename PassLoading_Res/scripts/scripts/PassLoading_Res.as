package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class PassLoading_Res extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function PassLoading_Res()
      {
         super();
         this.resourceDic["SJ_AdentureLoading_Bar"] = getDefinitionByName("SJ_AdentureLoading_Bar") as Class;
         this.resourceDic["SJ_AdentureLoading_Failure_Orbment"] = getDefinitionByName("SJ_AdentureLoading_Failure_Orbment") as Class;
         this.resourceDic["SJ_AdentureLoading_Failure"] = getDefinitionByName("SJ_AdentureLoading_Failure") as Class;
         this.resourceDic["SJ_AdentureLoading_Failure_Skill"] = getDefinitionByName("SJ_AdentureLoading_Failure_Skill") as Class;
         this.resourceDic["SJ_AdentureLoading_Success"] = getDefinitionByName("SJ_AdentureLoading_Success") as Class;
         this.resourceDic["SJ_AdentureLoading_Failure_LevelUp"] = getDefinitionByName("SJ_AdentureLoading_Failure_LevelUp") as Class;
         this.resourceDic["SJ_AdentureLoading_SPBoss"] = getDefinitionByName("SJ_AdentureLoading_SPBoss") as Class;
         this.resourceDic["SJ_HunterLoading_Success"] = getDefinitionByName("SJ_HunterLoading_Success") as Class;
         this.resourceDic["SJ_HunterLoading_Failure"] = getDefinitionByName("SJ_HunterLoading_Failure") as Class;
      }
   }
}

