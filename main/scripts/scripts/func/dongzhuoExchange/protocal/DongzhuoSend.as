package func.dongzhuoExchange.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class DongzhuoSend
   {
      
      public function DongzhuoSend()
      {
         super();
      }
      
      public static function requestData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8645);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestExchange(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8647);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestGetReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9046);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

