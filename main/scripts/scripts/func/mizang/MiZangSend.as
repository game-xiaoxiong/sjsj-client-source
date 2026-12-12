package func.mizang
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class MiZangSend
   {
      
      public function MiZangSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9328);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestReward(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9330);
         _loc3_.writeShort(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

