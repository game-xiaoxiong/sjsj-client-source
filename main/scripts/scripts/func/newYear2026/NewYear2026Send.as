package func.newYear2026
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class NewYear2026Send
   {
      
      public function NewYear2026Send()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9394);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9396);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestRetroReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9398);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestDrawLots() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9400);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestProReward(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9402);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestFriendData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9404);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestFriendShareListData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9408);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSendCard(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(9406);
         _loc4_.writeInt(param1);
         _loc4_.writeInt(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
      }
   }
}

