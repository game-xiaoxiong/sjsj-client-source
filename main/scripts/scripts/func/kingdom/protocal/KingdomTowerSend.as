package func.kingdom.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class KingdomTowerSend
   {
      
      public function KingdomTowerSend()
      {
         super();
      }
      
      public static function request_unify_tower_make_arrow() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30511);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_unify_tower_get_reward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30512);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

