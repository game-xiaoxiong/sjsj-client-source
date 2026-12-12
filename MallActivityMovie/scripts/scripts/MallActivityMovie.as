package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class MallActivityMovie extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function MallActivityMovie()
      {
         super();
         this.resourceDic["Fla_MallActivity_Movie_GetReward"] = getDefinitionByName("Fla_MallActivity_Movie_GetReward") as Class;
      }
   }
}

