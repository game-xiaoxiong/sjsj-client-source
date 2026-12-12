package func.pumpkinCity.data
{
   import data.GameData;
   import data.propData.PropBaseData;
   import utils.StringUtil;
   
   public class FlowerConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_ghostId:int;
      
      private var m_flowerNum:int;
      
      private var m_propVec:Vector.<PropBaseData> = new Vector.<PropBaseData>();
      
      public function FlowerConfigDataItem(param1:Object)
      {
         var _loc2_:Array = null;
         var _loc3_:PropBaseData = null;
         super();
         m_id = int(param1["Id"]);
         m_ghostId = int(param1["GhostId"]);
         m_flowerNum = int(param1["FlowerNum"]);
         var _loc4_:Array = StringUtil.extractStringToArray(param1["RewardList"].toString(),";");
         for each(var _loc5_:String in _loc4_)
         {
            _loc2_ = StringUtil.extractStringToIntArray(_loc5_);
            _loc3_ = GameData.g_propList.getProp(_loc2_[0]);
            if(_loc3_)
            {
               _loc3_.curHeapNum = _loc2_[1];
               m_propVec.push(_loc3_);
            }
         }
      }
      
      public function get propVec() : Vector.<PropBaseData>
      {
         return m_propVec;
      }
      
      public function get flowerNum() : int
      {
         return m_flowerNum;
      }
      
      public function get ghostId() : int
      {
         return m_ghostId;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

