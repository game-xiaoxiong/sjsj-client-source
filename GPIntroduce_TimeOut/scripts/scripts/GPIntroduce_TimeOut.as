package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class GPIntroduce_TimeOut extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function GPIntroduce_TimeOut()
      {
         super();
         this.resourceDic["SJ_GPAdv_TimeOut"] = getDefinitionByName("SJ_GPAdv_TimeOut") as Class;
      }
   }
}

