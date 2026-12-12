package net.protocol.preventIndulge
{
   import data.PlatformAuthData;
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.preventIndulge.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function sendRegisterSuccessInfo(param1:int, param2:int, param3:int, param4:String, param5:int = 0) : void
      {
         var _loc6_:ByteArray = BufferFactory.createBufferEx(532);
         if(param5 == 0)
         {
            _loc6_.writeInt(param1);
            _loc6_.writeInt(param2);
            _loc6_.writeInt(param3);
            _loc6_.writeUTF(param4.toUpperCase());
            _loc6_.writeInt(0);
         }
         else
         {
            _loc6_.writeInt(PlatformAuthData.uid);
            _loc6_.writeUnsignedInt(int(PlatformAuthData.time / 1000));
            _loc6_.writeInt(PlatformAuthData.fcm);
            _loc6_.writeUTF(PlatformAuthData.sig);
            _loc6_.writeUnsignedInt(1);
            _loc6_.writeUTF(PlatformAuthData.url);
         }
         SendData.sendGameData(_loc6_);
      }
   }
}

