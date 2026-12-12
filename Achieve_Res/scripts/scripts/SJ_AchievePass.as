package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class SJ_AchievePass extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SJ_AchievePass()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_AchRender"] = getDefinitionByName("SJ_AchRender") as Class;
         this.resourceDic["SJ_PassRender"] = getDefinitionByName("SJ_PassRender") as Class;
         this.resourceDic["SJ_ActRender"] = getDefinitionByName("SJ_ActRender") as Class;
         this.resourceDic["SJ_honor"] = getDefinitionByName("SJ_honor") as Class;
         this.resourceDic["SJ_AchieveMain"] = getDefinitionByName("SJ_AchieveMain") as Class;
         this.resourceDic["SJ_BackRender"] = getDefinitionByName("SJ_BackRender") as Class;
      }
   }
}

