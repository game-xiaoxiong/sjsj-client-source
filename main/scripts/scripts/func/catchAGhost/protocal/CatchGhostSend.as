package func.catchAGhost.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class CatchGhostSend
   {
      
      public function CatchGhostSend()
      {
         super();
      }
      
      public static function request_catch_ghost_data() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8477);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_catch_ghost_enter_area(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8481);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_catch_ghost_catch(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8483);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_catch_ghost_exchange(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8485);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_catch_ghost_buy_step() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8667);
         SendData.sendGameData(_loc1_);
      }
   }
}

