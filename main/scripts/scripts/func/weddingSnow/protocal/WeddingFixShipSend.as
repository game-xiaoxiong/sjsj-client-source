package func.weddingSnow.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class WeddingFixShipSend
   {
      
      public function WeddingFixShipSend()
      {
         super();
      }
      
      public static function request_fix_tree_data() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5545);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_fix_ship_cut_tree(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5547);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_fix_ship_get_axe() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5551);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_fix_ship_fix(param1:int = 1) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5549);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

