package func.testQuestion
{
   public class SubTestQuestionData
   {
      
      private var _m_questionId:int;
      
      private var _m_questionDescStr:String;
      
      private var _m_answerVec:Vector.<String>;
      
      private var _m_status:int = -1;
      
      public function SubTestQuestionData()
      {
         super();
         m_answerVec = new Vector.<String>();
      }
      
      public function get m_status() : int
      {
         return _m_status;
      }
      
      public function set m_status(param1:int) : void
      {
         _m_status = param1;
      }
      
      public function get m_questionId() : int
      {
         return _m_questionId;
      }
      
      public function set m_questionId(param1:int) : void
      {
         _m_questionId = param1;
      }
      
      public function get m_questionDescStr() : String
      {
         return _m_questionDescStr;
      }
      
      public function set m_questionDescStr(param1:String) : void
      {
         _m_questionDescStr = param1;
      }
      
      public function get m_answerVec() : Vector.<String>
      {
         return _m_answerVec;
      }
      
      public function set m_answerVec(param1:Vector.<String>) : void
      {
         _m_answerVec = param1;
      }
   }
}

