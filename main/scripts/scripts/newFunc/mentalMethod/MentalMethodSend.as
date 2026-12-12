package newFunc.mentalMethod
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class MentalMethodSend
   {
      
      public function MentalMethodSend()
      {
         super();
      }
      
      public static function requestMentalMethodData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9044);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestBagData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9030);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestMaterialData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9042);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendUnEquipMentalMehtod(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9203);
         _loc3_.writeShort(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendLearnMentalMehtod(param1:int, param2:int = 1) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9032);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendReplaceMentalMehtod(param1:int, param2:int, param3:int, param4:String, param5:String) : void
      {
         var _loc6_:ByteArray = BufferFactory.createBufferEx(9034);
         _loc6_.writeInt(param1);
         _loc6_.writeInt(param2);
         _loc6_.writeInt(param3);
         _loc6_.writeUTF(param4);
         _loc6_.writeUTF(param5);
         SendData.sendGameData(_loc6_);
      }
      
      public static function sendStrenthenMentalMehtod(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:ByteArray = BufferFactory.createBufferEx(9036);
         _loc5_.writeInt(param1);
         _loc5_.writeInt(param2);
         _loc5_.writeInt(param3);
         _loc5_.writeInt(param4);
         SendData.sendGameData(_loc5_);
      }
      
      public static function sendResolveMentalMehtod(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc4_:ByteArray = BufferFactory.createBufferEx(9038);
         var _loc2_:int = int(param1.length);
         _loc4_.writeInt(_loc2_);
         var _loc3_:String = "";
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc3_ = param1[_loc5_];
            _loc4_.writeUTF(_loc3_);
            _loc5_++;
         }
         SendData.sendGameData(_loc4_);
      }
      
      public static function sendMilitary(param1:int = 1) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9040);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendStrenthenMaterialCompose(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9051);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendSplitWenZhang(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9224);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendChangeStrenthenOneClick(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9432);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

