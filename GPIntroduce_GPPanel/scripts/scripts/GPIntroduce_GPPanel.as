package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class GPIntroduce_GPPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function GPIntroduce_GPPanel()
      {
         super();
         this.resourceDic["SJ_GPAdv_GPPanel"] = getDefinitionByName("SJ_GPAdv_GPPanel") as Class;
      }
   }
}

