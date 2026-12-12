package data.customerService
{
   public class ReplyContent
   {
      
      public static var m_instance:ReplyContent;
      
      public static var m_replyContentArr:Array;
      
      public function ReplyContent()
      {
         super();
         if(Boolean(m_instance))
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : ReplyContent
      {
         if(!m_instance)
         {
            m_instance = new ReplyContent();
            m_replyContentArr = new Array();
         }
         return m_instance;
      }
      
      public function get replyContentArr() : Array
      {
         return m_replyContentArr;
      }
   }
}

