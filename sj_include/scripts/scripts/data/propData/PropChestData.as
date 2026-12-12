package data.propData
{
   public final class PropChestData extends PropBaseData
   {
      
      private var _m_type:int;
      
      private var _m_time:int;
      
      private var _m_isOver:int;
      
      private var _m_propList:Array;
      
      public function PropChestData()
      {
         super();
      }
      
      public function get m_propList() : Array
      {
         return this._m_propList;
      }
      
      public function set m_propList(param1:Array) : void
      {
         this._m_propList = param1;
      }
      
      public function get m_isOver() : int
      {
         return this._m_isOver;
      }
      
      public function set m_isOver(param1:int) : void
      {
         this._m_isOver = param1;
      }
      
      public function get m_time() : int
      {
         return this._m_time;
      }
      
      public function set m_time(param1:int) : void
      {
         this._m_time = param1;
      }
      
      public function get m_type() : int
      {
         return this._m_type;
      }
      
      public function set m_type(param1:int) : void
      {
         this._m_type = param1;
      }
   }
}

