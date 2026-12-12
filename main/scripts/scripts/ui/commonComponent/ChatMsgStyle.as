package ui.commonComponent
{
   public class ChatMsgStyle
   {
      
      private var m_textWidth:int = 170;
      
      private var m_contentColor:String = "000000";
      
      private var m_titleColor:String = "0033ff";
      
      private var m_filter:Array = [];
      
      private var m_haveTime:Boolean = true;
      
      public function ChatMsgStyle()
      {
         super();
      }
      
      public function get haveTime() : Boolean
      {
         return m_haveTime;
      }
      
      public function set haveTime(param1:Boolean) : void
      {
         m_haveTime = param1;
      }
      
      public function get filter() : Array
      {
         return m_filter;
      }
      
      public function set filter(param1:Array) : void
      {
         m_filter = param1;
      }
      
      public function get titleColor() : String
      {
         return m_titleColor;
      }
      
      public function set titleColor(param1:String) : void
      {
         m_titleColor = param1;
      }
      
      public function get contentColor() : String
      {
         return m_contentColor;
      }
      
      public function set contentColor(param1:String) : void
      {
         m_contentColor = param1;
      }
      
      public function get textWidth() : int
      {
         return m_textWidth;
      }
      
      public function set textWidth(param1:int) : void
      {
         m_textWidth = param1;
      }
   }
}

