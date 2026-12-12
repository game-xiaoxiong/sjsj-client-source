package func.hell.hellMap.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class HellMapSend
   {
      
      public function HellMapSend()
      {
         super();
      }
      
      public static function request_hell_map_data() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8629);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_hell_map_suggest_camp() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8631);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_hell_map_select_camp(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8633);
         _loc2_.writeByte(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_hell_map_get_task(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8635);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_hell_map_refresh_task(param1:int = 0) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8637);
         _loc2_.writeByte(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_hell_map_get_cond_reward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8639);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_hell_map_exchange(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8641);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_hell_map_reputation_reward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8643);
         SendData.sendGameData(_loc1_);
      }
   }
}

