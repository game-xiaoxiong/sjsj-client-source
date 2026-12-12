package func.ZhouYuActivity
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class ZhouYuActivitySend
   {
      
      public function ZhouYuActivitySend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8897);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTrial(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8899);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestReward(param1:*) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8901);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestFruitReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9199);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSpecialMallData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(2832);
         SendData.sendGameData(_loc1_);
      }
   }
}

