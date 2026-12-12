package func.changcheng
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class ChangChengSend
   {
      
      public function ChangChengSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9308);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestOnlineReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9310);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestDonate() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9312);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestProgressReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9314);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestLetter(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9316);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestGetSignReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9477);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestRetro() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9479);
         SendData.sendGameData(_loc1_);
      }
   }
}

