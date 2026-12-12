package func.halloween2013.data
{
   import data.propData.PropBaseData;
   
   public class HeartRewardConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_heartNum:int;
      
      private var m_propVec:Vector.<PropBaseData>;
      
      public function HeartRewardConfigDataItem()
      {
         super();
      }
      
      public function get propVec() : Vector.<PropBaseData>
      {
         return m_propVec;
      }
      
      public function set propVec(param1:Vector.<PropBaseData>) : void
      {
         m_propVec = param1;
      }
      
      public function get heartNum() : int
      {
         return m_heartNum;
      }
      
      public function set heartNum(param1:int) : void
      {
         m_heartNum = param1;
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function set id(param1:int) : void
      {
         m_id = param1;
      }
   }
}

