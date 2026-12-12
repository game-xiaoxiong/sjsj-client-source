package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class DeityWeaponLottery extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function DeityWeaponLottery()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["DeityWeaponLotteryPanel"] = getDefinitionByName("DeityWeaponLotteryPanel") as Class;
         this.resourceDic["DeityWeaponLotteryExchPanel"] = getDefinitionByName("DeityWeaponLotteryExchPanel") as Class;
         this.resourceDic["DeityWeaponLotterySelectPanel"] = getDefinitionByName("DeityWeaponLotterySelectPanel") as Class;
         this.resourceDic["DeityWeaponLottery_Animation_0"] = getDefinitionByName("DeityWeaponLottery_Animation_0") as Class;
         this.resourceDic["DeityWeaponLottery_Animation_1"] = getDefinitionByName("DeityWeaponLottery_Animation_1") as Class;
         this.resourceDic["DeityWeaponLottery_Animation_2"] = getDefinitionByName("DeityWeaponLottery_Animation_2") as Class;
      }
   }
}

