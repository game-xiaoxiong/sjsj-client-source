package net.protocol.tigerMachine
{
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.mainUI.tigerTreasureBox.TigerMachineModule;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.tigerMachine.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1819,receiveChestData);
         Gateway.register(1821,receiveChestLottery);
         Gateway.register(1823,receiveChestPack);
      }
      
      private static function receiveChestPack(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         PromptControl.getInstance().debugText("领取礼包返回：" + _loc2_);
         TigerMachineModule.getInstance().receiveChestPack(_loc2_);
      }
      
      private static function receiveChestLottery(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:Vector.<int> = new Vector.<int>();
         _loc5_ = int(ByteArrayUtilsForRead.readShort(param1));
         PromptControl.getInstance().debugText("抽奖返回：" + _loc5_);
         if(_loc5_ == 0)
         {
            _loc2_ = int(ByteArrayUtilsForRead.readShort(param1));
            TigerMachineModule.getInstance().receiveCurrentLotteryData(_loc2_);
         }
      }
      
      private static function receiveChestData(param1:ByteArray) : void
      {
         var _loc7_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc2_:Number = Number(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:Date = new Date(_loc2_ * 1000);
         var _loc6_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         TigerMachineModule.getInstance().receiveCheskData(_loc7_,_loc3_,_loc6_,_loc5_,_loc4_);
      }
   }
}

