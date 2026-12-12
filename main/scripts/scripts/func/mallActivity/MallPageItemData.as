package func.mallActivity
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import utils.DateManage;
   
   public class MallPageItemData
   {
      
      private var m_id:int;
      
      private var m_mainIndex:int;
      
      private var m_subIndex:int;
      
      private var m_itemList:Array;
      
      public function MallPageItemData(param1:Object)
      {
         var _loc3_:String = null;
         var _loc2_:MallData = null;
         super();
         m_id = param1.Index;
         m_mainIndex = param1.Index;
         m_subIndex = param1.SubIndex;
         var _loc5_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc4_:Array = (param1.items as String).split(",");
         m_itemList = [];
         for each(_loc3_ in _loc4_)
         {
            _loc2_ = MallDataControl.getInstance().getMallDataByIndex(int(_loc3_));
            if(_loc2_.startTime == 0 && _loc2_.endTime == 0 || _loc5_ >= _loc2_.startTime && _loc5_ < _loc2_.endTime)
            {
               m_itemList.push(int(_loc3_));
            }
         }
      }
      
      public function get mainIndex() : int
      {
         return m_mainIndex;
      }
      
      public function get subIndex() : int
      {
         return m_subIndex;
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function get itemList() : Array
      {
         return m_itemList;
      }
   }
}

