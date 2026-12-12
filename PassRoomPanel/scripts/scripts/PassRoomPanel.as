package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class PassRoomPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function PassRoomPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_PassRoomPanel_Mc"] = getDefinitionByName("Fla_PassRoomPanel_Mc") as Class;
         this.resourceDic["Fla_RoomQuickBuy_Mc"] = getDefinitionByName("Fla_RoomQuickBuy_Mc") as Class;
      }
   }
}

