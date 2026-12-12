package newFunc.redPacket
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class RedPacketSend
   {
      
      public function RedPacketSend()
      {
         super();
      }
      
      public static function requestRedPacketData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9210);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSendList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9212);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestOpenRedPacket() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9214);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestRankData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9217);
         SendData.sendGameData(_loc1_);
      }
   }
}

