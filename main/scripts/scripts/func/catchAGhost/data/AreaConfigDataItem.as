package func.catchAGhost.data
{
   import data.GameData;
   import data.propData.PropBaseData;
   import utils.StringUtil;
   
   public class AreaConfigDataItem
   {
      
      private var m_areaId:int;
      
      private var m_cost:int;
      
      private var m_areaName:int;
      
      private var m_randRewardVec:Vector.<PropBaseData>;
      
      public function AreaConfigDataItem(param1:Object)
      {
         var _loc4_:Array = null;
         var _loc2_:Array = null;
         var _loc3_:PropBaseData = null;
         super();
         m_areaId = int(param1["AreaId"]);
         m_cost = int(param1["Cost"]);
         m_areaName = int(param1["AreaName"]);
         m_randRewardVec = new Vector.<PropBaseData>();
         _loc4_ = StringUtil.extractStringToArray(param1["FailedRandReward"].toString(),";");
         for each(var _loc5_:String in _loc4_)
         {
            _loc2_ = StringUtil.extractStringToIntArray(_loc5_);
            _loc3_ = GameData.g_propList.getProp(_loc2_[0]);
            if(_loc3_)
            {
               _loc3_.curHeapNum = _loc2_[1];
               m_randRewardVec.push(_loc3_);
            }
         }
      }
      
      public function get randRewardVec() : Vector.<PropBaseData>
      {
         return m_randRewardVec;
      }
      
      public function get areaName() : int
      {
         return m_areaName;
      }
      
      public function set areaName(param1:int) : void
      {
         m_areaName = param1;
      }
      
      public function get cost() : int
      {
         return m_cost;
      }
      
      public function set cost(param1:int) : void
      {
         m_cost = param1;
      }
      
      public function get areaId() : int
      {
         return m_areaId;
      }
      
      public function set areaId(param1:int) : void
      {
         m_areaId = param1;
      }
   }
}

