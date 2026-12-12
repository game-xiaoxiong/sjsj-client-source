package func.TaoBaoPlan
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class TaoBaoPlanSend
   {
      
      public function TaoBaoPlanSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9259);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestPlant() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9261);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestProReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9263);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestFeed(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9267);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestPickWaterOrFlower(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9265);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestLottery() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9278);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestWish(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9275);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestDispatchSoul(param1:int, param2:Array) : void
      {
         var _loc6_:int = 0;
         var _loc4_:String = null;
         var _loc5_:ByteArray = BufferFactory.createBufferEx(9271);
         _loc5_.writeShort(param1);
         var _loc3_:int = int(param2.length);
         _loc5_.writeShort(_loc3_);
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc4_ = param2[_loc6_];
            _loc5_.writeUTF(_loc4_);
            _loc6_++;
         }
         SendData.sendGameData(_loc5_);
      }
      
      public static function requestRefreshTask() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9269);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTaskReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9273);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestExch(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9280);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestShanZiReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9282);
         SendData.sendGameData(_loc1_);
      }
   }
}

