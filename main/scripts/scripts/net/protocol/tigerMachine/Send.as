package net.protocol.tigerMachine
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "protocol.tigerMachine.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function requestChestData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1818);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestChestLottery() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1820);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestChestPack() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1822);
         SendData.sendGameData(_loc1_);
      }
   }
}

