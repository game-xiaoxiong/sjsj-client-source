package data.mail
{
   import common.common_define;
   
   public final class MailType
   {
      
      public static const SYSTEM:MailType = new MailType();
      
      public static const NORMAL:MailType = new MailType();
      
      public function MailType()
      {
         super();
      }
      
      public static function getTypeByValue(param1:int) : MailType
      {
         if(param1 == common_define.MAIL_TYPE_SYS)
         {
            return SYSTEM;
         }
         return NORMAL;
      }
   }
}

