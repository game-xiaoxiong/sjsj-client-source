package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class SoulSealLotteryPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SoulSealLotteryPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SoulSealLottery_Main"] = getDefinitionByName("SoulSealLottery_Main") as Class;
      }
   }
}

