package net.protocol.godcatch
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class GodCatchSend
   {
      
      public function GodCatchSend()
      {
         super();
      }
      
      public static function requestGodCatchData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1128);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestEnterCatch(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1130);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestCatchGod(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1132);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestBuyPower() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1134);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestAppraisalGod(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1136);
         _loc4_.writeUnsignedInt(param1);
         _loc4_.writeUnsignedInt(param2);
         _loc4_.writeUnsignedInt(param3);
         SendData.sendGameData(_loc4_);
      }
   }
}

