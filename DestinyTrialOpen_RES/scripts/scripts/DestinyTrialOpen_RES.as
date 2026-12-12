package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="30")]
   public class DestinyTrialOpen_RES extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function DestinyTrialOpen_RES()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_DestinyTrialOpen"] = getDefinitionByName("SJ_DestinyTrialOpen") as Class;
         this.resourceDic["SJ_DestinyTrialOpen_Buy"] = getDefinitionByName("SJ_DestinyTrialOpen_Buy") as Class;
         this.resourceDic["SJ_DestinyTrialOpen_Reset"] = getDefinitionByName("SJ_DestinyTrialOpen_Reset") as Class;
      }
   }
}

