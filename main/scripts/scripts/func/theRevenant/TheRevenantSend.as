package func.theRevenant
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class TheRevenantSend
   {
      
      public function TheRevenantSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9360);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestCallBoss(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9362);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGiveUpBoss(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9364);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestBossPass(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9366);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestShareBoss(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9368);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestFriendListData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9376);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestHelpData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9370);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestRankData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9372);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestExchange(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9374);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

