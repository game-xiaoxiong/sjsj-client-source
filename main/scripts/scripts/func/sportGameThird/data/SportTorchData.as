package func.sportGameThird.data
{
   public class SportTorchData
   {
      
      private var m_isFirst:Boolean;
      
      private var m_isHaveTorch:Boolean;
      
      private var m_translateCnt:int;
      
      private var m_isReward:Boolean;
      
      public function SportTorchData()
      {
         super();
      }
      
      public function get isReward() : Boolean
      {
         return m_isReward;
      }
      
      public function set isReward(param1:Boolean) : void
      {
         m_isReward = param1;
      }
      
      public function get translateCnt() : int
      {
         return m_translateCnt;
      }
      
      public function set translateCnt(param1:int) : void
      {
         m_translateCnt = param1;
      }
      
      public function get isHaveTorch() : Boolean
      {
         return m_isHaveTorch;
      }
      
      public function set isHaveTorch(param1:Boolean) : void
      {
         m_isHaveTorch = param1;
      }
      
      public function get isFirst() : Boolean
      {
         return m_isFirst;
      }
      
      public function set isFirst(param1:Boolean) : void
      {
         m_isFirst = param1;
      }
   }
}

