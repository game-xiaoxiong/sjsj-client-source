package func.lingJu
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class LingJuSend
   {
      
      public function LingJuSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8873);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestBuildPlatform(param1:Array) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8875);
         _loc2_.writeUnsignedInt(param1[0]);
         _loc2_.writeUnsignedInt(param1[1]);
         _loc2_.writeUnsignedInt(param1[2]);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestBuildPlatformReductTime(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8877);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestBuildPlatformReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8879);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestBuildPlatformExchange() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8881);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestBuildPlatformToast() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8883);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestBigReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8885);
         SendData.sendGameData(_loc1_);
      }
   }
}

