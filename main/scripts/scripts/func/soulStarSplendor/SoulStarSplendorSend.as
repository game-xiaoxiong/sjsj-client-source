package func.soulStarSplendor
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class SoulStarSplendorSend
   {
      
      public function SoulStarSplendorSend()
      {
         super();
      }
      
      public static function requestSoulStarSplendorData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9236);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSoulStarSplendorBagData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9228);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSoulStarSplendorUp(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9230);
         _loc3_.writeByte(param1);
         _loc3_.writeByte(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestSoulStarSplendorLottery(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9232);
         _loc2_.writeByte(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestSoulStarSplendorExchange(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9234);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

