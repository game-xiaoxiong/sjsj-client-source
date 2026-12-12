package func.GeneralRanking
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class GeneralRankingSend
   {
      
      public function GeneralRankingSend()
      {
         super();
      }
      
      public static function requestRank(param1:String = "SOUL_100_COUNT", param2:int = 0) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30276);
         _loc3_.writeUTF(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8865);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestPKRaceRank() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28835);
         SendData.sendGameData(_loc1_);
      }
   }
}

