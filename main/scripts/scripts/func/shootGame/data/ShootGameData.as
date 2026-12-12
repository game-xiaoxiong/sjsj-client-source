package func.shootGame.data
{
   public class ShootGameData
   {
      
      public static const HEAD_SOUL_ID:Array = [{
         "id":59,
         "talk":"文字"
      },{
         "id":60,
         "talk":"文字"
      },{
         "id":61,
         "talk":"文字"
      },{
         "id":62,
         "talk":"文字"
      },{
         "id":63,
         "talk":"文字"
      },{
         "id":64,
         "talk":"文字"
      },{
         "id":65,
         "talk":"文字"
      },{
         "id":66,
         "talk":"文字"
      },{
         "id":67,
         "talk":"文字"
      },{
         "id":68,
         "talk":"文字"
      },{
         "id":69,
         "talk":"文字"
      },{
         "id":70,
         "talk":"文字"
      }];
      
      public static const MALL_ID_ARR:Array = [20044,20045,20046,20047];
      
      private var m_bigReward:RewardRecord;
      
      private var m_rewardRecordVec:Vector.<RewardRecord>;
      
      private var m_bigRewardVec:Vector.<RewardRecord>;
      
      private var m_score:int;
      
      private var m_freeTimeLeave:int;
      
      private var m_scoreGot:int;
      
      private var m_scoreCost:int;
      
      private var m_goldPool:int;
      
      private var m_myTicket:int;
      
      private var m_trophyNum:int;
      
      private var m_spendMoney:int;
      
      private var m_totalTrophy:int;
      
      private var m_firstBigRewardArr:Array;
      
      public function ShootGameData()
      {
         super();
      }
      
      public function get totalTrophy() : int
      {
         return m_totalTrophy;
      }
      
      public function set totalTrophy(param1:int) : void
      {
         m_totalTrophy = param1;
      }
      
      public function get spendMoney() : int
      {
         return m_spendMoney;
      }
      
      public function set spendMoney(param1:int) : void
      {
         m_spendMoney = param1;
      }
      
      public function get trophyNum() : int
      {
         return m_trophyNum;
      }
      
      public function set trophyNum(param1:int) : void
      {
         m_trophyNum = param1;
      }
      
      public function get myTicket() : int
      {
         return m_myTicket;
      }
      
      public function set myTicket(param1:int) : void
      {
         m_myTicket = param1;
      }
      
      public function get scoreHave() : int
      {
         return m_scoreGot - m_scoreCost;
      }
      
      public function get goldPool() : int
      {
         return m_goldPool;
      }
      
      public function set goldPool(param1:int) : void
      {
         m_goldPool = param1;
      }
      
      public function get scoreCost() : int
      {
         return m_scoreCost;
      }
      
      public function set scoreCost(param1:int) : void
      {
         m_scoreCost = param1;
      }
      
      public function get scoreGot() : int
      {
         return m_scoreGot;
      }
      
      public function set scoreGot(param1:int) : void
      {
         m_scoreGot = param1;
      }
      
      public function get freeTimeLeave() : int
      {
         return m_freeTimeLeave;
      }
      
      public function set freeTimeLeave(param1:int) : void
      {
         m_freeTimeLeave = param1;
      }
      
      public function get scoreLeaveTime() : int
      {
         return Math.floor((m_scoreGot - m_scoreCost) / 10);
      }
      
      public function get bigRewardVec() : Vector.<RewardRecord>
      {
         return m_bigRewardVec;
      }
      
      public function set bigRewardVec(param1:Vector.<RewardRecord>) : void
      {
         m_bigRewardVec = param1;
      }
      
      public function get rewardRecordVec() : Vector.<RewardRecord>
      {
         return m_rewardRecordVec;
      }
      
      public function set rewardRecordVec(param1:Vector.<RewardRecord>) : void
      {
         m_rewardRecordVec = param1;
      }
      
      public function get bigReward() : RewardRecord
      {
         return m_bigReward;
      }
      
      public function set bigReward(param1:RewardRecord) : void
      {
         m_bigReward = param1;
      }
      
      public function get firstBigReward() : RewardRecord
      {
         return m_bigReward;
      }
      
      public function set firstBigReward(param1:RewardRecord) : void
      {
         m_bigReward = param1;
      }
      
      public function get firstBigRewardArr() : Array
      {
         return m_firstBigRewardArr;
      }
      
      public function set firstBigRewardArr(param1:Array) : void
      {
         m_firstBigRewardArr = param1;
      }
   }
}

