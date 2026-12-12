package func.fakeWolong.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class FakeWolongSend
   {
      
      public function FakeWolongSend()
      {
         super();
      }
      
      public static function requestFakeWolongData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8446);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8448);
         SendData.sendGameData(_loc1_);
      }
   }
}

