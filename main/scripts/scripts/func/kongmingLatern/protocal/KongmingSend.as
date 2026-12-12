package func.kongmingLatern.protocal
{
   import flash.utils.ByteArray;
   import func.kongmingLatern.KongmingLaternControl;
   import net.BufferFactory;
   import net.SendData;
   import ui.newGuide.NewGuideControl;
   
   public class KongmingSend
   {
      
      public function KongmingSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8583);
         SendData.sendGameData(_loc1_);
      }
      
      public static function getFire() : void
      {
         if(NewGuideControl.getInstance().isInGuide())
         {
            return;
         }
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8585);
         SendData.sendGameData(_loc1_);
      }
      
      public static function flyALatern(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8587);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function getReward() : void
      {
         KongmingLaternControl.getInstance().allData.lastRealActWishId = KongmingLaternControl.getInstance().allData.realActWishId;
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8589);
         SendData.sendGameData(_loc1_);
      }
      
      public static function clearRecord() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8591);
         SendData.sendGameData(_loc1_);
      }
      
      public static function extraReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8911);
         SendData.sendGameData(_loc1_);
      }
   }
}

