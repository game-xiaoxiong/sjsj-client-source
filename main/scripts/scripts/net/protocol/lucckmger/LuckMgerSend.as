package net.protocol.lucckmger
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class LuckMgerSend
   {
      
      public function LuckMgerSend()
      {
         super();
      }
      
      public static function requestLucKMgerData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8537);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetKey(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8539);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGetReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8541);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestBuy(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8543);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestTimeOnLine() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1830);
         SendData.sendGameData(_loc1_);
      }
   }
}

