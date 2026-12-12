package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class WeekAdventure extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function WeekAdventure()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_WeekAdventure_Main"] = getDefinitionByName("SJ_WeekAdventure_Main") as Class;
      }
   }
}

