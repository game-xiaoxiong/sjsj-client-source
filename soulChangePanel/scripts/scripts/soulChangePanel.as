package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class soulChangePanel extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function soulChangePanel()
      {
         super();
         this.resourceDic["SoulChangePanel_MainPanel_Mc"] = getDefinitionByName("SoulChangePanel_MainPanel_Mc") as Class;
      }
   }
}

