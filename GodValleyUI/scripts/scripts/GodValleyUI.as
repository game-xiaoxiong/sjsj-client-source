package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class GodValleyUI extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function GodValleyUI()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_GodValley_MainUI"] = getDefinitionByName("SJ_GodValley_MainUI") as Class;
      }
   }
}

