package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class WeaponGhostMap extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function WeaponGhostMap()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_WeaponGhost_Map"] = getDefinitionByName("SJ_WeaponGhost_Map") as Class;
         this.resourceDic["SJ_WeaponGhost_Item"] = getDefinitionByName("SJ_WeaponGhost_Item") as Class;
         this.resourceDic["SJ_WeaponGhost_Progress"] = getDefinitionByName("SJ_WeaponGhost_Progress") as Class;
         this.resourceDic["SJ_WeaponGhost_SightBead"] = getDefinitionByName("SJ_WeaponGhost_SightBead") as Class;
      }
   }
}

