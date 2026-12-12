package func.signIn.nationday.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class NationDay20140928Send
   {
      
      public function NationDay20140928Send()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8669);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestStartGame() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8671);
         SendData.sendGameData(_loc1_,true);
      }
      
      public static function requestChangeCard(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8673);
         _loc2_.writeShort(5);
         _loc3_ = 1;
         while(_loc3_ <= 5)
         {
            _loc2_.writeShort(int(param1[_loc3_]));
            _loc3_++;
         }
         SendData.sendGameData(_loc2_,true);
      }
      
      public static function requestSubmitGame(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8675);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_,true);
      }
      
      public static function requestBuyStar(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8677);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGetStarReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8679);
         SendData.sendGameData(_loc1_,true);
      }
   }
}

