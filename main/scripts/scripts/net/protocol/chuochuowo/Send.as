package net.protocol.chuochuowo
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      public function Send()
      {
         super();
      }
      
      public static function requestScratchData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8287);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requesetScratchSoul(param1:int = 1, param2:int = 1) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8289);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requesetScratchSunce(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8291);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requesetScratchExchange(param1:int, param2:Array, param3:int = 0, param4:int = 0) : void
      {
         var _loc6_:int = 0;
         var _loc5_:ByteArray = BufferFactory.createBufferEx(8293);
         _loc5_.writeInt(param1);
         _loc5_.writeShort(param3);
         _loc5_.writeInt(param4);
         _loc6_ = 0;
         while(_loc6_ < param2.length)
         {
            _loc5_.writeInt(param2[_loc6_]);
            _loc6_++;
         }
         SendData.sendGameData(_loc5_);
      }
      
      public static function requesetScratchExtendAbility(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8295);
         _loc3_.writeShort(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

