package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class JianzhongRoomRes extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function JianzhongRoomRes()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["JianzhongRoomRes_Mainview_Mc"] = getDefinitionByName("JianzhongRoomRes_Mainview_Mc") as Class;
      }
   }
}

