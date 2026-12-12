package func.tenguCity.data
{
   import func.sports.SportsScoreControl;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   
   public class TenguAchievementData
   {
      
      private var m_todayAchieve:int;
      
      private var m_yesterdayAchieve:int;
      
      private var m_allAchieve:int;
      
      private var m_rewardTimeStamp:Number;
      
      private var m_isTodayRewarded:Boolean;
      
      private var m_addAchieve:int;
      
      private var m_hasReceiveAchieve:Boolean;
      
      private var m_curAwardIndex:int;
      
      private var m_title:String;
      
      private var m_rewardDate:Date;
      
      private var m_isFinalRewarded:Boolean;
      
      private var m_endTime:int;
      
      private var m_tenguYesterdayAchieve:int;
      
      private var m_tenguCurAwardIndex:int;
      
      private var m_tenguTitle:String;
      
      public function TenguAchievementData()
      {
         super();
         var _loc1_:Date = DateManage.getInstance().getDateByStr("2013/10/11 23:59:59");
         m_endTime = _loc1_.time / 1000;
      }
      
      public function get isFinalRewarded() : Boolean
      {
         return m_isFinalRewarded;
      }
      
      public function set isFinalRewarded(param1:Boolean) : void
      {
         m_isFinalRewarded = param1;
      }
      
      public function get rewardDate() : Date
      {
         return m_rewardDate;
      }
      
      public function get addAchieve() : int
      {
         return m_addAchieve;
      }
      
      public function set addAchieve(param1:int) : void
      {
         m_addAchieve = param1;
         SportsScoreControl.getInstance().showScore(param1);
      }
      
      public function get rewardTimeStamp() : Number
      {
         return m_rewardTimeStamp;
      }
      
      public function set rewardTimeStamp(param1:Number) : void
      {
         m_rewardTimeStamp = param1;
         m_rewardDate = new Date(m_rewardTimeStamp * 1000);
      }
      
      public function get isTodayRewarded() : Boolean
      {
         return m_isTodayRewarded;
      }
      
      public function set isTodayRewarded(param1:Boolean) : void
      {
         m_isTodayRewarded = param1;
      }
      
      public function get allAchieve() : int
      {
         return m_allAchieve;
      }
      
      public function set allAchieve(param1:int) : void
      {
         m_allAchieve = param1;
      }
      
      public function receiveYesterdayAchieve(param1:int) : void
      {
         if(DateManage.getInstance().getTime().time / 1000 > m_endTime)
         {
            this.tenguYesterdayAchieve = 0;
            this.yesterdayAchieve = param1;
         }
         else
         {
            this.tenguYesterdayAchieve = param1;
            this.yesterdayAchieve = 0;
         }
      }
      
      public function get yesterdayAchieve() : int
      {
         return m_yesterdayAchieve;
      }
      
      public function set yesterdayAchieve(param1:int) : void
      {
         m_yesterdayAchieve = param1;
         for each(var _loc2_:AchievementConfigDataItem in AchievementConfigData.getInstance().m_ghostInvasionDic)
         {
            if(m_yesterdayAchieve < _loc2_.endAchieve && m_yesterdayAchieve >= _loc2_.startAchieve)
            {
               m_curAwardIndex = _loc2_.rewardId;
               m_title = _loc2_.title;
               return;
            }
         }
         m_curAwardIndex = 0;
         m_title = "无名小卒";
         PromptControl.getInstance().debugText("战鬼入侵昨日没有荣誉");
      }
      
      public function get title() : String
      {
         return m_title;
      }
      
      public function get curAwardIndex() : int
      {
         return m_curAwardIndex;
      }
      
      public function set tenguYesterdayAchieve(param1:int) : void
      {
         m_tenguYesterdayAchieve = param1;
         for each(var _loc2_:AchievementConfigDataItem in AchievementConfigData.getInstance().m_moonWarDic)
         {
            if(m_tenguYesterdayAchieve < _loc2_.endAchieve && m_tenguYesterdayAchieve >= _loc2_.startAchieve)
            {
               m_tenguCurAwardIndex = _loc2_.rewardId;
               m_tenguTitle = _loc2_.title;
               return;
            }
         }
         m_tenguCurAwardIndex = 0;
         m_tenguTitle = "无名小卒";
         PromptControl.getInstance().debugText("天狗城昨日没有战功");
      }
      
      public function get tenguYesterdayAchieve() : int
      {
         return m_tenguYesterdayAchieve;
      }
      
      public function get tenguTitle() : String
      {
         return m_tenguTitle;
      }
      
      public function get tenguCurAwardIndex() : int
      {
         return m_tenguCurAwardIndex;
      }
      
      public function get todayAchieve() : int
      {
         return m_todayAchieve;
      }
      
      public function set todayAchieve(param1:int) : void
      {
         m_todayAchieve = param1;
      }
   }
}

