package net
{
   import flash.utils.ByteArray;
   import flash.utils.Endian;
   
   public class BufferFactory
   {
      
      public function BufferFactory()
      {
         super();
      }
      
      public static function createBuffer() : ByteArray
      {
         var _loc1_:ByteArray = new ByteArray();
         _loc1_.endian = Endian.LITTLE_ENDIAN;
         _loc1_.position = 0;
         return _loc1_;
      }
      
      public static function createBufferEx(param1:int) : ByteArray
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.endian = Endian.LITTLE_ENDIAN;
         _loc2_.position = 0;
         _loc2_.writeShort(param1);
         return _loc2_;
      }
   }
}

