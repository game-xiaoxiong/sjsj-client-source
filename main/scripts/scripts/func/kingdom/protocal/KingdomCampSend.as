package func.kingdom.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class KingdomCampSend
   {
      
      public function KingdomCampSend()
      {
         super();
      }
      
      public static function request_barrack_train_data() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1832);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_barrack_train_soul(param1:int, param2:String, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1834);
         _loc4_.writeInt(param1);
         _loc4_.writeUTF(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function request_barrack_train_finish(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1836);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function request_barrack_train_speed_up(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1838);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

