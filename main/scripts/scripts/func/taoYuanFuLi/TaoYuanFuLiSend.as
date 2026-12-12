package func.taoYuanFuLi
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class TaoYuanFuLiSend
   {
      
      public function TaoYuanFuLiSend()
      {
         super();
      }
      
      public static function requestData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9288);
         _loc2_.writeShort(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestOnline(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9290);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestDayReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9292);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestBuyCard() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9294);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestRetro() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9296);
         SendData.sendGameData(_loc1_);
      }
   }
}

