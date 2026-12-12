package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class Barracks_Chat extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function Barracks_Chat()
      {
         super();
         this.resourceDic["Fla_ChatPanel_Mc"] = getDefinitionByName("Fla_ChatPanel_Mc") as Class;
      }
   }
}

