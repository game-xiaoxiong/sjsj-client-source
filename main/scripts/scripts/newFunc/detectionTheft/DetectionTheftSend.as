package newFunc.detectionTheft
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class DetectionTheftSend
   {
      
      public function DetectionTheftSend()
      {
         super();
      }
      
      public static function getSpyNationList(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30298);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function getSpyPositionRecall(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30300);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function getSpySetSpy(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30302);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function getSpyRespSpy(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30304);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function getSpyCatchSpy(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30306);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function getCatchReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30308);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function getSpyClueList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30310);
         SendData.sendGameData(_loc1_);
      }
      
      public static function getSpyExchangeClue() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30312);
         SendData.sendGameData(_loc1_);
      }
      
      public static function getSpyHide() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30314);
         SendData.sendGameData(_loc1_);
      }
      
      public static function getSpyCommit(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30316);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function getSpyCommitReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30318);
         SendData.sendGameData(_loc1_);
      }
   }
}

