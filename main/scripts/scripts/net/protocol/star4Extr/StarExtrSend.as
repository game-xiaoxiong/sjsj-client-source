package net.protocol.star4Extr
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class StarExtrSend
   {
      
      public function StarExtrSend()
      {
         super();
      }
      
      public static function requestAddStarReward(param1:Array) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8422);
         _loc2_.writeByte(param1.length);
         for each(var _loc3_:Array in param1)
         {
            _loc2_.writeInt(_loc3_[0]);
            _loc2_.writeInt(_loc3_[1]);
         }
         SendData.sendGameData(_loc2_);
      }
   }
}

