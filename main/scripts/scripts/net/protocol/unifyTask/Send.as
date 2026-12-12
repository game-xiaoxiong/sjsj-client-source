package net.protocol.unifyTask
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      public function Send()
      {
         super();
      }
      
      public static function requestBallData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8297);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestRecoverReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8299);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestDeployReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8301);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestDeployAllReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8303);
         SendData.sendGameData(_loc1_);
      }
   }
}

