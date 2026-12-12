package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="30")]
   public class Shipping_PassGroup extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function Shipping_PassGroup()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_PassRoomList_Mc"] = getDefinitionByName("Fla_PassRoomList_Mc") as Class;
      }
   }
}

