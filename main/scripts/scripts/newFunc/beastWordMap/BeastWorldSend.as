package newFunc.beastWordMap
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class BeastWorldSend
   {
      
      public function BeastWorldSend()
      {
         super();
      }
      
      public static function requestBeastGiveData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1184);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestBeastGiveReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1186);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestMoringStarReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8913);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestBeastSpeedRank(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8928);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestBeastRankList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8956);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestBeastRankData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8958);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestBeastRankTaskReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8960);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestBeastRankExch(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8962);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

