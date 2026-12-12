package func.secretShop.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class SecretShopSend
   {
      
      public function SecretShopSend()
      {
         super();
      }
      
      public static function request_mysterious_trader_data() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8523);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_mysterious_trader_refresh() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8525);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_mysterious_trader_buy(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8527);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_refresh() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8545);
         SendData.sendGameData(_loc1_);
      }
   }
}

