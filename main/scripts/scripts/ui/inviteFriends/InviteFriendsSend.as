package ui.inviteFriends
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class InviteFriendsSend
   {
      
      public function InviteFriendsSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(3404);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTaskReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(3406);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestFlyBackReward(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(3408);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestCancle(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(3410);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestCharge(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(3412);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

