package func.hell.hellMap.data
{
   import utils.StringUtil;
   
   public class HellMapTestConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_ques:String;
      
      private var m_optionArr:Array;
      
      private var m_optionJumpArr:Array;
      
      public function HellMapTestConfigDataItem(param1:*)
      {
         super();
         m_id = int(param1["Id"]);
         m_ques = param1["Ques"];
         m_optionArr = StringUtil.extractStringToArray(param1["Option"]);
         m_optionJumpArr = StringUtil.extractStringToIntArray(param1["OptionJump"]);
      }
      
      public function get optionJumpArr() : Array
      {
         return m_optionJumpArr;
      }
      
      public function get optionArr() : Array
      {
         return m_optionArr;
      }
      
      public function get ques() : String
      {
         return m_ques;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

