package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class WeekActivityLimit extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function WeekActivityLimit()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["WeekActivityLimitPanel"] = getDefinitionByName("WeekActivityLimitPanel") as Class;
         this.resourceDic["SJ_WeekActivityBuy_MC"] = getDefinitionByName("SJ_WeekActivityBuy_MC") as Class;
      }
   }
}

