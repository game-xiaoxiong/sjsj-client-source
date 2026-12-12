package net.protocol.fishGame
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class FishGameSend
   {
      
      public function FishGameSend()
      {
         super();
      }
      
      public static function requestFishGameData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8416);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestFinishPass(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8420);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestStartGame() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8418);
         _loc1_.writeInt(0);
         SendData.sendGameData(_loc1_);
      }
   }
}

