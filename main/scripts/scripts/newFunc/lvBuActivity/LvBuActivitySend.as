package newFunc.lvBuActivity
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class LvBuActivitySend
   {
      
      public function LvBuActivitySend()
      {
         super();
      }
      
      public static function requestRescueGhostData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8947);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestRescueGhostGo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8949);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestRescueGhostRandom() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8951);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestRescueGhostRandomReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8953);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestRescueGhostReset() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8974);
         SendData.sendGameData(_loc1_);
      }
   }
}

