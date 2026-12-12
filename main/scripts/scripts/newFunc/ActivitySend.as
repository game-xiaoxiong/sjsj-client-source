package newFunc
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class ActivitySend
   {
      
      public function ActivitySend()
      {
         super();
      }
      
      public static function requestData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9048);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestExchange(param1:int = 0, param2:int = 0, param3:int = 1) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(9050);
         _loc4_.writeInt(param1);
         _loc4_.writeInt(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function requestTrainingCampData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9053);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTrainingCampTaskReward(param1:int = 0) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9055);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestTrainingCampScoreReward(param1:int = 0) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9057);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestTypeGuide(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5792);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestDoubleMaterialData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9456);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestDoubleMaterialReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9458);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestSetDoubleMaterial(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9472);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

