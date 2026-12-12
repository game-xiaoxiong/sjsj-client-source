package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class WeaponGhostSearch extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function WeaponGhostSearch()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_WeaponGhost_Search"] = getDefinitionByName("SJ_WeaponGhost_Search") as Class;
         this.resourceDic["SJ_WeaponGhost_Search_Effect"] = getDefinitionByName("SJ_WeaponGhost_Search_Effect") as Class;
         this.resourceDic["SJ_WeaponGhost_Search_Resolve"] = getDefinitionByName("SJ_WeaponGhost_Search_Resolve") as Class;
         this.resourceDic["SJ_WeaponGhost_Search_Lottery"] = getDefinitionByName("SJ_WeaponGhost_Search_Lottery") as Class;
         this.resourceDic["SJ_WeaponGhost_Search_LotteryFive"] = getDefinitionByName("SJ_WeaponGhost_Search_LotteryFive") as Class;
         this.resourceDic["SJ_WeaponGhost_Search_Dict"] = getDefinitionByName("SJ_WeaponGhost_Search_Dict") as Class;
         this.resourceDic["SJ_WeaponGhost_Exchange"] = getDefinitionByName("SJ_WeaponGhost_Exchange") as Class;
      }
   }
}

