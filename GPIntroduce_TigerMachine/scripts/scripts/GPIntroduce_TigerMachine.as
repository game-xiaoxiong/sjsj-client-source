package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class GPIntroduce_TigerMachine extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function GPIntroduce_TigerMachine()
      {
         super();
         this.resourceDic["SJ_GPAdv_TigerMachine_Icon"] = getDefinitionByName("SJ_GPAdv_TigerMachine_Icon") as Class;
         this.resourceDic["SJ_GPAdv_TigerMachine_Text"] = getDefinitionByName("SJ_GPAdv_TigerMachine_Text") as Class;
      }
   }
}

