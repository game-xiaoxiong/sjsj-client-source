package func.xiLeYuanXiao
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class XiLeYuanXiaoSend
   {
      
      public function XiLeYuanXiaoSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9416);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetSignReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9418);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestRetro(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9420);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGetTaskReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9422);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestMakeYuanXiao() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9424);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestDrawLot() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9426);
         SendData.sendGameData(_loc1_);
      }
   }
}

