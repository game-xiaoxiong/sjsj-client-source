package func.fireWork
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class FireWorkSend
   {
      
      public function FireWorkSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9332);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestOnlineReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9334);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestDonate() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9336);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestProgressReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9338);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestDispatchSoul(param1:String, param2:String, param3:String) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(9340);
         _loc4_.writeUTF(param1);
         _loc4_.writeUTF(param2);
         _loc4_.writeUTF(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function requestTaskReward(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9342);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestLottery(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9344);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

