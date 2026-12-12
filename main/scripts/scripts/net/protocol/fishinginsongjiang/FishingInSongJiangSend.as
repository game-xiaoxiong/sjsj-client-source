package net.protocol.fishinginsongjiang
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class FishingInSongJiangSend
   {
      
      public function FishingInSongJiangSend()
      {
         super();
      }
      
      public static function requestFoodFinishingData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8708);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestFoodFinishing(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8710);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestFoodExchange(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8712);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

