package newFunc.goldWeaponRise
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class GoldWeaponRiseSend
   {
      
      public function GoldWeaponRiseSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5943);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTaskReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5947);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestLottery(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5945);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

