package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class SpeedRoomResource extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SpeedRoomResource()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_SpeedRoomList_Mc"] = getDefinitionByName("Fla_SpeedRoomList_Mc") as Class;
      }
   }
}

