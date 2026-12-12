package func.skinReserveActivity
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class SkinReserveSend
   {
      
      public function SkinReserveSend()
      {
         super();
      }
      
      public static function requestOrderDiscountData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30286);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestOrderDiscountBook() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30288);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestOrderDiscountBuy(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30290);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

