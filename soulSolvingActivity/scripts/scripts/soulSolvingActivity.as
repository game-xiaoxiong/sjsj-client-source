package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class soulSolvingActivity extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function soulSolvingActivity()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["soulSolvingActivityPanel"] = getDefinitionByName("soulSolvingActivityPanel") as Class;
      }
   }
}

