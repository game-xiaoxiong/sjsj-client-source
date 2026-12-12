package data.compete
{
   public class CompeteData
   {
      
      public static const COMPETE_STATE_NA:int = 0;
      
      public static const COMPETE_STATE_LOADING:int = 1;
      
      public static const COMPETE_STATE_START:int = 2;
      
      public static const COMPETE_STATE_PREPARE:int = 3;
      
      public static const COMPETE_STATE_RESULT:int = 4;
      
      public static const COMPETE_STATE_LAST:int = 5;
      
      public static const COMPETE_STATE_REWARD:int = 6;
      
      public var friendlyArr:Array;
      
      public var enemyArr:Array;
      
      public var sceneId:int;
      
      public var state:int;
      
      public var myVictory:int;
      
      public var leftVictory:int;
      
      public var rightVictory:int;
      
      public var enemyVictory:int;
      
      private var m_rewardData:CompeteRewardData;
      
      private var m_round:int;
      
      private var m_position:int;
      
      private var m_isPKOpen:Boolean = true;
      
      public function CompeteData()
      {
         super();
      }
      
      public function set round(param1:int) : void
      {
         m_round = param1;
      }
      
      public function clear() : void
      {
         this.rewardData.clear();
         this.friendlyArr = [];
         this.enemyArr = [];
         this.leftVictory = 0;
         this.rightVictory = 0;
         this.m_round = 0;
      }
      
      public function addReward(param1:int, param2:int, param3:int, param4:int) : void
      {
         this.m_rewardData.addReward(param1,param2,param3,param4);
      }
      
      public function get rewardData() : CompeteRewardData
      {
         return this.m_rewardData;
      }
      
      public function roundUp() : void
      {
         this.m_round++;
      }
      
      public function clearRound() : void
      {
         this.m_round = 0;
      }
      
      public function get round() : int
      {
         return this.m_round;
      }
      
      public function get position() : int
      {
         return m_position;
      }
      
      public function set position(param1:int) : void
      {
         this.m_position = param1;
      }
      
      public function get isPKOpen() : Boolean
      {
         return m_isPKOpen;
      }
      
      public function set isPKOpen(param1:Boolean) : void
      {
         this.m_isPKOpen = param1;
      }
   }
}

