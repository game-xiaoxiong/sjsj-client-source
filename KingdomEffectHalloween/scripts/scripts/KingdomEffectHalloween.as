package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class KingdomEffectHalloween extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function KingdomEffectHalloween()
      {
         super();
         this.resourceDic["Fla_Kingdom_BackGround_Halloween"] = getDefinitionByName("Fla_Kingdom_BackGround_Halloween") as Class;
      }
   }
}

