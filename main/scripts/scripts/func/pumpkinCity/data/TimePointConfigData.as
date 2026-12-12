package func.pumpkinCity.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   import utils.DateManage;
   
   public class TimePointConfigData
   {
      
      private static var instance:TimePointConfigData;
      
      private const XML_NAME:String = "propPumpkinTimePoint";
      
      private var m_dic:Dictionary;
      
      private var m_startTime:int;
      
      public function TimePointConfigData()
      {
         var _loc3_:Object = null;
         var _loc4_:TimePointConfigDataItem = null;
         super();
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propPumpkinTimePoint");
         if(!_loc2_)
         {
            throw Error("头衔数据不存在");
         }
         var _loc1_:int = 0;
         m_dic = new Dictionary();
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = new TimePointConfigDataItem(_loc3_);
               m_dic[_loc4_.id] = _loc4_;
               _loc1_++;
            }
         }
         m_dic["length"] = _loc1_;
         m_startTime = DateManage.getInstance().getDateByStr("2014/12/19 00:00:00").time / 1000;
      }
      
      public static function getInstance() : TimePointConfigData
      {
         if(instance == null)
         {
            instance = new TimePointConfigData();
            return instance;
         }
         return instance;
      }
      
      public function getCurrentDataItem() : TimePointConfigDataItem
      {
         var _loc1_:int = Math.floor((DateManage.getInstance().getTime().time / 1000 - m_startTime) / 3600);
         return getDataItem(_loc1_);
      }
      
      public function getDataItem(param1:int) : TimePointConfigDataItem
      {
         return m_dic[param1] as TimePointConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return int(m_dic["length"]);
      }
   }
}

