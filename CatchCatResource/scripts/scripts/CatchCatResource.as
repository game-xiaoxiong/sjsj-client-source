package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class CatchCatResource extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function CatchCatResource()
      {
         super();
         this.resourceDic["CatchCatResource_CatchCat_Yuejin_Weapon"] = getDefinitionByName("CatchCatResource_CatchCat_Yuejin_Weapon") as Class;
         this.resourceDic["Sj_CatchCat_HuatuoWeapon"] = getDefinitionByName("Sj_CatchCat_HuatuoWeapon") as Class;
         this.resourceDic["SJ_CatchCat_XiaoqiaoWeapon"] = getDefinitionByName("SJ_CatchCat_XiaoqiaoWeapon") as Class;
         this.resourceDic["CatchCatResource_CatchCat_Zhouyu_Weapon"] = getDefinitionByName("CatchCatResource_CatchCat_Zhouyu_Weapon") as Class;
         this.resourceDic["CatchCatResource_CatchCat_Yuanshao_Weapon"] = getDefinitionByName("CatchCatResource_CatchCat_Yuanshao_Weapon") as Class;
         this.resourceDic["SJ_CatchCat_ZhenfuWeapon"] = getDefinitionByName("SJ_CatchCat_ZhenfuWeapon") as Class;
      }
   }
}

