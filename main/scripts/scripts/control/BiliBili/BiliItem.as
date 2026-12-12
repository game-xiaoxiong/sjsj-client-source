package control.BiliBili
{
   import data.DataChatMsg;
   
   public class BiliItem
   {
      
      private var m_text:String;
      
      private var m_color:uint;
      
      private var m_size:uint;
      
      private var m_speed:int;
      
      private var m_chatMsg:DataChatMsg;
      
      public function BiliItem(param1:String = "噗噜噜：没有买卖就没有杀害，请停止食用章鱼小丸子", param2:uint = 16711680, param3:int = 30, param4:int = 30)
      {
         super();
         m_text = param1;
         m_color = param2;
         m_size = param3;
         m_speed = param4;
      }
      
      public function get chatMsg() : DataChatMsg
      {
         return m_chatMsg;
      }
      
      public function set chatMsg(param1:DataChatMsg) : void
      {
         m_chatMsg = param1;
      }
      
      public function get size() : uint
      {
         return m_size;
      }
      
      public function set size(param1:uint) : void
      {
         m_size = param1;
      }
      
      public function get color() : uint
      {
         return m_color;
      }
      
      public function set color(param1:uint) : void
      {
         m_color = param1;
      }
      
      public function get text() : String
      {
         return m_text;
      }
      
      public function set text(param1:String) : void
      {
         m_text = param1;
      }
   }
}

