package data.mail
{
   import common.MaskWord;
   import data.GameData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import wx.collections.ArrayCollection;
   
   public class MailData extends EventDispatcher
   {
      
      public static const PAGE_CHANGE:String = "pageChange";
      
      public static const HAS_NEWMAIL:String = "hasNewMail";
      
      public static const CURRENT_MAIL_CHANGE:String = "currentMailChange";
      
      public static const CURRENT_PAGE_CHANGE:String = "currentPageChange";
      
      public static var m_mask_word:MaskWord = new MaskWord();
      
      public var mailListCache:ArrayCollection;
      
      private var mailIdsCache:Array;
      
      private var _currentPageIndex:uint = 1;
      
      public var countPerPage:uint = 6;
      
      private var _hasNewMail:Boolean = false;
      
      public var currentMail:MailMessage;
      
      public var firendsList:ArrayCollection;
      
      public function MailData()
      {
         super();
         this.mailListCache = new ArrayCollection();
      }
      
      public static function filteMsg(param1:String) : String
      {
         if(param1 == "系统邮件")
         {
            return param1;
         }
         if(null != m_mask_word)
         {
            return m_mask_word.KeyWord(param1);
         }
         return param1;
      }
      
      public function GetSystemMails() : ArrayCollection
      {
         var _loc1_:ArrayCollection = new ArrayCollection();
         var _loc2_:MailMessage = null;
         var _loc3_:int = 0;
         while(_loc3_ < this.mailListCache.length)
         {
            _loc2_ = this.mailListCache.getItemAt(_loc3_) as MailMessage;
            if(_loc2_ != null)
            {
               if(_loc2_.type == MailType.SYSTEM)
               {
                  _loc1_.addItem(_loc2_);
               }
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function GetPrivateMails() : ArrayCollection
      {
         var _loc1_:ArrayCollection = new ArrayCollection();
         var _loc2_:MailMessage = null;
         var _loc3_:int = 0;
         while(_loc3_ < this.mailListCache.length)
         {
            _loc2_ = this.mailListCache.getItemAt(_loc3_) as MailMessage;
            if(_loc2_ != null)
            {
               if(_loc2_.type == MailType.NORMAL)
               {
                  _loc1_.addItem(_loc2_);
               }
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function GetIsReadMails() : ArrayCollection
      {
         var _loc1_:ArrayCollection = new ArrayCollection();
         var _loc2_:MailMessage = null;
         var _loc3_:int = 0;
         while(_loc3_ < this.mailListCache.length)
         {
            _loc2_ = this.mailListCache.getItemAt(_loc3_) as MailMessage;
            if(_loc2_ != null)
            {
               if(_loc2_.isRead)
               {
                  _loc1_.addItem(_loc2_);
               }
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function GetNotReadMails() : ArrayCollection
      {
         var _loc1_:ArrayCollection = new ArrayCollection();
         var _loc2_:MailMessage = null;
         var _loc3_:int = 0;
         while(_loc3_ < this.mailListCache.length)
         {
            _loc2_ = this.mailListCache.getItemAt(_loc3_) as MailMessage;
            if(_loc2_ != null)
            {
               if(!_loc2_.isRead)
               {
                  _loc1_.addItem(_loc2_);
               }
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function checkExitMail(param1:int) : Boolean
      {
         if(Boolean(this.mailIdsCache) && this.mailIdsCache.length > 0)
         {
            return this.mailIdsCache.indexOf(param1) >= 0;
         }
         return false;
      }
      
      public function merge(param1:Array) : void
      {
         var _loc2_:MailMessage = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = int(param1.length);
         if(!this.mailIdsCache)
         {
            this.mailIdsCache = [];
         }
         if(this.mailListCache.length > 0)
         {
            _loc4_ = 0;
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc2_ = MailMessage(param1[_loc4_]);
               if(this.mailIdsCache.indexOf(_loc2_.id) == -1)
               {
                  this.mailListCache.addItemAt(_loc2_,0);
                  this.mailIdsCache.push(_loc2_.id);
               }
               if(GameData.g_mailData.firendsList == null)
               {
                  return;
               }
               _loc5_ = GameData.g_mailData.firendsList.getItemIndex(_loc2_.from);
               if(_loc5_ == -1)
               {
                  GameData.g_mailData.firendsList.addItemAt(_loc2_.from,0);
               }
               _loc4_++;
            }
            this.removeOutOfDataMail();
         }
         if(this.mailListCache.length == 0)
         {
            this.mailListCache.source = param1;
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc2_ = MailMessage(param1[_loc4_]);
               this.mailIdsCache.push(_loc2_.id);
               if(Boolean(GameData.g_mailData.firendsList))
               {
                  _loc5_ = GameData.g_mailData.firendsList.getItemIndex(_loc2_.from);
                  if(_loc5_ == -1)
                  {
                     if(_loc2_.from != "系统邮件" && _loc2_.from != "系统")
                     {
                        GameData.g_mailData.firendsList.addItemAt(_loc2_.from,0);
                     }
                  }
               }
               _loc4_++;
            }
         }
      }
      
      public function updateMailDetail(param1:MailMessage) : void
      {
         var _loc2_:MailMessage = this.getMailByid(param1.id);
         _loc2_.isRead = true;
         _loc2_.unabridged = true;
         if(_loc2_.from == "系统邮件" || _loc2_.from == "后台邮件")
         {
            _loc2_.body = param1.body;
         }
         else
         {
            _loc2_.body = filteMsg(param1.body);
         }
         _loc2_.remitter = param1.remitter;
         _loc2_.moneyType = param1.moneyType;
         _loc2_.attachments = param1.attachments;
         this.currentMail = _loc2_;
         dispatchEvent(new Event(CURRENT_MAIL_CHANGE));
      }
      
      public function updateMailRemitter(param1:int) : void
      {
         var _loc2_:MailMessage = this.getMailByid(param1);
         if(Boolean(_loc2_))
         {
            _loc2_.remitter = 0;
            _loc2_.hasRemitter = false;
            this.mailListCache.itemUpdated(_loc2_);
            this.currentMail = _loc2_;
            dispatchEvent(new Event(CURRENT_MAIL_CHANGE));
         }
      }
      
      public function updateMailAttachmentsEx(param1:int) : void
      {
         var _loc3_:Boolean = false;
         var _loc2_:MailMessage = this.getMailByid(param1);
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.attachments.length = 0;
         _loc2_.hasAttachments = false;
         _loc2_.remitter = 0;
         _loc2_.hasRemitter = false;
         this.mailListCache.itemUpdated(_loc2_);
         this.currentMail = _loc2_;
         dispatchEvent(new Event(CURRENT_MAIL_CHANGE));
      }
      
      public function updateMailAttachments(param1:int, param2:int) : void
      {
         var _loc4_:Boolean = false;
         var _loc3_:MailMessage = this.getMailByid(param1);
         if(Boolean(_loc3_))
         {
            delete _loc3_.attachments[param2 - 1];
            _loc4_ = _loc3_.attachments.every(this.attachmensIsEmpty);
            if(_loc4_)
            {
               _loc3_.hasAttachments = false;
               this.mailListCache.itemUpdated(_loc3_);
            }
            this.currentMail = _loc3_;
            dispatchEvent(new Event(CURRENT_MAIL_CHANGE));
         }
      }
      
      public function removeMail(param1:int) : void
      {
         var _loc2_:MailMessage = this.getMailByid(param1);
         var _loc3_:int = -1;
         if(Boolean(_loc2_))
         {
            this.mailListCache.removeItem(_loc2_);
            _loc3_ = this.mailIdsCache.indexOf(param1);
            this.mailIdsCache.splice(_loc3_,1);
         }
      }
      
      private function removeOutOfDataMail() : void
      {
         var _loc1_:MailMessage = null;
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         if(this.mailListCache.length > 60)
         {
            _loc2_ = false;
            _loc3_ = this.mailListCache.length - 1;
            while(_loc3_ >= 0)
            {
               _loc1_ = this.mailListCache.getItemAt(_loc3_) as MailMessage;
               if(_loc1_.type == MailType.NORMAL)
               {
                  this.mailListCache.removeItem(_loc1_);
                  _loc2_ = true;
                  break;
               }
               _loc3_--;
            }
            if(!_loc2_ && this.mailListCache.length > 60)
            {
               this.mailListCache.removeItemAt(this.mailListCache.length - 1);
            }
         }
      }
      
      public function getMailByid(param1:int) : MailMessage
      {
         var _loc2_:MailMessage = null;
         var _loc4_:int = 0;
         var _loc3_:int = int(this.mailListCache.length);
         while(_loc4_ < _loc3_)
         {
            _loc2_ = this.mailListCache.getItemAt(_loc4_) as MailMessage;
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc4_++;
         }
         return null;
      }
      
      private function getfirstReadedIndex() : int
      {
         var _loc1_:MailMessage = null;
         var _loc3_:int = 0;
         var _loc2_:int = int(this.mailListCache.length);
         while(_loc3_ < _loc2_)
         {
            _loc1_ = this.mailListCache.getItemAt(_loc3_) as MailMessage;
            if(_loc1_.isRead == true)
            {
               return _loc3_;
            }
            _loc3_++;
         }
         return 0;
      }
      
      private function attachmensIsEmpty(param1:Object, param2:int, param3:Array) : Boolean
      {
         return Boolean(param1 == null);
      }
      
      public function get hasNewMail() : Boolean
      {
         return this._hasNewMail;
      }
      
      public function set hasNewMail(param1:Boolean) : void
      {
         this._hasNewMail = param1;
         dispatchEvent(new Event(HAS_NEWMAIL));
      }
   }
}

