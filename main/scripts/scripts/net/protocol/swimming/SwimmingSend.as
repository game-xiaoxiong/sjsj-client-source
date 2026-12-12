package net.protocol.swimming
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class SwimmingSend
   {
      
      public function SwimmingSend()
      {
         super();
      }
      
      public static function requestSwimmingData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8551);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestReweard(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8553);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

