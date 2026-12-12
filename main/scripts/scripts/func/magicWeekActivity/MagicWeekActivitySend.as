package func.magicWeekActivity
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class MagicWeekActivitySend
   {
      
      public function MagicWeekActivitySend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9190);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9192);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestRetro(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9194);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestCardOpen() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9196);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestButtonOpen(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9198);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

