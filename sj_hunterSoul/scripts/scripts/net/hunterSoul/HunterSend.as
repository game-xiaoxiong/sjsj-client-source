package net.hunterSoul
{
   import cfg.Global;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import net.protocol.Msg;
   
   public class HunterSend
   {
      
      public static var CanSendPassReward:Boolean = false;
      
      public function HunterSend()
      {
         super();
      }
      
      public static function sendEnter(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:ByteArray = BufferFactory.createBufferEx(Msg.PT_ENTER_HUNTER);
         _loc5_.writeInt(param1);
         _loc5_.writeInt(param2);
         _loc5_.writeInt(param3);
         _loc5_.writeInt(param4);
         SendData.sendGameData(_loc5_);
      }
      
      public static function sendSelHunter() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(Msg.PT_SEL_HUNTER);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetHunterRes() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(Msg.PT_GET_HUNTER_RES);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendPassReward(param1:int) : void
      {
         if(!CanSendPassReward)
         {
            return;
         }
         var _loc2_:ByteArray = BufferFactory.createBufferEx(Msg.PT_PASS_REWARD);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendGetPassReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(Msg.PT_GET_PASSREWARD);
         SendData.sendGameData(_loc1_);
         leaveInstance();
      }
      
      public static function sendReqRepick() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(Msg.PT_VIPPASS_REWARD);
         SendData.sendGameData(_loc1_);
      }
      
      public static function leaveInstance() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(Msg.PT_LEAVE_PASS);
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.REQUEST_LEAVE_PASS));
         SendData.sendGameData(_loc1_);
      }
      
      public static function requstDrigBottleReward(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(Msg.PT_DRIFT_BOTTLE_REWARD);
         _loc3_.writeShort(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requstDrigBottleData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(Msg.PT_DRIFT_BOTTLE_GET_DATA);
         SendData.sendGameData(_loc1_);
      }
   }
}

