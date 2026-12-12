package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="54",height="54",backgroundColor="#ffffff",frameRate="30")]
   public class SoulInfoPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SoulInfoPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_Soul_Panel_Res"] = getDefinitionByName("SJ_Soul_Panel_Res") as Class;
         this.resourceDic["SoulInfoPanel_Inscription_OK"] = getDefinitionByName("SoulInfoPanel_Inscription_OK") as Class;
         this.resourceDic["SoulInfoPanel_WeaponSoul_OK"] = getDefinitionByName("SoulInfoPanel_WeaponSoul_OK") as Class;
         this.resourceDic["SJ_Common_Item_Lock"] = getDefinitionByName("SJ_Common_Item_Lock") as Class;
         this.resourceDic["SJ_Beast_Broken"] = getDefinitionByName("SJ_Beast_Broken") as Class;
         this.resourceDic["SJ_Beast_LevelUp"] = getDefinitionByName("SJ_Beast_LevelUp") as Class;
         this.resourceDic["SJ_PutOut_Orbment_Mc"] = getDefinitionByName("SJ_PutOut_Orbment_Mc") as Class;
         this.resourceDic["SJ_Improve_Quality"] = getDefinitionByName("SJ_Improve_Quality") as Class;
         this.resourceDic["SJ_ZhaoYun_WuShuang"] = getDefinitionByName("SJ_ZhaoYun_WuShuang") as Class;
      }
   }
}

