package func.tenguCity.data
{
   import flash.utils.Dictionary;
   import utils.DateManage;
   
   public class TenguCityData
   {
      
      public static const BUIL_STATUS_CAPTURE:int = 2;
      
      public static const BUIL_STATUS_ATTACK:int = 1;
      
      public static const BUIL_STATUS_WAIT:int = 0;
      
      public static const TIME_STATUS_BEFORE:int = 0;
      
      public static const TIME_STATUS_OPEN:int = 1;
      
      public static const TIME_STATUS_CLOSE:int = 2;
      
      public static const TIME_STATUS_AFTER:int = 3;
      
      private var m_progressValue:Number = -1;
      
      private var m_timeStatus:int;
      
      private var m_progressId:int;
      
      private var m_tenguCityDataConfigItem:TenguCityConfigDataItem;
      
      private var m_timePointStartIndex:int = 1;
      
      private var m_progressStartIndex:int = 1;
      
      private var m_valueToIdDic:Dictionary;
      
      private var m_nextBuildingId:int;
      
      private var m_nextTime:String;
      
      private var m_isOpenTime:Boolean = false;
      
      private var m_debugTime:Number = 0;
      
      private var m_nextProgressValue:int;
      
      private var m_lastTimeNum:Number = 0;
      
      public function TenguCityData()
      {
         super();
         initValueToIdDic();
      }
      
      public function get timeStatus() : int
      {
         refreshCurrentData();
         return m_timeStatus;
      }
      
      public function setDebugTime(param1:Number) : void
      {
         m_debugTime = param1;
      }
      
      public function get nextTime() : String
      {
         return m_nextTime;
      }
      
      public function set nextTime(param1:String) : void
      {
         m_nextTime = param1;
      }
      
      public function get isOpenTime() : Boolean
      {
         return m_isOpenTime;
      }
      
      public function get nextBuildingId() : int
      {
         return m_nextBuildingId;
      }
      
      public function set nextBuildingId(param1:int) : void
      {
         m_nextBuildingId = param1;
      }
      
      private function initValueToIdDic() : void
      {
         var _loc1_:int = 0;
         var _loc3_:TenguCityConfigDataItem = null;
         var _loc2_:int = 0;
         m_valueToIdDic = new Dictionary();
         _loc1_ = 1;
         while(_loc1_ <= TenguCityConfigData.getInstance().progressCount)
         {
            _loc3_ = TenguCityConfigData.getInstance().getProgressDicById(_loc1_);
            _loc2_ = _loc3_.startProgress;
            while(_loc2_ <= _loc3_.endProgress)
            {
               m_valueToIdDic[_loc2_] = _loc3_.progressId;
               _loc2_++;
            }
            _loc1_++;
         }
      }
      
      public function get storyId() : int
      {
         refreshCurrentData();
         if(m_tenguCityDataConfigItem)
         {
            return m_tenguCityDataConfigItem.storyId;
         }
         return 1;
      }
      
      public function get passId() : int
      {
         refreshCurrentData();
         if(m_tenguCityDataConfigItem)
         {
            return m_tenguCityDataConfigItem.passId;
         }
         return 0;
      }
      
      public function get buildingId() : int
      {
         refreshCurrentData();
         if(m_tenguCityDataConfigItem)
         {
            return m_tenguCityDataConfigItem.buildingId;
         }
         return 1;
      }
      
      private function refreshProgressValue() : Boolean
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:int = 0;
         var _loc4_:TenguTimePointConfigDataItem = null;
         if(m_debugTime == 0)
         {
            _loc2_ = Number(DateManage.getInstance().getTime().time);
         }
         else
         {
            _loc2_ = m_debugTime;
         }
         if(Math.abs(_loc2_ - m_lastTimeNum) < 1000)
         {
            return false;
         }
         m_lastTimeNum = _loc2_;
         m_progressValue = -1;
         _loc3_ = m_timePointStartIndex;
         while(_loc3_ <= TenguTimePointConfigData.getInstance().timePointCount)
         {
            _loc4_ = TenguTimePointConfigData.getInstance().timePointDic[_loc3_];
            if(_loc2_ < _loc4_.startTime.time)
            {
               if(_loc3_ == m_timePointStartIndex)
               {
                  m_timeStatus = 0;
               }
               else
               {
                  m_timeStatus = 2;
               }
               m_isOpenTime = false;
               _loc1_ = _loc4_.startValue;
               m_progressValue = _loc1_;
               _loc4_ = TenguTimePointConfigData.getInstance().timePointDic[_loc3_];
               m_nextTime = _loc4_.startTimeStr;
               m_nextProgressValue = _loc4_.startValue;
               break;
            }
            if(_loc2_ < _loc4_.endTime.time)
            {
               _loc1_ = _loc4_.startValue + (_loc4_.endValue - _loc4_.startValue) * (_loc2_ - _loc4_.startTime.time) / (_loc4_.endTime.time - _loc4_.startTime.time);
               m_progressValue = _loc1_;
               m_timeStatus = 1;
               m_isOpenTime = true;
               break;
            }
            _loc3_++;
         }
         if(m_progressValue >= 240)
         {
            m_timeStatus = 3;
            m_progressValue = 241;
         }
         return true;
      }
      
      private function refreshCurrentData() : void
      {
         var _loc1_:int = 0;
         var _loc2_:TenguCityConfigDataItem = null;
         if(!refreshProgressValue())
         {
            return;
         }
         if(m_nextProgressValue > 241)
         {
            m_nextProgressValue = 241;
         }
         m_progressId = m_valueToIdDic[Math.floor(m_progressValue)];
         if(m_isOpenTime == false)
         {
            _loc1_ = int(m_valueToIdDic[Math.floor(m_nextProgressValue)]);
            _loc2_ = TenguCityConfigData.getInstance().getProgressDicById(_loc1_);
            if(_loc2_)
            {
               m_nextBuildingId = _loc2_.buildingId;
            }
         }
         if(m_progressId != 0)
         {
            m_tenguCityDataConfigItem = TenguCityConfigData.getInstance().getProgressDicById(m_progressId);
         }
      }
      
      public function get progressId() : int
      {
         refreshCurrentData();
         return m_progressId;
      }
      
      public function get isMoonBack() : Boolean
      {
         return progressId >= 12;
      }
      
      public function get progressValue() : Number
      {
         refreshProgressValue();
         return m_progressValue;
      }
   }
}

