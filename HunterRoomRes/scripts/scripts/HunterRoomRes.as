package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class HunterRoomRes extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function HunterRoomRes()
      {
         super();
         this.resourceDic["Fla_HunterRoomList_Mc"] = getDefinitionByName("Fla_HunterRoomList_Mc") as Class;
      }
   }
}

