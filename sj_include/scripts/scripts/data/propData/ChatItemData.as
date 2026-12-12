package data.propData
{
   public class ChatItemData
   {
      
      public var m_type:int;
      
      public var m_num:int = 0;
      
      public var m_contains:Array;
      
      public function ChatItemData()
      {
         super();
      }
      
      public function puts(param1:ParameterData) : void
      {
         if(!this.m_contains)
         {
            this.m_contains = new Array();
         }
         this.m_contains.push(param1);
         ++this.m_num;
      }
   }
}

