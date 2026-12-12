package func.chuoPaoPao.data
{
   import flash.utils.Dictionary;
   
   public class ChuoPaoPaoData
   {
      
      private var m_currentTickCount:int = 60;
      
      private var m_currentRewardPool:Dictionary = new Dictionary();
      
      private var m_currentRewardItemCount:int = 0;
      
      private var m_lastRewardStamp:Number;
      
      private var m_startStamp:Number;
      
      private var m_endStamp:Number;
      
      public var playedTime:int;
      
      public function ChuoPaoPaoData()
      {
         super();
      }
      
      public function get currentRewardPool() : Dictionary
      {
         return m_currentRewardPool;
      }
      
      public function set currentRewardPool(param1:Dictionary) : void
      {
         m_currentRewardPool = param1;
      }
      
      public function get currentRewardItemCount() : int
      {
         return m_currentRewardItemCount;
      }
      
      public function set currentRewardItemCount(param1:int) : void
      {
         m_currentRewardItemCount = param1;
      }
      
      public function get endStamp() : Number
      {
         return m_endStamp;
      }
      
      public function set endStamp(param1:Number) : void
      {
         m_endStamp = param1;
      }
      
      public function get startStamp() : Number
      {
         return m_startStamp;
      }
      
      public function set startStamp(param1:Number) : void
      {
         m_startStamp = param1;
      }
      
      public function get lastRewardStamp() : Number
      {
         return m_lastRewardStamp;
      }
      
      public function set lastRewardStamp(param1:Number) : void
      {
         m_lastRewardStamp = param1;
      }
      
      public function get currentTickCount() : int
      {
         return m_currentTickCount;
      }
      
      public function set currentTickCount(param1:int) : void
      {
         m_currentTickCount = param1;
      }
   }
}

