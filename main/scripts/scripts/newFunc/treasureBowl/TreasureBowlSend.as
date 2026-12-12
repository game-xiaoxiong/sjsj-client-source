package newFunc.treasureBowl
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class TreasureBowlSend
   {
      
      public function TreasureBowlSend()
      {
         super();
      }
      
      public static function requestGetAllData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9205);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestSetAllData(param1:int, param2:String, param3:String, param4:String, param5:String) : void
      {
         var _loc6_:ByteArray = BufferFactory.createBufferEx(9207);
         _loc6_.writeInt(param1);
         _loc6_.writeUTF(param2);
         _loc6_.writeUTF(param3);
         _loc6_.writeUTF(param4);
         _loc6_.writeUTF(param5);
         SendData.sendGameData(_loc6_);
      }
   }
}

