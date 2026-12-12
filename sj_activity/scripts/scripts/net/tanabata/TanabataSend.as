package net.tanabata
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import net.protocol.Msg;
   
   public class TanabataSend
   {
      
      public function TanabataSend()
      {
         super();
      }
      
      public static function getBridOpenat() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(Msg.PT_BIRD_OPENAT);
         SendData.sendGameData(_loc1_);
      }
      
      public static function hitBird() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(Msg.PT_HIT_BIRD);
         SendData.sendGameData(_loc1_);
      }
      
      public static function getBirdResult() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(Msg.PT_GET_BIRD_RESULT);
         SendData.sendGameData(_loc1_);
      }
      
      public static function getBirdList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(Msg.PT_BIRD_LIST);
         SendData.sendGameData(_loc1_);
      }
      
      public static function birdExchange(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(Msg.PT_BIRD_EXCHANGE);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

