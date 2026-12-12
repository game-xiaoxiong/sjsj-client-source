package func.kingdom.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class KingdomAttackSend
   {
      
      public function KingdomAttackSend()
      {
         super();
      }
      
      public static function request_unify_expedition_revenge(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30514);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_unify_expedition_get_defense_reward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30503);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_unify_expedition_start_match() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30502);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_unify_expedition_quit_fight() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30504);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_unify_expedition_test_defense() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30506);
         SendData.sendGameData(_loc1_);
      }
   }
}

