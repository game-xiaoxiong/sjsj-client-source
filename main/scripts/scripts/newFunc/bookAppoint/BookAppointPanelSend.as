package newFunc.bookAppoint
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class BookAppointPanelSend
   {
      
      public function BookAppointPanelSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30908);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestBook() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30910);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30916);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTaskReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30918);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestProgressReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30920);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

