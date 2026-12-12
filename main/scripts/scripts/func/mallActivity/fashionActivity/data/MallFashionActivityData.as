package func.mallActivity.fashionActivity.data
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import utils.StringUtil;
   
   public class MallFashionActivityData
   {
      
      private var m_activityId:int;
      
      private var m_mallId:int;
      
      private var m_primeMallId:int;
      
      private var m_presentList:Array;
      
      private var m_consumeList:Array;
      
      public function MallFashionActivityData()
      {
         super();
      }
      
      public function get activityId() : int
      {
         return m_activityId;
      }
      
      public function get mallData() : MallData
      {
         return MallDataControl.getInstance().getMallDataByIndex(m_mallId);
      }
      
      public function get primeMallData() : MallData
      {
         return MallDataControl.getInstance().getMallDataByIndex(m_primeMallId);
      }
      
      public function get presentList() : Array
      {
         return m_presentList;
      }
      
      public function get desc() : String
      {
         var _loc2_:int = 0;
         var _loc1_:Array = null;
         var _loc3_:PropBaseData = null;
         var _loc4_:String = "";
         _loc2_ = 0;
         while(_loc2_ < m_presentList.length)
         {
            _loc1_ = m_presentList[_loc2_];
            _loc3_ = GameData.g_propList.getProp(_loc1_[0]);
            if(_loc3_)
            {
               _loc4_ += _loc2_ + 1 + "、" + _loc3_.name + "x" + _loc1_[1] + "\n";
            }
            _loc2_++;
         }
         return _loc4_;
      }
      
      public function get consumeList() : Array
      {
         return m_consumeList;
      }
      
      public function get affordConsume() : Boolean
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         for each(var _loc2_:Array in m_consumeList)
         {
            _loc3_ = int(GameData.g_goodsList.getCountByItemId(_loc2_[0]));
            _loc1_ = int(_loc2_[1]);
            if(_loc3_ < _loc1_)
            {
               return false;
            }
         }
         return true;
      }
      
      public function readCFG(param1:Object) : void
      {
         m_activityId = param1["Id"];
         m_mallId = param1["MallId"];
         m_primeMallId = param1["MallId_2"];
         m_presentList = StringUtil.extractStringToArrayInArray(param1["PresentList"]);
         m_consumeList = StringUtil.extractStringToArrayInArray(param1["ConsumeList"]);
      }
   }
}

