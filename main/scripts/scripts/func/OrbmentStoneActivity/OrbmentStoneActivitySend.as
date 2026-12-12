package func.OrbmentStoneActivity
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class OrbmentStoneActivitySend
   {
      
      public function OrbmentStoneActivitySend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1608);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestActivity(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1610);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGetReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1612);
         SendData.sendGameData(_loc1_);
      }
   }
}

