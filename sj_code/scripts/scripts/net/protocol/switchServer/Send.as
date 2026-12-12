package net.protocol.switchServer
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import net.protocol.Msg;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.room.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function confirmSwitch() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(Msg.PT_CONFIRM_SWITCH_SVR);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestEnterFightServerFromRoom(param1:int, param2:String, param3:String) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(Msg.PT_ENTER_FS);
         _loc4_.writeInt(param1);
         _loc4_.writeUTF(param2);
         _loc4_.writeUTF(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function requestLoginPk(param1:String, param2:String, param3:int, param4:int) : void
      {
         var _loc5_:ByteArray = BufferFactory.createBufferEx(Msg.PT_LOGIN_PK);
         _loc5_.writeUTF(param1);
         _loc5_.writeUTF(param2);
         _loc5_.writeInt(param3);
         _loc5_.writeInt(param4);
         SendData.sendGameData(_loc5_);
      }
      
      public static function requestHuntSounlEnterFightServer(param1:String, param2:String) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(Msg.PT_ENTER_HUNTERFS);
         _loc3_.writeUTF(param1);
         _loc3_.writeUTF(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestBackToGameServer(param1:String, param2:String, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(Msg.PT_BACK_TO_GS);
         _loc4_.writeUTF(param2);
         _loc4_.writeUTF(param1);
         _loc4_.writeShort(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function requestCloseConnect() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(Msg.PT_PK_START_ACK);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestPK2SwitchServer(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(Msg.PT_GROUP_SWITCH_BEGIN);
         _loc3_.writeInt(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestPK2SwitchServerEnd() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(Msg.PT_GROUP_SWITCH_END);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestCalculate(param1:int = 0, param2:int = 1) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(Msg.PT_GROUP_SWITCH_CALC);
         _loc3_.writeShort(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

