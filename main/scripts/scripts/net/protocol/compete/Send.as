package net.protocol.compete
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import ui.prompt.PromptControl;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.compete.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function requestLeave() : void
      {
         PromptControl.getInstance().debugText("请求离开竞技打斗场景");
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28711);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestReward(param1:int) : void
      {
         PromptControl.getInstance().debugText("请求PK翻牌");
         var _loc2_:ByteArray = BufferFactory.createBufferEx(28713);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestIsCompeteOpen() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28734);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestPKDanData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5936);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestPKDanReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5938);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestPKDanExchange() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8681);
         SendData.sendGameData(_loc1_);
      }
   }
}

