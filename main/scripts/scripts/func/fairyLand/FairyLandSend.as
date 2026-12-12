package func.fairyLand
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class FairyLandSend
   {
      
      public function FairyLandSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9346);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9348);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

