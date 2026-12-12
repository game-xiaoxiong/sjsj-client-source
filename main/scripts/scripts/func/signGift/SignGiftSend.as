package func.signGift
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class SignGiftSend
   {
      
      public function SignGiftSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9378);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetReward(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9380);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestRetroReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9382);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestSignShopBuy(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9470);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

