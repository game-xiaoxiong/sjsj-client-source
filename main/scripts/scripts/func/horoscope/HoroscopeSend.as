package func.horoscope
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class HoroscopeSend
   {
      
      public function HoroscopeSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30630);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestLogin() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30632);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestCardLottery(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30634);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30636);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestExchange(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30638);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestSandGlassDisCount(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30646);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

