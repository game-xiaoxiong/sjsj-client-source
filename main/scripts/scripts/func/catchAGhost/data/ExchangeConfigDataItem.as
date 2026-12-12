package func.catchAGhost.data
{
   import data.GameData;
   import data.propData.PropBaseData;
   import utils.StringUtil;
   
   public class ExchangeConfigDataItem
   {
      
      private var m_exchangeId:int;
      
      private var m_costVec:Vector.<NeedItem>;
      
      private var m_rewardVec:Vector.<PropBaseData>;
      
      private var m_isOnce:int;
      
      private var m_area:int;
      
      private var m_type:int;
      
      public function ExchangeConfigDataItem(param1:Object)
      {
         var _loc5_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:PropBaseData = null;
         var _loc7_:Array = null;
         var _loc2_:NeedItem = null;
         super();
         m_exchangeId = int(param1["ExchangeId"]);
         m_costVec = new Vector.<NeedItem>();
         m_rewardVec = new Vector.<PropBaseData>();
         _loc5_ = StringUtil.extractStringToArray(param1["RewardList"].toString(),";");
         for each(var _loc6_:String in _loc5_)
         {
            _loc3_ = StringUtil.extractStringToNumberArray(_loc6_);
            _loc4_ = GameData.g_propList.getProp(_loc3_[0]);
            if(_loc4_)
            {
               _loc4_.curHeapNum = _loc3_[1];
               if(_loc3_[2])
               {
                  _loc4_.soulBallQuality = Number(_loc3_[2]) * 100;
               }
               m_rewardVec.push(_loc4_);
            }
         }
         _loc5_ = StringUtil.extractStringToArray(param1["Cost"].toString(),";");
         for each(var _loc8_:String in _loc5_)
         {
            _loc7_ = StringUtil.extractStringToIntArray(_loc8_);
            _loc2_ = new NeedItem();
            _loc2_.index = _loc7_[0];
            _loc2_.num = _loc7_[1];
            m_costVec.push(_loc2_);
         }
         m_isOnce = int(param1["IsOnce"]);
         m_area = int(param1["Area"]);
         m_type = int(param1["Type"]);
      }
      
      public function get area() : int
      {
         return m_area;
      }
      
      public function get isOnce() : int
      {
         return m_isOnce;
      }
      
      public function get rewardVec() : Vector.<PropBaseData>
      {
         return m_rewardVec;
      }
      
      public function get costVec() : Vector.<NeedItem>
      {
         return m_costVec;
      }
      
      public function get exchangeId() : int
      {
         return m_exchangeId;
      }
      
      public function get type() : int
      {
         return m_type;
      }
   }
}

