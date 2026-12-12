package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class NewTowerOpenDoor extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function NewTowerOpenDoor()
      {
         super();
         this.resourceDic["NewTowerOpenDoor_Mc"] = getDefinitionByName("NewTowerOpenDoor_Mc") as Class;
      }
   }
}

