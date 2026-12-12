package func.expedTreeman.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class ExpedTreeSend
   {
      
      public function ExpedTreeSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8515);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTaskReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8517);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestExchangeItem(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8521);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

