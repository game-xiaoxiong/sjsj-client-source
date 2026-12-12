package net.protocol.mail
{
   import com.adobe.serialization.json.JSON;
   import com.adobe.serialization.json.JSONParseError;
   import control.*;
   import control.prompt.*;
   import control.prompt.message.*;
   import data.*;
   import data.mail.*;
   import data.propData.PropBaseData;
   import flash.utils.*;
   import net.*;
   import ui.log.*;
   import utils.*;
   
   public class CallbackReceiver
   {
      
      private static var m_testMailId:int = 0;
      
      private static const PACKAGE_STR:String = getQualifiedClassName(CallbackReceiver);
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(2824,setMailList);
         Gateway.register(2823,sendMailResult);
         Gateway.register(2830,hasNewMail);
         Gateway.register(2826,hadDeleteMail);
         Gateway.register(2825,setMailDetail);
         Gateway.register(2829,onGetMailItem);
      }
      
      public static function hasNewMail(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readByte();
         if(_loc2_ != 1)
         {
            LogManager.logTrace(PACKAGE_STR,"获得装备失败。");
            return;
         }
         GameData.g_mailData.hasNewMail = true;
         MailControl.getInstance().hasUnReadMail();
         Send.getMailList();
      }
      
      public static function onGetMailItem(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         if(_loc2_ != 1)
         {
            LogManager.logTrace(PACKAGE_STR,"获得装备失败。");
            if(_loc2_ == -2)
            {
               HintTextControl.getInstance().showMsgById(111);
            }
            else if(_loc2_ == -3)
            {
               HintTextControl.getInstance().showMsgById(110);
            }
            return;
         }
         var _loc4_:int = param1.readInt();
         GameData.g_mailData.updateMailAttachmentsEx(_loc4_);
         var _loc3_:MailMessage = GameData.g_mailData.getMailByid(_loc4_);
         Send.deleteMail(_loc3_);
      }
      
      public static function hadDeleteMail(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = int(param1.readUnsignedByte());
         if(_loc2_ != 1)
         {
            LogManager.logTrace(PACKAGE_STR,"删除邮件失败.");
            return;
         }
         var _loc3_:int = param1.readInt();
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = param1.readInt();
            GameData.g_mailData.removeMail(_loc5_);
            _loc4_++;
         }
         MailControl.getInstance().hasUnReadMail();
         MailControl.getInstance().setMailList();
      }
      
      public static function setMailList(param1:ByteArray) : void
      {
         var _loc7_:MailMessage = null;
         var _loc6_:int = 0;
         var _loc2_:int = int(param1.readUnsignedByte());
         if(_loc2_ != 1)
         {
            return;
         }
         var _loc8_:int = param1.readByte();
         var _loc3_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc4_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = readLoopMail(param1);
            _loc4_.push(_loc7_);
            _loc6_++;
         }
         trace("收到",_loc5_,"条邮件");
         _loc4_.sort(sortOnIsRead);
         GameData.g_mailData.merge(_loc4_);
         MailControl.getInstance().hasUnReadMail();
         MailControl.getInstance().setMailList();
      }
      
      public static function hasPerson(param1:ByteArray) : void
      {
      }
      
      public static function sendMailResult(param1:ByteArray) : void
      {
         var _loc2_:int = int(param1.readUnsignedByte());
         var _loc3_:PromptMessage = null;
         switch(_loc2_ - 1)
         {
            case 0:
               LogManager.logTrace(PACKAGE_STR,"发送邮件成功");
               MailControl.getInstance().onSendComplete();
               break;
            case 1:
               _loc3_ = new PromptMessage();
               _loc3_.content = "对方邮箱已满";
               _loc3_.type = 3;
               PromptWindowControl.getInstance().prompt(_loc3_);
               break;
            case 2:
               _loc3_ = new PromptMessage();
               _loc3_.content = "没有这个玩家";
               _loc3_.type = 3;
               PromptWindowControl.getInstance().prompt(_loc3_);
               break;
            case 3:
               _loc3_ = new PromptMessage();
               _loc3_.content = "已经发送太多的邮件";
               _loc3_.type = 3;
               PromptWindowControl.getInstance().prompt(_loc3_);
         }
      }
      
      public static function sendSuccessful(param1:ByteArray) : void
      {
      }
      
      public static function getAttachementSuccessful(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readByte();
         GameData.g_mailData.updateMailAttachments(_loc2_,_loc3_);
      }
      
      public static function getRemitterSuccessful(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         GameData.g_mailData.updateMailRemitter(_loc2_);
      }
      
      public static function setMailDetail(param1:ByteArray) : void
      {
         var _loc2_:MailMessage = readMailDetail(param1);
         if(_loc2_ == null)
         {
            return;
         }
         GameData.g_mailData.updateMailDetail(_loc2_);
         MailControl.getInstance().hasUnReadMail();
         MailControl.getInstance().setMailList();
      }
      
      public static function setMailOnLie(param1:ByteArray) : void
      {
         var _loc2_:MailMessage = new MailMessage();
         _loc2_.id = param1.readInt();
         _loc2_.type = MailType.getTypeByValue(param1.readByte());
         _loc2_.isRead = Boolean(param1.readByte());
         _loc2_.from = ByteArrayUtils.readString(param1);
         _loc2_.subject = ByteArrayUtils.readString(param1);
         _loc2_.body = ByteArrayUtils.readString(param1);
         _loc2_.remitter = param1.readInt();
         _loc2_.remainderDaytime = param1.readInt();
         _loc2_.hasRemitter = _loc2_.remitter > 0 ? true : false;
         if(param1.readByte() == 1)
         {
            _loc2_.attachments[0] = ByteArrayUtils.readGoodsInfo(param1);
            _loc2_.hasAttachments = true;
         }
         if(param1.readByte() == 1)
         {
            _loc2_.attachments[1] = ByteArrayUtils.readGoodsInfo(param1);
            _loc2_.hasAttachments = true;
         }
         if(param1.readByte() == 1)
         {
            _loc2_.attachments[2] = ByteArrayUtils.readGoodsInfo(param1);
            _loc2_.hasAttachments = true;
         }
         _loc2_.unabridged = true;
         GameData.g_mailData.merge([_loc2_]);
      }
      
      private static function readLoopMail(param1:ByteArray) : MailMessage
      {
         var _loc10_:MailMessage = new MailMessage();
         _loc10_.id = param1.readInt();
         _loc10_.type = MailType.getTypeByValue(param1.readByte());
         var _loc9_:int = int(param1.readUnsignedByte());
         _loc10_.isRead = (_loc9_ & 1) == 1;
         var _loc8_:int = param1.readByte();
         var _loc2_:int = param1.readInt();
         var _loc5_:Date = new Date(_loc2_ * 1000);
         _loc10_.from = param1.readUTF();
         var _loc7_:Date = new Date();
         var _loc11_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         if(_loc10_.from == "系统邮件" || _loc10_.from == "后台邮件")
         {
            _loc10_.subject = param1.readUTF();
         }
         else
         {
            _loc10_.subject = MailControl.getInstance().filteMsg(param1.readUTF());
         }
         var _loc3_:int = param1.readByte();
         _loc10_.hasRemitter = (_loc3_ & 2) == 2;
         _loc10_.hasAttachments = (_loc3_ & 2) == 2;
         _loc10_.remainderDaytime = param1.readInt();
         var _loc4_:Date = new Date(_loc2_ * 1000);
         _loc10_.sendTime = _loc4_.fullYear + "-" + (_loc4_.month + 1) + "-" + _loc4_.date;
         _loc4_ = new Date(_loc10_.remainderDaytime * 1000);
         _loc10_.validateTime = _loc4_.fullYear + "-" + (_loc4_.month + 1) + "-" + _loc4_.date;
         return _loc10_;
      }
      
      private static function readMailDetail(param1:ByteArray) : MailMessage
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc8_:PropBaseData = null;
         var _loc6_:MailMessage = new MailMessage();
         var _loc2_:int = int(param1.readUnsignedByte());
         if(_loc2_ != 1)
         {
            return null;
         }
         _loc6_.id = param1.readInt();
         var _loc5_:String = param1.readUTF();
         if(_loc5_ != "")
         {
            _loc3_ = "{\"desc\":" + _loc5_ + "}";
            try
            {
               _loc6_.body = com.adobe.serialization.json.JSON.decode(_loc3_)["desc"];
            }
            catch(err:JSONParseError)
            {
               _loc6_.body = _loc5_;
            }
         }
         _loc6_.unabridged = true;
         _loc6_.isRead = true;
         var _loc7_:int = int(param1.readUnsignedByte());
         if(_loc7_ == 0)
         {
            _loc6_.hasAttachments = false;
            return _loc6_;
         }
         _loc6_.hasAttachments = true;
         _loc4_ = 0;
         while(_loc4_ < _loc7_)
         {
            _loc8_ = ByteArrayUtils.readGoodsInfoMail(param1);
            _loc6_.attachments[_loc4_] = _loc8_;
            _loc4_++;
         }
         return _loc6_;
      }
      
      private static function sortOnIsRead(param1:MailMessage, param2:MailMessage) : Number
      {
         var _loc4_:int = int(param1.isRead);
         var _loc3_:int = int(param2.isRead);
         if(_loc4_ > _loc3_)
         {
            return 1;
         }
         if(_loc4_ < _loc3_)
         {
            return -1;
         }
         return 0;
      }
   }
}

