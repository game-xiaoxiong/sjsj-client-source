package func.sportGameThird.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class ChiBiSend
   {
      
      public function ChiBiSend()
      {
         super();
      }
      
      public static function request_campaign_data() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5560);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_campaign_reward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5562);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_campaign_set_soul(param1:int, param2:Array) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5564);
         _loc3_.writeShort(param1);
         _loc4_ = 0;
         while(_loc4_ < param1)
         {
            _loc3_.writeUTF(param2[_loc4_]);
            _loc4_++;
         }
         SendData.sendGameData(_loc3_);
      }
   }
}

