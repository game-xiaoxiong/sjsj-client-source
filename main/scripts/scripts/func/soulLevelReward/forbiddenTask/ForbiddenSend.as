package func.soulLevelReward.forbiddenTask
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class ForbiddenSend
   {
      
      public function ForbiddenSend()
      {
         super();
      }
      
      public static function requestData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8385);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8387);
         SendData.sendGameData(_loc1_);
      }
   }
}

