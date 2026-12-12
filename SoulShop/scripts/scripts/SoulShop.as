package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class SoulShop extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SoulShop()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SoulShopPanel"] = getDefinitionByName("SoulShopPanel") as Class;
         this.resourceDic["SJ_SoulShop_Exchange"] = getDefinitionByName("SJ_SoulShop_Exchange") as Class;
      }
   }
}

