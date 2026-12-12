package control
{
   import cfg.Global;
   import common.MaskWord;
   import control.load.IProxyMsg;
   import control.prompt.PromptWindowControl;
   import control.prompt.message.PromptMessage;
   import data.GameData;
   import data.mail.MailData;
   import data.mail.MailMessage;
   import event.LocalEvent;
   import flash.utils.getTimer;
   import module.ModuleWithProgressBar;
   import net.protocol.mail.Send;
   import ui.mail.MailPanel;
   import ui.prompt.PromptControl;
   import wx.collections.ArrayCollection;
   
   public class MailControl extends ModuleWithProgressBar
   {
      
      private static var g_instance:MailControl;
      
      private static var m_mask_word:MaskWord = null;
      
      public var cdStates:Boolean = true;
      
      private var m_mailPanel:MailPanel;
      
      private var m_mailMsg:MailMessage;
      
      private var m_mailsArr:Array;
      
      private var m_cdTimer:int = 0;
      
      private var m_isOpened:Boolean;
      
      public function MailControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
      }
      
      public static function getInstance() : MailControl
      {
         if(g_instance == null)
         {
            g_instance = new MailControl();
         }
         return g_instance;
      }
      
      override public function init() : void
      {
         m_barType = 2;
         loadSwf("GMMail");
         m_mask_word = MailData.m_mask_word;
      }
      
      override public function resetResource(param1:IProxyMsg) : void
      {
         super.resetResource(param1);
         m_mailPanel = new MailPanel();
         m_mailPanel.move(100,30);
         if(m_isOpened)
         {
            openMailBox();
         }
      }
      
      public function filteMsg(param1:String) : String
      {
         return MailData.filteMsg(param1);
      }
      
      public function setMailList() : void
      {
         if(m_mailPanel == null)
         {
            return;
         }
         m_mailPanel.mailList = GameData.g_mailData.mailListCache;
      }
      
      public function openMailBox_request() : void
      {
         openMailBox();
      }
      
      public function onSendComplete() : void
      {
      }
      
      private function openMailBox() : void
      {
         var _loc1_:PromptMessage = null;
         if(m_isLoading == false)
         {
            init();
         }
         if(!m_mailPanel)
         {
            m_isOpened = true;
            return;
         }
         m_mailPanel.mailList = GameData.g_mailData.mailListCache;
         if(m_mailPanel.mailList.length == 0)
         {
            Send.getMailList();
         }
         if(!m_mailPanel.isPopUp)
         {
            m_mailPanel.show();
            if(GameData.g_mailData.mailListCache.length >= 50)
            {
               _loc1_ = new PromptMessage();
               _loc1_.type = 3;
               _loc1_.content = "您邮箱内空间不足，请清理邮箱。";
               PromptWindowControl.getInstance().prompt(_loc1_);
            }
         }
         else
         {
            closeMailPanel();
         }
      }
      
      public function closeMailPanel() : void
      {
         if(this.m_mailPanel && this.m_mailPanel.isPopUp)
         {
            m_mailPanel.hide();
         }
      }
      
      public function secondSendMail() : void
      {
      }
      
      public function sendMail(param1:MailMessage) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = getTimer();
         var _loc3_:int = (30000 - _loc2_ + this.m_cdTimer) / 1000;
         if(this.cdStates && this.m_cdTimer > 0 && _loc3_ > 0)
         {
            PromptControl.getInstance().autoDestroyText("上一封邮件仍在发送中，请等待" + _loc3_ + "秒。");
            return;
         }
         this.m_mailMsg = param1;
         if(this.m_mailMsg)
         {
            this.m_cdTimer = getTimer();
            Send.sendMail(this.m_mailMsg);
            _loc4_ = int(GameData.g_mailData.firendsList.getItemIndex(this.m_mailMsg.to));
            if(_loc4_ == -1)
            {
               GameData.g_mailData.firendsList.addItemAt(this.m_mailMsg.to,0);
            }
         }
      }
      
      public function deleteMail(param1:MailMessage) : void
      {
         Send.deleteMail(param1);
      }
      
      public function deleteMails(param1:Array) : void
      {
         var _loc3_:Boolean = param1.every(hasAttachmentsOrRemitter);
         var _loc2_:PromptMessage = new PromptMessage();
         _loc2_.type = 3;
         m_mailsArr = param1;
         if(_loc3_)
         {
            _loc2_.content = "您确定删除所选邮件么？";
            _loc2_.onOkHandler = onOk;
         }
         else
         {
            _loc2_.content = "邮件中有未领取的物品，确定要删除吗？";
            _loc2_.type = 4;
            _loc2_.onOkHandler = onOk;
         }
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      public function receiveMails(param1:Array) : void
      {
         m_mailsArr = param1;
         if(!m_mailsArr || m_mailsArr.length == 0)
         {
            return;
         }
         var _loc2_:Boolean = true;
         Send.receiveMails(m_mailsArr);
         if(m_mailPanel && _loc2_ == true)
         {
            m_mailPanel.clearSelectedAtInbox();
         }
      }
      
      private function hasAttachmentsOrRemitter(param1:Object, param2:int, param3:Array) : Boolean
      {
         if(MailMessage(param1).hasAttachments || Boolean(MailMessage(param1).hasRemitter))
         {
            return false;
         }
         return true;
      }
      
      private function hasAttachmentsOrRemitterUnread(param1:Object, param2:int, param3:Array) : Boolean
      {
         var _loc4_:MailMessage = MailMessage(param1);
         if(_loc4_.hasAttachments && Boolean(_loc4_.isRead) || _loc4_.hasRemitter && Boolean(_loc4_.isRead))
         {
            return false;
         }
         return true;
      }
      
      private function onOk(param1:Object = null) : void
      {
         var _loc6_:* = null;
         var _loc3_:* = null;
         if(!m_mailsArr || m_mailsArr.length == 0)
         {
            return;
         }
         var _loc2_:int = int(m_mailsArr.length);
         var _loc4_:Boolean = true;
         var _loc5_:int = _loc2_ - 1;
         Send.deleteMails(m_mailsArr);
         if(m_mailPanel && _loc4_ == true)
         {
            m_mailPanel.clearSelectedAtInbox();
         }
      }
      
      public function reply(param1:MailMessage) : void
      {
      }
      
      public function getMailDetail(param1:MailMessage) : void
      {
         Send.getMailDetail(param1);
      }
      
      public function getAttachment(param1:int, param2:int) : void
      {
         Send.getAttachement(param1,param2);
      }
      
      public function getRemitter(param1:MailMessage) : void
      {
         if(param1 == null)
         {
            trace("提取金钱失败因为没有选择邮件。");
            return;
         }
         Send.getRemitter(param1.id);
      }
      
      public function getNewMailStatus() : int
      {
         var _loc3_:MailMessage = null;
         var _loc2_:ArrayCollection = GameData.g_mailData.mailListCache;
         var _loc1_:Boolean = true;
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.isRead == false)
            {
               if(_loc3_.hasAttachments || Boolean(_loc3_.hasRemitter))
               {
                  return 2;
               }
               _loc1_ = false;
            }
         }
         return _loc1_ == true ? 1 : 2;
      }
      
      public function hasUnReadMail() : void
      {
         var _loc3_:MailMessage = null;
         var _loc1_:Boolean = false;
         var _loc2_:ArrayCollection = GameData.g_mailData.mailListCache;
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.isRead == false)
            {
               _loc1_ = true;
               break;
            }
         }
         if(m_mailPanel)
         {
            m_mailPanel.setHasNewMail(_loc1_);
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("HAS_NEW_MAIL",_loc1_));
      }
   }
}

