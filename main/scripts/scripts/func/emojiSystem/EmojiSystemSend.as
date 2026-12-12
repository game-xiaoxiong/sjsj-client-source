package func.emojiSystem
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class EmojiSystemSend
   {
      
      public function EmojiSystemSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8828);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestUseReward(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:ByteArray = BufferFactory.createBufferEx(8830);
         _loc5_.writeUnsignedInt(param1);
         _loc5_.writeUnsignedInt(param2);
         _loc5_.writeUnsignedInt(param3);
         _loc5_.writeUnsignedInt(param4);
         SendData.sendGameData(_loc5_);
      }
      
      public static function requestUseEmoji(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8832);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

