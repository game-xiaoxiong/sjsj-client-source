package net.protocol.pk
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import ui.log.LogManager;
   import ui.prompt.PromptControl;
   
   public final class Send
   {
      
      private static const PACKAGE_STR:String = "protocol.pk.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function sendInvitePK(param1:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5888);
         _loc3_.writeInt(param1);
         SendData.sendGameData(_loc3_);
         var _loc2_:String = "正在邀请对方切磋，请等待";
         PromptControl.getInstance().autoDestroyText(_loc2_);
         LogManager.logTrace("protocol.pk.Send","发送玩家邀请PK：",param1);
      }
      
      public static function sendAnswerPK(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5890);
         _loc2_.writeByte(param1);
         SendData.sendGameData(_loc2_);
         LogManager.logTrace("protocol.pk.Send","发送玩家回应PK：",param1);
      }
      
      public static function sendGenerals(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(5895);
         _loc4_.writeInt(param1);
         _loc4_.writeInt(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
         LogManager.logTrace("protocol.pk.Send","发送玩家武将id：",param1,param2,param3);
      }
      
      public static function sendLoadResOK() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5907);
         _loc1_.writeInt(1);
         SendData.sendGameData(_loc1_);
      }
   }
}

