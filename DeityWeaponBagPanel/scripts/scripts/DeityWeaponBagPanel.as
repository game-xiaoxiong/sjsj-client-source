package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class DeityWeaponBagPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function DeityWeaponBagPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["DeityWeaponBag_MainView_Mc"] = getDefinitionByName("DeityWeaponBag_MainView_Mc") as Class;
      }
   }
}

