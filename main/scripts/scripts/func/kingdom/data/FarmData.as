package func.kingdom.data
{
   public class FarmData
   {
      
      private var m_level:int;
      
      private var m_id:int;
      
      private var m_name:String;
      
      private var m_time:int;
      
      private var m_timeString:String;
      
      private var m_outputArr:Array;
      
      private var m_sourceImg:String;
      
      private var m_havestImg:String;
      
      private var m_buildingId:int;
      
      public function FarmData(param1:Object)
      {
         var _loc3_:Array = null;
         super();
         m_id = param1["ID"];
         m_level = param1["Level"];
         m_name = param1["CardName"];
         m_time = param1["Time"];
         var _loc7_:int = m_time / 60;
         var _loc4_:int = m_time % 60;
         m_timeString = _loc7_ + "分";
         if(_loc4_ > 0)
         {
            m_timeString += _loc4_ + "秒";
         }
         m_sourceImg = param1["Source"];
         m_havestImg = param1["SourceHarvest"];
         m_buildingId = param1["BuildingID"];
         var _loc5_:String = String(param1["Output"]);
         var _loc6_:Array = _loc5_.split(";");
         m_outputArr = [];
         for each(var _loc2_:String in _loc6_)
         {
            _loc3_ = _loc2_.split(",");
            m_outputArr[int(_loc3_[0])] = int(_loc3_[1]);
         }
      }
      
      public function get buildingId() : int
      {
         return m_buildingId;
      }
      
      public function get havestImg() : String
      {
         return m_havestImg;
      }
      
      public function get sourceImg() : String
      {
         return m_sourceImg;
      }
      
      public function get outputArr() : Array
      {
         return m_outputArr;
      }
      
      public function get time() : int
      {
         return m_time;
      }
      
      public function get timeString() : String
      {
         return this.m_timeString;
      }
      
      public function get name() : String
      {
         return m_name;
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function get level() : int
      {
         return m_level;
      }
      
      public function get isSuper() : Boolean
      {
         return int(m_id / 1000) == 2;
      }
   }
}

