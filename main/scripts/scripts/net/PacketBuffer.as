package net
{
   import flash.utils.ByteArray;
   
   public class PacketBuffer
   {
      
      public static var ENGINE_HEAD_LENGTH:int = 4;
      
      public static var PACKET_TYPE_LENGTH:int = 2;
      
      private var m_buf:ByteArray;
      
      public function PacketBuffer()
      {
         super();
      }
      
      public function push(param1:ByteArray) : void
      {
         var _loc2_:uint = 0;
         if(m_buf == null)
         {
            m_buf = param1;
         }
         else
         {
            _loc2_ = m_buf.position;
            m_buf.position = m_buf.length;
            m_buf.writeBytes(param1);
            m_buf.position = _loc2_;
         }
      }
      
      public function getPackets() : Array
      {
         var _loc8_:ByteArray = null;
         var _loc4_:uint = 0;
         var _loc1_:uint = 0;
         var _loc9_:uint = 0;
         var _loc2_:uint = 0;
         var _loc5_:int = 0;
         var _loc7_:uint = 0;
         var _loc6_:uint = 0;
         var _loc3_:Array = [];
         while(m_buf.bytesAvailable >= ENGINE_HEAD_LENGTH)
         {
            _loc4_ = m_buf.readUnsignedInt();
            _loc4_ = _loc4_ - ENGINE_HEAD_LENGTH;
            if(m_buf.bytesAvailable < _loc4_)
            {
               trace("[NET] - B len = " + _loc4_ + " pos = " + m_buf.position + " av = " + m_buf.bytesAvailable);
               _loc8_ = BufferFactory.createBuffer();
               m_buf.position -= 4;
               _loc8_.writeBytes(m_buf,m_buf.position,m_buf.bytesAvailable);
               m_buf = _loc8_;
               m_buf.position = 0;
               trace("[NET] - E len = " + _loc4_ + " pos = " + m_buf.position + " av = " + m_buf.bytesAvailable);
               return _loc3_;
            }
            _loc1_ = m_buf.readUnsignedShort();
            _loc4_ -= 2;
            if(_loc1_ == 277)
            {
               _loc9_ = m_buf.readUnsignedShort();
               _loc4_ -= 2;
               if(_loc9_ <= 0)
               {
                  trace("getPackets SPT_SNAPSHOT cb == 0");
                  throw Error("getPackets SPT_SNAPSHOT cb == 0");
               }
               _loc2_ = 0;
               _loc5_ = 0;
               while(_loc5_ < _loc9_)
               {
                  _loc7_ = m_buf.readUnsignedShort();
                  _loc7_ = _loc7_ - 2;
                  if(_loc7_ > m_buf.bytesAvailable)
                  {
                     trace("getPackets SPT_SNAPSHOT subLen is err",_loc7_,m_buf.bytesAvailable,_loc2_);
                     throw Error("getPackets SPT_SNAPSHOT subLen is err");
                  }
                  _loc6_ = m_buf.readUnsignedShort();
                  _loc7_ -= 2;
                  _loc8_ = BufferFactory.createBuffer();
                  _loc8_.writeShort(_loc6_);
                  if(_loc7_ > 0)
                  {
                     m_buf.readBytes(_loc8_,_loc8_.length,_loc7_);
                  }
                  _loc8_.position = 0;
                  _loc3_.push(_loc8_);
                  _loc2_ = _loc6_;
                  _loc5_++;
               }
            }
            else
            {
               _loc8_ = BufferFactory.createBuffer();
               _loc8_.writeShort(_loc1_);
               if(_loc4_ > 0)
               {
                  m_buf.readBytes(_loc8_,_loc8_.length,_loc4_);
               }
               _loc8_.position = 0;
               _loc3_.push(_loc8_);
            }
            if(m_buf.bytesAvailable <= 0)
            {
               m_buf = null;
               break;
            }
         }
         return _loc3_;
      }
      
      public function clear() : void
      {
         m_buf = null;
      }
   }
}

