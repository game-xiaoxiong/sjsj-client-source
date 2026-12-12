package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class PrepareFightRoomRes extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function PrepareFightRoomRes()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_PrepareFightRoomList_Mc"] = getDefinitionByName("Fla_PrepareFightRoomList_Mc") as Class;
      }
   }
}

