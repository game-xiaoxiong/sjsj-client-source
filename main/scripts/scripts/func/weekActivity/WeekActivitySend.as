package func.weekActivity
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class WeekActivitySend
   {
      
      public function WeekActivitySend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8889);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8891);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestRetro(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8893);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestCardOpen() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8895);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestButtonOpen(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9201);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

