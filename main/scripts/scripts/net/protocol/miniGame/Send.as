package net.protocol.miniGame
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      public function Send()
      {
         super();
      }
      
      public static function requestExchangeInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8274);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestMiniGameScore(param1:int, param2:int = 0) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8270);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestExchangeReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8272);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestMiniGameRank(param1:int = 0) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8280);
         if(param1 <= 0)
         {
         }
         SendData.sendGameData(_loc2_);
      }
   }
}

