package newFunc.auction
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class AuctionSend
   {
      
      public function AuctionSend()
      {
         super();
      }
      
      public static function requestAuctionStatus() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9059);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestAuctionGoodsList(param1:int) : void
      {
         if(param1 == 2)
         {
            AuctionControl.getInstance().auctionGoodsList = [];
         }
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9061);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendPrice(param1:String, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9063);
         _loc3_.writeUTF(param1);
         _loc3_.writeInt(param2);
         _loc3_.writeInt(AuctionControl.getInstance().isOnePrice);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendMyAuctionList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9065);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestShareDataList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9067);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetShareData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9069);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestCampAuctionList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9071);
         SendData.sendGameData(_loc1_);
      }
   }
}

