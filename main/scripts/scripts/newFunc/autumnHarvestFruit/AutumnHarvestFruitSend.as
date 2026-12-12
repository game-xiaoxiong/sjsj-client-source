package newFunc.autumnHarvestFruit
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class AutumnHarvestFruitSend
   {
      
      public function AutumnHarvestFruitSend()
      {
         super();
      }
      
      public static function requestAutumnHarvestFruitTaskData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8933);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestAutumnHarvestFruitTaskReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8935);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestAutumnHarvestFruitExchData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8937);
         _loc2_.writeShort(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestAutumnHarvestFruitExch(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8939);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestAutumnHarvestFruit(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8998);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestAutumnHarvestFruitReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9000);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestAutumnHarvestSignReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9247);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestDrigtBottleData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9284);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requstDrigBottleReward(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9286);
         _loc3_.writeShort(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

