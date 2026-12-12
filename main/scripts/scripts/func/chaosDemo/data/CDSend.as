package func.chaosDemo.data
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class CDSend
   {
      
      public function CDSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30357);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestMatch(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30359);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30362);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestRankData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30365);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetChallengRewardData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30367);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

