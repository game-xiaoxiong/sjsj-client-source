package func.WuShuangTrainPanel
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class WuShuangTrainSend
   {
      
      public function WuShuangTrainSend()
      {
         super();
      }
      
      public static function requestAllData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9356);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestPass(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9358);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestReward(param1:int) : void
      {
      }
   }
}

