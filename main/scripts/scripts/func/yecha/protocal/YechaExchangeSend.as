package func.yecha.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class YechaExchangeSend
   {
      
      public function YechaExchangeSend()
      {
         super();
      }
      
      public static function request_yecha_echange_data() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5544);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_yecha_exchange_item(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5540);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_yecha_gp_reward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5542);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

