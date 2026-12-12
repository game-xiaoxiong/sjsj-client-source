package subFuncControl.pkReward2v2
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class PkReward2v2Send
   {
      
      public function PkReward2v2Send()
      {
         super();
      }
      
      public static function request_dream_battlefield_data() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8726);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_dream_battlefield_reward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8728);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

