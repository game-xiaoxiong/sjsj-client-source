package func.barracks.godCamp.teamRank
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class CampRankSend
   {
      
      public function CampRankSend()
      {
         super();
      }
      
      public static function requestAuctionPassData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9074);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestAuctionPassRank() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9076);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestAuctionPassStar() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9078);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestAuctionPassScore() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9080);
         SendData.sendGameData(_loc1_);
      }
   }
}

