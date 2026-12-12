package ui.room.Speed
{
   public class SpeedRankData
   {
      
      private var m_rank:int;
      
      private var m_time:int;
      
      private var m_refreshTime:int;
      
      public var secondTime:int;
      
      public var timeStr:String = "";
      
      private var m_playerInfo:Vector.<SpeedRankItemData>;
      
      public function SpeedRankData(param1:int, param2:int, param3:Vector.<SpeedRankItemData>, param4:int = 0)
      {
         super();
         m_rank = param1;
         m_time = param2;
         m_playerInfo = param3;
         m_refreshTime = param4;
      }
      
      public function getPlayerInfoByIndex(param1:int) : SpeedRankItemData
      {
         if(m_playerInfo.length <= param1)
         {
            return null;
         }
         return m_playerInfo[param1];
      }
      
      public function get rank() : int
      {
         return m_rank;
      }
      
      public function get time() : int
      {
         return m_time;
      }
      
      public function get refreshTime() : int
      {
         return this.m_refreshTime;
      }
      
      public function set refreshTime(param1:int) : void
      {
         this.m_refreshTime = param1;
      }
   }
}

