package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class WeaponGhostCatch extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function WeaponGhostCatch()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_WeaponGhost_Catch"] = getDefinitionByName("SJ_WeaponGhost_Catch") as Class;
         this.resourceDic["SJ_WeaponGhost_Shop"] = getDefinitionByName("SJ_WeaponGhost_Shop") as Class;
         this.resourceDic["SJ_WeaponGhost_ShopExchange"] = getDefinitionByName("SJ_WeaponGhost_ShopExchange") as Class;
      }
   }
}

