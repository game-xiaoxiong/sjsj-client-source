package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#999999",frameRate="24")]
   public class HunterSoul_RES extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function HunterSoul_RES()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_HunterSoul_MainView"] = getDefinitionByName("SJ_HunterSoul_MainView") as Class;
         this.resourceDic["SJ_HunterSoul_IconHot"] = getDefinitionByName("SJ_HunterSoul_IconHot") as Class;
         this.resourceDic["SJ_HunterSoul_IconNew"] = getDefinitionByName("SJ_HunterSoul_IconNew") as Class;
         this.resourceDic["HunterSoul_XiaoqiaoWeapon_Png"] = getDefinitionByName("HunterSoul_XiaoqiaoWeapon_Png") as Class;
         this.resourceDic["HunterSoul_LockTrain"] = getDefinitionByName("HunterSoul_LockTrain") as Class;
      }
   }
}

