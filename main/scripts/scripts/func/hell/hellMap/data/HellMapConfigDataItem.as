package func.hell.hellMap.data
{
   import utils.StringUtil;
   
   public class HellMapConfigDataItem
   {
      
      private var m_pointId:int;
      
      private var m_pointName:String;
      
      private var m_pointBmp:String;
      
      private var m_reputation:int;
      
      private var m_pointGroup:int;
      
      private var m_pointX:int;
      
      private var m_pointY:int;
      
      private var m_specialLimit:int;
      
      private var m_camp:int;
      
      private var m_route:int;
      
      public function HellMapConfigDataItem(param1:*)
      {
         super();
         m_pointId = int(param1["PointId"]);
         m_pointName = param1["PointName"];
         m_pointBmp = param1["PointBmp"];
         m_reputation = param1["Reputation"];
         m_pointGroup = param1["PointGroup"];
         m_pointX = param1["PointX"];
         m_pointY = param1["PointY"];
         m_specialLimit = param1["SpecialLimit"];
         var _loc2_:Array = StringUtil.extractStringToIntArray(param1["Camp"]);
         m_camp = _loc2_.length > 1 ? 0 : _loc2_[0];
         m_route = param1["Route"];
      }
      
      public function get route() : int
      {
         return m_route;
      }
      
      public function get camp() : int
      {
         return m_camp;
      }
      
      public function get specialLimit() : int
      {
         return m_specialLimit;
      }
      
      public function get pointY() : int
      {
         return m_pointY;
      }
      
      public function get pointX() : int
      {
         return m_pointX;
      }
      
      public function get pointGroup() : int
      {
         return m_pointGroup;
      }
      
      public function get reputation() : int
      {
         return m_reputation;
      }
      
      public function get pointBmp() : String
      {
         return m_pointBmp;
      }
      
      public function get pointName() : String
      {
         if(m_pointName == null)
         {
            return "";
         }
         return m_pointName;
      }
      
      public function get pointId() : int
      {
         return m_pointId;
      }
   }
}

