package func.sportGameThird.data
{
   import utils.DateManage;
   
   public class SportActivityData
   {
      
      private var m_timeDuan:Array = [];
      
      public function SportActivityData()
      {
         super();
         var _loc3_:int = DateManage.getInstance().getTodayTimeStamp(12,45,0) / 1000;
         var _loc4_:int = DateManage.getInstance().getTodayTimeStamp(13,0,0) / 1000;
         m_timeDuan.push({
            "start":_loc3_,
            "end":_loc4_
         });
         var _loc2_:int = DateManage.getInstance().getTodayTimeStamp(18,45,0) / 1000;
         var _loc1_:int = DateManage.getInstance().getTodayTimeStamp(19,0,0) / 1000;
         m_timeDuan.push({
            "start":_loc2_,
            "end":_loc1_
         });
      }
      
      public function checkActivityOpen() : Boolean
      {
         var _loc1_:int = 0;
         var _loc3_:SportGameActivityConfigDataItem = null;
         var _loc2_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < SportGameActivityConfigData.getInstance().getDicLength())
         {
            _loc3_ = SportGameActivityConfigData.getInstance().getItem(_loc1_ + 1);
            if(_loc3_)
            {
               _loc2_ = 0;
               while(_loc2_ < _loc3_.timeSectionArr.length)
               {
                  if(_loc3_.timeSectionArr[_loc2_].calTimeOffset() == 0)
                  {
                     return true;
                  }
                  _loc2_++;
               }
            }
            _loc1_++;
         }
         return false;
      }
      
      public function checkTreasureOpen() : Boolean
      {
         var _loc1_:int = 0;
         var _loc2_:SportGameActivityConfigDataItem = SportGameActivityConfigData.getInstance().getItem(2);
         if(_loc2_)
         {
            _loc1_ = 0;
            while(_loc1_ < _loc2_.timeSectionArr.length)
            {
               if(_loc2_.timeSectionArr[_loc1_].calTimeOffset() == 0)
               {
                  return true;
               }
               _loc1_++;
            }
         }
         return false;
      }
   }
}

