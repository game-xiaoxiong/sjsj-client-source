package newFunc.thousandTower
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class ThousandTowerSend
   {
      
      public function ThousandTowerSend()
      {
         super();
      }
      
      public static function requestThousandTowerData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30611);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestThousandTowerRankData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30609);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestEnterThousandTower() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30607);
         _loc1_.writeInt(ThousandTowerControl.getInstance().isCurrLayer);
         SendData.sendGameData(_loc1_);
      }
   }
}

