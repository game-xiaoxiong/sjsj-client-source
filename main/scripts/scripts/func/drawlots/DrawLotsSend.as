package func.drawlots
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class DrawLotsSend
   {
      
      public function DrawLotsSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9384);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestLottery() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9386);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTaskReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9388);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestAreaReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9390);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestProReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9392);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

