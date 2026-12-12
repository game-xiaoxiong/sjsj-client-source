package func.kingdom.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class KingdomWallSend
   {
      
      public function KingdomWallSend()
      {
         super();
      }
      
      public static function request_unify_expedition_set_wall_soul(param1:String) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30495);
         _loc2_.writeUTF(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_unify_expedition_buy_wall_soldier(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30497);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_unify_expedition_equip_wall_soldier(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30499);
         var _loc4_:int = int(param1.length);
         _loc2_.writeInt(_loc4_);
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_.writeInt(param1[_loc3_]);
            _loc3_++;
         }
         SendData.sendGameData(_loc2_);
      }
   }
}

