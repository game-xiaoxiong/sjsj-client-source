package func.yuandan2015
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Yuandan2015Send
   {
      
      public function Yuandan2015Send()
      {
         super();
      }
      
      public static function request_eggs_data() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8765);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_eggs_crack(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8767);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_eggs_exch(param1:int, param2:int, param3:Array, param4:int) : void
      {
         var _loc6_:int = 0;
         var _loc5_:ByteArray = BufferFactory.createBufferEx(8769);
         _loc5_.writeUnsignedInt(param1);
         _loc5_.writeUnsignedInt(param2);
         _loc6_ = 0;
         while(_loc6_ < param2)
         {
            _loc5_.writeUnsignedInt(param3[_loc6_]);
            _loc6_++;
         }
         _loc5_.writeUnsignedInt(param4);
         SendData.sendGameData(_loc5_);
      }
   }
}

