package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="1000",height="600",backgroundColor="#ffffff",frameRate="24")]
   public class KingdomEffectSakura extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function KingdomEffectSakura()
      {
         super();
         this.resourceDic["Fla_Sakura_Petal_Mc"] = getDefinitionByName("Fla_Sakura_Petal_Mc") as Class;
         this.resourceDic["Fla_Sakura_Background_Mc"] = getDefinitionByName("Fla_Sakura_Background_Mc") as Class;
      }
   }
}

