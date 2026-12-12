package newFunc.qiHunPass.data
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class QiHunPassSend
   {
      
      public function QiHunPassSend()
      {
         super();
      }
      
      public static function requestTeamListData(param1:*) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30369);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestMatch(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30371);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30375);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetChallengRewardData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30377);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestChangeRoom(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30379);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestExchange(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1224);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

