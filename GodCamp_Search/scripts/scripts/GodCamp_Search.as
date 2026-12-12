package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class GodCamp_Search extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function GodCamp_Search()
      {
         super();
         this.resourceDic["GodCamp_Search_Mc"] = getDefinitionByName("GodCamp_Search_Mc") as Class;
      }
   }
}

