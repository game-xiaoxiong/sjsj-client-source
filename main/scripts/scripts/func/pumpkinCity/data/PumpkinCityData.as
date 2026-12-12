package func.pumpkinCity.data
{
   import control.broadcastControl.BroadcastControl;
   import data.GameData;
   import data.propData.ChatGoods;
   import net.protocol.chat.Send;
   
   public class PumpkinCityData
   {
      
      private var m_ghostCoinNum:int;
      
      private var m_todayVoteTimes:int;
      
      private var m_exploitNum:int;
      
      private var m_passTimes:int;
      
      private var m_exchangeInfo:Array;
      
      private var m_curLevelDataItem:GhostLevelConfigDataItem;
      
      private var m_nextLevelDataItem:GhostLevelConfigDataItem;
      
      private var m_leaveVoteTime:int;
      
      private var m_flowerInfo:Array = [];
      
      private var m_flowerRewardInfo:Array = [];
      
      private var m_rewarded:int = 0;
      
      public function PumpkinCityData()
      {
         super();
      }
      
      public function get flowerRewardInfo() : Array
      {
         return m_flowerRewardInfo;
      }
      
      public function set flowerRewardInfo(param1:Array) : void
      {
         m_flowerRewardInfo = param1;
      }
      
      public function get flowerInfo() : Array
      {
         return m_flowerInfo;
      }
      
      public function set flowerInfo(param1:Array) : void
      {
         m_flowerInfo = param1;
      }
      
      public function get rewarded() : int
      {
         return m_rewarded;
      }
      
      public function set rewarded(param1:int) : void
      {
         m_rewarded = param1;
      }
      
      public function get leaveVoteTime() : int
      {
         m_leaveVoteTime = m_curLevelDataItem.voteNum - m_todayVoteTimes;
         return m_leaveVoteTime;
      }
      
      public function get nextLevelDataItem() : GhostLevelConfigDataItem
      {
         return m_nextLevelDataItem;
      }
      
      public function get curLevelDataItem() : GhostLevelConfigDataItem
      {
         return m_curLevelDataItem;
      }
      
      public function get exchangeInfo() : Array
      {
         return m_exchangeInfo;
      }
      
      public function set exchangeInfo(param1:Array) : void
      {
         m_exchangeInfo = param1;
      }
      
      public function get passTimes() : int
      {
         return m_passTimes;
      }
      
      public function set passTimes(param1:int) : void
      {
         m_passTimes = param1;
      }
      
      public function get exploitNum() : int
      {
         return m_exploitNum;
      }
      
      public function set exploitNum(param1:int) : void
      {
         m_exploitNum = param1;
         var _loc2_:int = getTitleId_exploit(m_exploitNum);
         if(m_curLevelDataItem && _loc2_ > m_curLevelDataItem.id && _loc2_ >= 6)
         {
            this.sendLevelUpMsg(_loc2_);
         }
         m_curLevelDataItem = GhostLevelConfigData.getInstance().getGhostLevelInfo(_loc2_);
         if(_loc2_ + 1 > GhostLevelConfigData.getInstance().dicCount)
         {
            m_nextLevelDataItem = new GhostLevelConfigDataItem();
         }
         else
         {
            m_nextLevelDataItem = GhostLevelConfigData.getInstance().getGhostLevelInfo(_loc2_ + 1);
         }
      }
      
      private function sendLevelUpMsg(param1:int) : void
      {
         if(param1 < 6 || param1 > 12)
         {
            return;
         }
         var _loc2_:ChatGoods = new ChatGoods();
         _loc2_.putPlayer(1,GameData.me);
         Send.sendTextMsgItems(9,4010 - 6 + param1,_loc2_);
         BroadcastControl.getInstance().sendOneAnnounce(1,GameData.me.name + " " + param1);
      }
      
      public function get todayVoteTimes() : int
      {
         return m_todayVoteTimes;
      }
      
      public function set todayVoteTimes(param1:int) : void
      {
         m_todayVoteTimes = param1;
      }
      
      public function get ghostCoinNum() : int
      {
         return m_ghostCoinNum;
      }
      
      public function set ghostCoinNum(param1:int) : void
      {
         m_ghostCoinNum = param1;
      }
      
      private function getTitleId_exploit(param1:int) : int
      {
         var _loc2_:int = 0;
         var _loc3_:GhostLevelConfigDataItem = null;
         _loc2_ = 1;
         while(_loc2_ <= GhostLevelConfigData.getInstance().dicCount)
         {
            _loc3_ = GhostLevelConfigData.getInstance().getGhostLevelInfo(_loc2_);
            if(param1 >= _loc3_.exploitStart && param1 < _loc3_.exploitEnd)
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return GhostLevelConfigData.getInstance().dicCount;
      }
   }
}

