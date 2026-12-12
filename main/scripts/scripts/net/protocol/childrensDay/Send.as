package net.protocol.childrensDay
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "protocol.childrensDay.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function requestLogin61Reward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8802);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestLogin61DragonData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8800);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestMakeZongzi(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8803);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestMetialInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8816);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestPutZongzi(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8818);
         _loc3_.writeInt(param2);
         _loc3_.writeInt(param1);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestThrowZongziReward(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8820);
         _loc3_.writeInt(param2);
         _loc3_.writeInt(param1);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestThrowZongziInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8822);
         SendData.sendGameData(_loc1_);
      }
   }
}

