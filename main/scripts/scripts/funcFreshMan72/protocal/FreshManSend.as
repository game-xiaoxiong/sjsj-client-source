package funcFreshMan72.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class FreshManSend
   {
      
      public function FreshManSend()
      {
         super();
      }
      
      public static function request_taoyuan_encounter_data() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8493);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_taoyuan_encounter_cond_reward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8497);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_taoyuan_encounter_final_reward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8499);
         SendData.sendGameData(_loc1_);
      }
   }
}

