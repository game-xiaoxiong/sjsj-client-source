package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class FashionRoom extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function FashionRoom()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_FashionRoom_Panel"] = getDefinitionByName("SJ_FashionRoom_Panel") as Class;
      }
   }
}

