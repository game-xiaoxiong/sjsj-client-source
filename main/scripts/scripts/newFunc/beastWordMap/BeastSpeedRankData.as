package newFunc.beastWordMap
{
   public class BeastSpeedRankData
   {
      
      private var m_rank:int;
      
      private var m_time:int;
      
      private var m_refreshTime:int;
      
      public var secondTime:int;
      
      public var timeStr:String = "";
      
      public var playerList:Array = [];
      
      public function BeastSpeedRankData(param1:int, param2:int)
      {
         super();
         m_rank = param1;
         m_time = param2;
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

