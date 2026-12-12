package utils
{
   import flash.utils.ByteArray;
   
   public class ByteArrayUtilsForRead
   {
      
      private static var m_readInfo:String = "";
      
      public function ByteArrayUtilsForRead()
      {
         super();
      }
      
      public static function flagLoopStart() : void
      {
         m_readInfo += "【\n";
      }
      
      public static function flagLoopEnd() : void
      {
         m_readInfo += "】\n";
      }
      
      public static function clearReadInfo() : String
      {
         var _loc1_:String = m_readInfo;
         m_readInfo = "";
         return _loc1_;
      }
      
      public static function readBoolean(param1:ByteArray, param2:String = "") : Boolean
      {
         var _loc3_:Boolean = param1.readBoolean();
         if(param2 != "")
         {
            m_readInfo += "\t" + param2 + ":" + _loc3_;
            return _loc3_;
         }
         m_readInfo += "\tBoolean:" + _loc3_;
         return _loc3_;
      }
      
      public static function readInt(param1:ByteArray, param2:String = "") : int
      {
         var _loc3_:int = param1.readInt();
         if(param2 != "")
         {
            m_readInfo += "\t" + param2 + ":" + _loc3_;
            return _loc3_;
         }
         m_readInfo += "\tInt:" + _loc3_;
         return _loc3_;
      }
      
      public static function readByte(param1:ByteArray, param2:String = "") : int
      {
         var _loc3_:int = param1.readByte();
         if(param2 != "")
         {
            m_readInfo += "\t" + param2 + ":" + _loc3_;
            return _loc3_;
         }
         m_readInfo += "\tByte:" + _loc3_;
         return _loc3_;
      }
      
      public static function readShort(param1:ByteArray, param2:String = "") : int
      {
         var _loc3_:int = param1.readShort();
         if(param2 != "")
         {
            m_readInfo += "\t" + param2 + ":" + _loc3_;
            return _loc3_;
         }
         m_readInfo += "\tShort:" + _loc3_;
         return _loc3_;
      }
      
      public static function readUnsignedInt(param1:ByteArray, param2:String = "") : uint
      {
         var _loc3_:uint = param1.readUnsignedInt();
         if(param2 != "")
         {
            m_readInfo += "\t" + param2 + ":" + _loc3_;
            return _loc3_;
         }
         m_readInfo += "\tUInt:" + _loc3_;
         return _loc3_;
      }
      
      public static function readUnsignedShort(param1:ByteArray, param2:String = "") : uint
      {
         var _loc3_:uint = param1.readUnsignedShort();
         if(param2 != "")
         {
            m_readInfo += "\t" + param2 + ":" + _loc3_;
            return _loc3_;
         }
         m_readInfo += "\tUShort:" + _loc3_;
         return _loc3_;
      }
      
      public static function readUnsignedByte(param1:ByteArray, param2:String = "") : uint
      {
         var _loc3_:uint = param1.readUnsignedByte();
         if(param2 != "")
         {
            m_readInfo += "\t" + param2 + ":" + _loc3_;
            return _loc3_;
         }
         m_readInfo += "\tUByte:" + _loc3_;
         return _loc3_;
      }
      
      public static function readUTF(param1:ByteArray, param2:String = "") : String
      {
         var _loc3_:String = param1.readUTF();
         if(param2 != "")
         {
            m_readInfo += "\t" + param2 + ":" + _loc3_;
            return _loc3_;
         }
         m_readInfo += "\tString:" + _loc3_;
         return _loc3_;
      }
      
      public static function readDouble(param1:ByteArray, param2:String = "") : Number
      {
         var _loc3_:Number = param1.readDouble();
         if(param2 != "")
         {
            m_readInfo += "\t" + param2 + ":" + _loc3_;
            return _loc3_;
         }
         m_readInfo += "\tDouble:" + _loc3_;
         return _loc3_;
      }
      
      public static function readFloat(param1:ByteArray, param2:String = "") : Number
      {
         var _loc3_:Number = param1.readFloat();
         if(param2 != "")
         {
            m_readInfo += "\t" + param2 + ":" + _loc3_;
            return _loc3_;
         }
         m_readInfo += "\tFloat:" + _loc3_;
         return _loc3_;
      }
   }
}

