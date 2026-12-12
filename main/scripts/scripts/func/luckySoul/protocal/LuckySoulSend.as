package func.luckySoul.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class LuckySoulSend
   {
      
      public function LuckySoulSend()
      {
         super();
      }
      
      public static function requestData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8653);
         _loc1_.writeInt(1);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestLottery(param1:*) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1824);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestExchange(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1828);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8867);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

