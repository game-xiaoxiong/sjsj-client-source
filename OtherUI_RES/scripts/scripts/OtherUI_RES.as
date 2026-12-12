package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class OtherUI_RES extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function OtherUI_RES()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_OtherPlayerInfo_Main"] = getDefinitionByName("SJ_OtherPlayerInfo_Main") as Class;
      }
   }
}

