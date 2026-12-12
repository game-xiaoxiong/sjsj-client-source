package net.protocol.awake
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class AwakeSend
   {
      
      public function AwakeSend()
      {
         super();
      }
      
      public static function requestawakeSunRuData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8501);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestReMakeSunRu() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8503);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8505);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestawakeSunRuSecondData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8507);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestawakeWeapon() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8509);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestUseMoonStore(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8511);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGetAwakeStore() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8513);
         SendData.sendGameData(_loc1_);
      }
   }
}

