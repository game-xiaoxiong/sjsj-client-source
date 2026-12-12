package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class GodSelectedWeapon extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function GodSelectedWeapon()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_GodSelected_Weapon_MainView"] = getDefinitionByName("SJ_GodSelected_Weapon_MainView") as Class;
         this.resourceDic["SJ_GodSelected_Weapon_UnEquip"] = getDefinitionByName("SJ_GodSelected_Weapon_UnEquip") as Class;
         this.resourceDic["SJ_GodSelected_Weapon_Delete"] = getDefinitionByName("SJ_GodSelected_Weapon_Delete") as Class;
         this.resourceDic["SJ_GodSelected_Weapon_Replace"] = getDefinitionByName("SJ_GodSelected_Weapon_Replace") as Class;
         this.resourceDic["SJ_GodSelected_Weapon_Up"] = getDefinitionByName("SJ_GodSelected_Weapon_Up") as Class;
         this.resourceDic["SJ_GodSelected_Weapon_ReplaceTongYong"] = getDefinitionByName("SJ_GodSelected_Weapon_ReplaceTongYong") as Class;
      }
   }
}

