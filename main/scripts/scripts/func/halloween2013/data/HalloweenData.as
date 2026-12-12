package func.halloween2013.data
{
   public class HalloweenData
   {
      
      public static const DEGREE_20:int = 20;
      
      public static const DEGREE_50:int = 50;
      
      public static const DEGREE_100:int = 100;
      
      public static const REWARDSTATUS_UNREWARDED:int = 0;
      
      public static const REWARDSTATUS_REWARDED:int = 1;
      
      private var m_degree:int;
      
      private var m_scarePidArr:Vector.<int> = new Vector.<int>();
      
      private var m_scareValue:int;
      
      private var m_intimacyValue:int;
      
      private var m_totalHeartNum:int;
      
      private var m_heartNum:int;
      
      private var m_candyNum:int;
      
      private var m_consumeResNum:int;
      
      private var m_rewardItemStatus:Vector.<int> = new Vector.<int>();
      
      private var m_troubleDataVec:Vector.<OneTroubleData> = new Vector.<OneTroubleData>();
      
      private var m_adviseId:int;
      
      private var m_nextExploreIndex:int;
      
      private var m_gotBgCard:Boolean = false;
      
      public var curIsCrit:Boolean;
      
      private var m_donateList:Array;
      
      public function HalloweenData()
      {
         var _loc2_:int = 0;
         super();
         var _loc1_:int = HeartRewardConfigData.getInstance().getDicLength();
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            m_rewardItemStatus.push(0);
            _loc2_++;
         }
      }
      
      public function get donateList() : Array
      {
         return m_donateList;
      }
      
      public function set donateList(param1:Array) : void
      {
         m_donateList = param1;
      }
      
      public function get gotBgCard() : Boolean
      {
         return m_gotBgCard;
      }
      
      public function set gotBgCard(param1:Boolean) : void
      {
         m_gotBgCard = param1;
      }
      
      public function set nextExploreIndex(param1:int) : void
      {
         m_nextExploreIndex = param1;
      }
      
      public function get adviseId() : int
      {
         return m_adviseId;
      }
      
      public function set adviseId(param1:int) : void
      {
         m_adviseId = param1;
      }
      
      public function get troubleDataVec() : Vector.<OneTroubleData>
      {
         return m_troubleDataVec;
      }
      
      public function set troubleDataVec(param1:Vector.<OneTroubleData>) : void
      {
         m_troubleDataVec = param1;
      }
      
      public function setRewarded(param1:int) : void
      {
         m_rewardItemStatus[param1 - 1] = 1;
      }
      
      public function checkIfRewarded(param1:int) : Boolean
      {
         if(m_rewardItemStatus[param1 - 1] == 1)
         {
            return true;
         }
         return false;
      }
      
      public function get rewardItemStatus() : Vector.<int>
      {
         return m_rewardItemStatus;
      }
      
      public function get totalHeartNum() : int
      {
         return m_totalHeartNum;
      }
      
      public function set totalHeartNum(param1:int) : void
      {
         m_totalHeartNum = param1;
      }
      
      public function get consumeResNum() : int
      {
         m_consumeResNum = Math.pow(2,this.m_nextExploreIndex);
         return m_consumeResNum;
      }
      
      public function get candyNum() : int
      {
         return m_candyNum;
      }
      
      public function set candyNum(param1:int) : void
      {
         m_candyNum = param1;
      }
      
      public function get heartNum() : int
      {
         return m_heartNum;
      }
      
      public function set heartNum(param1:int) : void
      {
         m_heartNum = param1;
      }
      
      public function get intimacyValue() : int
      {
         return m_intimacyValue;
      }
      
      public function set intimacyValue(param1:int) : void
      {
         m_intimacyValue = param1;
      }
      
      public function get scareValue() : int
      {
         return m_scareValue;
      }
      
      public function set scareValue(param1:int) : void
      {
         m_scareValue = param1;
      }
      
      public function get scarePidArr() : Vector.<int>
      {
         return m_scarePidArr;
      }
      
      public function set scarePidArr(param1:Vector.<int>) : void
      {
         m_scarePidArr = param1;
      }
      
      public function get curDegree() : int
      {
         return m_degree;
      }
      
      public function set curDegree(param1:int) : void
      {
         m_degree = param1;
      }
   }
}

