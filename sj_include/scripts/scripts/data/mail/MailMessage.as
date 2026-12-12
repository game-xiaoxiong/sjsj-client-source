package data.mail
{
   public class MailMessage
   {
      
      public var id:int;
      
      public var from:String;
      
      public var to:String;
      
      public var subject:String = "";
      
      public var sendTime:String;
      
      public var validateTime:String;
      
      public var body:String = "";
      
      public var attachments:Array = [];
      
      public var type:MailType;
      
      private var _remitter:int = 0;
      
      public var moneyType:int = 1;
      
      public var isRead:Boolean;
      
      public var isSelected:Boolean;
      
      public var remainderDaytime:int;
      
      public var hasRemitter:Boolean = false;
      
      public var hasAttachments:Boolean = false;
      
      public var unabridged:Boolean = false;
      
      public function MailMessage()
      {
         super();
      }
      
      public function get remitter() : int
      {
         return this._remitter;
      }
      
      public function set remitter(param1:int) : void
      {
         this._remitter = param1;
         if(this._remitter > 0)
         {
            this.hasRemitter = true;
         }
         else
         {
            this.hasRemitter = false;
         }
      }
      
      public function toString() : String
      {
         return "mail id: " + this.id + " subject: " + this.subject + " isRead: " + this.isRead + " hasRemitter: " + this.hasRemitter;
      }
      
      public function getAttachmentCount() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < this.attachments.length)
         {
            if(this.attachments[_loc2_] != -1)
            {
               _loc1_++;
            }
            _loc2_++;
         }
         return _loc1_;
      }
   }
}

