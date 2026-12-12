package newFunc.deityWeaponLottery
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class DeityWeaponLotterySend
   {
      
      public function DeityWeaponLotterySend()
      {
         super();
      }
      
      public static function requestDeityWeaponLotteryData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8964);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestDeityWeaponLotterySelect(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8966);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestDeityWeaponLottery(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8968);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestDeityWeaponLotteryExch(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8982);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

