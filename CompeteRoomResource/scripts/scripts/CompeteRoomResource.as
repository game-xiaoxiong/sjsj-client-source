package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class CompeteRoomResource extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function CompeteRoomResource()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_CompeteRoomList_Mc"] = getDefinitionByName("Fla_CompeteRoomList_Mc") as Class;
         this.resourceDic["Fla_CompeteRoomPanel_Mc"] = getDefinitionByName("Fla_CompeteRoomPanel_Mc") as Class;
      }
   }
}

