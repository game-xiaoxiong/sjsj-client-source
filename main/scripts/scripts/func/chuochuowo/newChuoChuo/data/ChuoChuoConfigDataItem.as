package func.chuochuowo.newChuoChuo.data
{
   import data.GameData;
   import data.propData.PropBaseData;
   import utils.StringUtil;
   
   public class ChuoChuoConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_prop:PropBaseData;
      
      private var m_isExtend:Boolean;
      
      private var m_ruleInfo:String;
      
      private var m_exchangeCondition:ChuoChuoExchangeCondition;
      
      private var m_maxCount:int;
      
      private var m_couponClient:Array;
      
      public function ChuoChuoConfigDataItem(param1:Object)
      {
         super();
         m_id = param1["Id"];
         m_ruleInfo = param1["RuleInfo"];
         m_maxCount = int(param1["MaxCount"]);
         var _loc3_:Array = StringUtil.extractStringToArray(param1["Reward"],";");
         m_isExtend = param1["isExtend"] != 0;
         var _loc8_:String = _loc3_[0];
         var _loc9_:Array = StringUtil.extractStringToArray(_loc8_);
         var _loc7_:PropBaseData = GameData.g_propList.getProp(_loc9_[0]);
         if(_loc7_)
         {
            _loc7_.curHeapNum = _loc9_[1];
            if(_loc9_.length >= 2 && _loc9_[2] == 1)
            {
               _loc7_.quality = 4;
            }
         }
         m_prop = _loc7_;
         _loc3_ = StringUtil.extractStringToArray(param1["Rule"]);
         var _loc2_:int = int(_loc3_[1]);
         var _loc6_:int = int(_loc3_[0]);
         _loc3_ = StringUtil.extractStringToIntArray(param1["AllowAvatarId"]);
         var _loc4_:Array = _loc3_;
         m_exchangeCondition = new ChuoChuoExchangeCondition(_loc2_,_loc6_,_loc4_);
         var _loc5_:Array;
         m_couponClient = _loc5_ = StringUtil.extractStringToArrayArr(param1["CouponClient"]);
      }
      
      public function get maxCount() : int
      {
         return m_maxCount;
      }
      
      public function get exchangeCondition() : ChuoChuoExchangeCondition
      {
         return m_exchangeCondition;
      }
      
      public function get ruleInfo() : String
      {
         return m_ruleInfo;
      }
      
      public function get isExtend() : Boolean
      {
         return m_isExtend;
      }
      
      public function get prop() : PropBaseData
      {
         return m_prop;
      }
      
      public function get coupon() : Array
      {
         return m_couponClient;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

