package net.protocol.fool
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class FoolSend
   {
      
      public function FoolSend()
      {
         super();
      }
      
      public static function requestFoolData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8470);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestExchange(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8472);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestTaskReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8474);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestThreeData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8533);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestThreeReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8535);
         SendData.sendGameData(_loc1_);
      }
   }
}

