package func.awakeWeaponSystem.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class WeaponMaterialSend
   {
      
      public function WeaponMaterialSend()
      {
         super();
      }
      
      public static function request_get_awake_bag() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1096);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_synth_awake_ball(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1098);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_soul_weapon_awake(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1105);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function request_soul_set_awake_ball(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1100);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function request_force_star_up(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1107);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

