package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class GPIntroduce_StoryRoom extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function GPIntroduce_StoryRoom()
      {
         super();
         this.resourceDic["Fla_GPAd_Mc"] = getDefinitionByName("Fla_GPAd_Mc") as Class;
      }
   }
}

