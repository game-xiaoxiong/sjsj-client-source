package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class PkNewRoom extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function PkNewRoom()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["PkNewRoom_RoomList_Mc"] = getDefinitionByName("PkNewRoom_RoomList_Mc") as Class;
         this.resourceDic["PkNewRoom_Poster_Normal"] = getDefinitionByName("PkNewRoom_Poster_Normal") as Class;
         this.resourceDic["PkNewRoom_Poster_DreamKill"] = getDefinitionByName("PkNewRoom_Poster_DreamKill") as Class;
         this.resourceDic["PkNewRoom_Channel_Icon1"] = getDefinitionByName("PkNewRoom_Channel_Icon1") as Class;
         this.resourceDic["PkNewRoom_Channel_Icon2"] = getDefinitionByName("PkNewRoom_Channel_Icon2") as Class;
         this.resourceDic["PkNewRoom_Channel_Icon3"] = getDefinitionByName("PkNewRoom_Channel_Icon3") as Class;
         this.resourceDic["PkNewRoom_Hot"] = getDefinitionByName("PkNewRoom_Hot") as Class;
      }
   }
}

