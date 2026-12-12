package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class NewTowerInformation extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function NewTowerInformation()
      {
         super();
         this.resourceDic["NewTowerInformation_Mc"] = getDefinitionByName("NewTowerInformation_Mc") as Class;
      }
   }
}

