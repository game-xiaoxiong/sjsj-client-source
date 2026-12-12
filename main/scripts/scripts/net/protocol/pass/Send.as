package net.protocol.pass
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "protocol.task.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function getPassList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5376);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetPassReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5398);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendReSel() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5410);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendEnterPass(param1:int, param2:int, param3:int = 0) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(5378);
         _loc4_.writeInt(param1);
         _loc4_.writeInt(param2);
         if(param3 != 0)
         {
            _loc4_.writeInt(param3);
         }
         SendData.sendGameData(_loc4_);
      }
      
      public static function sendReqRepick() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5390);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendPassReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5388);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendSSos(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5381);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendVIPRevive() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5407);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendHitNum(param1:int, param2:int = 0) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5403);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendChangeGhost() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5417);
         trace("发送转换成Ghost的协议。");
         SendData.sendGameData(_loc1_);
      }
      
      public static function getSpecialPassInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5513);
         SendData.sendGameData(_loc1_);
      }
   }
}

