package net.protocol.movetostop
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class MoveToStopSend
   {
      
      public function MoveToStopSend()
      {
         super();
      }
      
      public static function requestMoveToStopData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5518);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestMatch() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5520);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestCancelMatch() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5522);
         SendData.sendGameData(_loc1_);
      }
   }
}

