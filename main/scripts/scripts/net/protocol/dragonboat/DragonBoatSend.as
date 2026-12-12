package net.protocol.dragonboat
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class DragonBoatSend
   {
      
      public function DragonBoatSend()
      {
         super();
      }
      
      public static function requestDragonBoatInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8555);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSetReweard(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8559);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGetReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8557);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestMatch() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5574);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestExitMatch() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5576);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestDragonSync(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5578);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestDragonExit() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5582);
         SendData.sendGameData(_loc1_);
      }
   }
}

