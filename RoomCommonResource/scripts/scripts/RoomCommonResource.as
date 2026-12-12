package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class RoomCommonResource extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function RoomCommonResource()
      {
         super();
         this.resourceDic["RoomCommonResource_CreatRoomPanel_Mc"] = getDefinitionByName("RoomCommonResource_CreatRoomPanel_Mc") as Class;
         this.resourceDic["RoomCommonResource_EnterRoomPasswordPanel_Mc"] = getDefinitionByName("RoomCommonResource_EnterRoomPasswordPanel_Mc") as Class;
      }
   }
}

