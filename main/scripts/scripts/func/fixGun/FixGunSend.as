package func.fixGun
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class FixGunSend
   {
      
      public function FixGunSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8837);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestFixGunLotteryReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8839);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestFixGunExchange(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8841);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestFixGunRemainingSoul(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8843);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestFixGunBigReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8845);
         SendData.sendGameData(_loc1_);
      }
   }
}

