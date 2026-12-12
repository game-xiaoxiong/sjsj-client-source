package net.protocol.mail
{
   import data.mail.*;
   import data.propData.*;
   import flash.utils.*;
   import net.*;
   import utils.*;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = getQualifiedClassName(Send);
      
      public function Send()
      {
         super();
      }
      
      public static function sendMail(param1:MailMessage) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ByteArray = BufferFactory.createBufferEx(2816);
         _loc2_.writeUTF(param1.to);
         _loc2_.writeUTF(param1.subject);
         _loc2_.writeUTF(param1.body);
         _loc2_.writeInt(param1.remitter);
         _loc2_.writeByte(param1.getAttachmentCount());
         while(_loc3_ < param1.attachments.length)
         {
            if(param1.attachments[_loc3_] != -1)
            {
               _loc2_.writeByte(PropBaseData(param1.attachments[_loc3_]).index);
               _loc2_.writeInt(PropBaseData(param1.attachments[_loc3_]).curHeapNum);
            }
            _loc3_++;
         }
         SendData.sendGameData(_loc2_);
      }
      
      public static function getMailList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(2817);
         SendData.sendGameData(_loc1_);
      }
      
      public static function deleteMail(param1:MailMessage) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(2819);
         _loc2_.writeInt(1);
         _loc2_.writeInt(param1.id);
         SendData.sendGameData(_loc2_);
      }
      
      public static function deleteMails(param1:Array) : void
      {
         var _loc5_:MailMessage = null;
         if(!param1 || param1.length == 0)
         {
            return;
         }
         var _loc2_:int = int(param1.length);
         var _loc3_:ByteArray = BufferFactory.createBufferEx(2819);
         _loc3_.writeInt(_loc2_);
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = param1[_loc4_] as MailMessage;
            _loc3_.writeInt(_loc5_.id);
            _loc4_++;
         }
         SendData.sendGameData(_loc3_);
      }
      
      public static function receiveMails(param1:Array) : void
      {
         var _loc5_:MailMessage = null;
         if(!param1 || param1.length == 0)
         {
            return;
         }
         var _loc2_:int = int(param1.length);
         var _loc3_:ByteArray = BufferFactory.createBufferEx(2831);
         _loc3_.writeInt(_loc2_);
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = param1[_loc4_] as MailMessage;
            _loc3_.writeInt(_loc5_.id);
            _loc4_++;
         }
         SendData.sendGameData(_loc3_);
      }
      
      public static function getMailDetail(param1:MailMessage) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(2818);
         _loc2_.writeInt(param1.id);
         SendData.sendGameData(_loc2_);
      }
      
      public static function getAttachement(param1:int, param2:int) : void
      {
      }
      
      public static function getRemitter(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(2822);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

