package func.HiddenTreasure
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class HiddenTreasureSend
   {
      
      public function HiddenTreasureSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30624);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestExchange(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30626);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

