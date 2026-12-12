package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class RoomInvitePanel extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function RoomInvitePanel()
      {
         super();
         this.resourceDic["Fla_RoomInvitePanel_Mc"] = getDefinitionByName("Fla_RoomInvitePanel_Mc") as Class;
      }
   }
}

