package func.testQuestion
{
   import cfg.Global;
   import utils.HashMap;
   import utils.StringUtil;
   
   public class TestQuestionData
   {
      
      private static var instance:TestQuestionData;
      
      private const XMLName:String = "propZhangfeiTest";
      
      public var m_testDic:HashMap;
      
      public function TestQuestionData()
      {
         var _loc2_:Object = null;
         var _loc4_:SubTestQuestionData = null;
         var _loc3_:Array = null;
         super();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propZhangfeiTest");
         if(!_loc1_)
         {
            throw Error("张飞考验配置不存在");
         }
         m_testDic = new HashMap();
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc4_ = new SubTestQuestionData();
               _loc3_ = StringUtil.extractStringToArray(_loc2_["AnswerDescription"],",");
               for each(var _loc5_:String in _loc3_)
               {
                  _loc4_.m_answerVec.push(_loc5_);
               }
               _loc4_.m_questionDescStr = _loc2_["QuestionDescription"];
               _loc4_.m_questionId = _loc2_["TestId"];
               m_testDic.put(_loc4_.m_questionId,_loc4_);
            }
         }
      }
      
      public static function getInstance() : TestQuestionData
      {
         if(!instance)
         {
            instance = new TestQuestionData();
         }
         return instance;
      }
   }
}

