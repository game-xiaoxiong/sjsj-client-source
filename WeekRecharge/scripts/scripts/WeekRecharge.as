package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class WeekRecharge extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function WeekRecharge()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_WeekRecharge_Mc"] = getDefinitionByName("SJ_WeekRecharge_Mc") as Class;
      }
   }
}

