package func.OldPlayerBack.data
{
   import data.GameData;
   import data.propData.PropBaseData;
   import utils.StringUtil;
   
   public class OldPlayerBackConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_day:int;
      
      private var m_rewardList:Vector.<PropBaseData> = new Vector.<PropBaseData>();
      
      public function OldPlayerBackConfigDataItem(param1:Object)
      {
         var _loc3_:int = 0;
         var _loc5_:String = null;
         var _loc6_:Array = null;
         var _loc4_:PropBaseData = null;
         super();
         m_id = int(param1["Id"]);
         m_day = int(param1["Day"]);
         var _loc2_:Array = StringUtil.extractStringToArray(param1["RewardList"],";");
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc5_ = _loc2_[_loc3_];
            _loc6_ = StringUtil.extractStringToArray(_loc5_);
            _loc4_ = GameData.g_propList.getProp(_loc6_[0]);
            if(_loc4_)
            {
               _loc4_.curHeapNum = _loc6_[1];
            }
            m_rewardList.push(_loc4_);
            _loc3_++;
         }
      }
      
      public function get rewardList() : Vector.<PropBaseData>
      {
         return m_rewardList;
      }
      
      public function get day() : int
      {
         return m_day;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

