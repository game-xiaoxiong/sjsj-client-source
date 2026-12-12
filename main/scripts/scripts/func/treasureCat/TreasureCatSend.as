package func.treasureCat
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class TreasureCatSend
   {
      
      public function TreasureCatSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30640);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestAdd(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30642);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestBuy() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30644);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestClearCart() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30648);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSelect(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30650);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestReset() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30912);
         SendData.sendGameData(_loc1_);
      }
   }
}

