package func.VeteranReturn
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class VeteranReturnSend
   {
      
      public function VeteranReturnSend()
      {
         super();
      }
      
      public static function requestVeteranReturnDataValue() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8847);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestVeteranReturnData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9178);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestVeteranReturnOnceReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9180);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestVeteranReturnSoulReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9182);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestVeteranReturnReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9184);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestSignReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9410);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestFuLiReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9412);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestJiJingReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9414);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

