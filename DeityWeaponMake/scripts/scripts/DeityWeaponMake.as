package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="500",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class DeityWeaponMake extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function DeityWeaponMake()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["DeityWeaponMakePanel"] = getDefinitionByName("DeityWeaponMakePanel") as Class;
      }
   }
}

