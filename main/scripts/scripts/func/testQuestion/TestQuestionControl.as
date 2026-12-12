package func.testQuestion
{
   import control.HintTextControl;
   import control.MoneyControl;
   import control.gp.GPControl;
   import data.GameData;
   import data.propData.ChatGoods;
   import flash.display.MovieClip;
   import func.rewardBubble.RewardBubbleControl;
   import net.protocol.chat.Send;
   import net.protocol.testQuestion.CallbackReceiver;
   import net.protocol.testQuestion.Send;
   
   public class TestQuestionControl
   {
      
      private static var g_instance:TestQuestionControl;
      
      private const IS_ACTIVITY_OPEN:Boolean = true;
      
      private var m_depositStatus:int;
      
      private var m_questionId:int;
      
      private var m_lastDeposit:int;
      
      private var m_dailyTimes:int;
      
      private var m_showAnswer:int = -1;
      
      private var m_goldReturn:int;
      
      private var m_maxTimes:int;
      
      public var m_curDeposit:Vector.<int>;
      
      private var m_panelList:Array;
      
      public function TestQuestionControl()
      {
         super();
         initData();
      }
      
      public static function getInstance() : TestQuestionControl
      {
         if(!g_instance)
         {
            g_instance = new TestQuestionControl();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         var _loc1_:int = 0;
         CallbackReceiver.initRegester();
         net.protocol.testQuestion.Send.requestZhangFeiTestData();
         m_panelList = [];
         m_curDeposit = new Vector.<int>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_curDeposit.push(0);
            _loc1_++;
         }
         initMaxTimes();
      }
      
      public function initMaxTimes() : void
      {
         if(GPControl.getInstance().myGPData.vipStatus == 1)
         {
            m_maxTimes = 10;
         }
         else
         {
            m_maxTimes = 5;
         }
         if(m_depositStatus != 1)
         {
            if(m_dailyTimes >= m_maxTimes)
            {
               m_depositStatus = 2;
            }
            else
            {
               m_depositStatus = 0;
            }
         }
      }
      
      public function get depositStatus() : int
      {
         return m_depositStatus;
      }
      
      public function get questionId() : int
      {
         return m_questionId;
      }
      
      public function get lastDeposit() : int
      {
         return m_lastDeposit;
      }
      
      public function get dailyTimes() : int
      {
         return m_dailyTimes;
      }
      
      public function get showAnswer() : int
      {
         return m_showAnswer;
      }
      
      public function set showAnswer(param1:int) : void
      {
         m_showAnswer = param1;
      }
      
      public function get goldReturn() : int
      {
         return m_goldReturn;
      }
      
      public function get maxTimes() : int
      {
         return m_maxTimes;
      }
      
      public function receiveTestData(param1:int, param2:int, param3:Vector.<int>, param4:int, param5:int) : void
      {
         m_depositStatus = param1;
         m_questionId = param2;
         m_curDeposit = param3;
         m_dailyTimes = param4;
         m_lastDeposit = param5;
         this.updatePanel();
      }
      
      public function receiveGoldReturn(param1:int, param2:int) : void
      {
         var _loc3_:int = TestQuestionControl.getInstance().dailyTimes;
         var _loc4_:Array = [10,10,11,12,13,14,15,16,17,18,19,20];
         m_showAnswer = param1;
         m_goldReturn = param2;
         this.updatePanel();
         if(param1 == 1)
         {
            sendTestInfo();
            RewardBubbleControl.getInstance().addBubbleOneByOne(3,_loc4_[_loc3_]);
         }
      }
      
      private function sendTestInfo() : void
      {
         var _loc1_:ChatGoods = new ChatGoods();
         _loc1_.putPlayer(1,GameData.me);
         _loc1_.putStr(2,m_goldReturn.toString());
         net.protocol.chat.Send.sendTextMsgItems(9,3801,_loc1_);
      }
      
      public function requestQuestionData(param1:int, param2:int) : void
      {
         m_lastDeposit = param2;
         net.protocol.testQuestion.Send.requestOneQuestion(param1);
      }
      
      public function requestAnswer(param1:int) : void
      {
         net.protocol.testQuestion.Send.answerOneQuestion(param1);
      }
      
      public function startToTest(param1:int, param2:int, param3:Function = null) : void
      {
         var _loc4_:Boolean = isGoldEnougn(param2);
         if(_loc4_)
         {
            this.requestQuestionData(param1,param2);
            if(param3 != null)
            {
               param3();
            }
         }
         else
         {
            HintTextControl.getInstance().showMsgById(903);
         }
      }
      
      private function isGoldEnougn(param1:int) : Boolean
      {
         if(param1 > MoneyControl.getInstance().gold)
         {
            return false;
         }
         return true;
      }
      
      public function initPanel(param1:MovieClip) : int
      {
         if(param1)
         {
            m_panelList.push(new TestQuestionPanel(param1));
            return m_panelList.length - 1;
         }
         return -1;
      }
      
      public function updatePanel() : void
      {
         for each(var _loc1_:TestQuestionPanel in m_panelList)
         {
            if(_loc1_.isPopUp)
            {
               _loc1_.updatePanel();
            }
         }
      }
      
      public function setPanelVisible(param1:int, param2:Boolean) : void
      {
         var _loc3_:TestQuestionPanel = m_panelList[param1];
         if(_loc3_)
         {
            _loc3_.isPopUp = param2;
            if(param2)
            {
               _loc3_.updatePanel();
            }
         }
      }
      
      public function setChooseDepositVisible(param1:Boolean) : void
      {
         for each(var _loc2_:TestQuestionPanel in m_panelList)
         {
            if(_loc2_.isPopUp)
            {
               _loc2_.setChooseDepositVisible(param1);
            }
         }
      }
   }
}

