package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class BecomeStronger extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function BecomeStronger()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_BecomeStronger_Main"] = getDefinitionByName("SJ_BecomeStronger_Main") as Class;
      }
   }
}

