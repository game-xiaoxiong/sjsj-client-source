package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class GPIntroduce_Room_LeftTimes extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function GPIntroduce_Room_LeftTimes()
      {
         super();
         this.resourceDic["GPIntroduce_Room_LeftTimes_Mc"] = getDefinitionByName("GPIntroduce_Room_LeftTimes_Mc") as Class;
      }
   }
}

