package func.hotBloodFight
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class HotBloodFightSend
   {
      
      public function HotBloodFightSend()
      {
         super();
      }
      
      public static function requestHotBloodData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30335);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestHotBloodRankData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30337);
         SendData.sendGameData(_loc1_);
      }
   }
}

