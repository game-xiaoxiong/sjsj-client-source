package newFunc.hellSevenGod
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class HellSevenGodSend
   {
      
      public function HellSevenGodSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5778);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTaskReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5784);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestProtectReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5780);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestBigtReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5782);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestLottery(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5794);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

