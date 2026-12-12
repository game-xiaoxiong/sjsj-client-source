package func.lantern.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class LanternSend
   {
      
      public function LanternSend()
      {
         super();
      }
      
      public static function requestLanternData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8424);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestMakeLanterns(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8432);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestFloatALantern(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8426);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGetALantern() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8428);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestAnswerRiddleRes(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8430);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestLanternMoneyExchange(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8434);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestRiddleReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8436);
         SendData.sendGameData(_loc1_);
      }
   }
}

