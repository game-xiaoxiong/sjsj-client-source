package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class GodCamp_Bless extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function GodCamp_Bless()
      {
         super();
         this.resourceDic["GodCamp_Bless_Mc"] = getDefinitionByName("GodCamp_Bless_Mc") as Class;
      }
   }
}

