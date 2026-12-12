package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class GodCamp_Verify extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function GodCamp_Verify()
      {
         super();
         this.resourceDic["GodCamp_Verify_Mc"] = getDefinitionByName("GodCamp_Verify_Mc") as Class;
      }
   }
}

