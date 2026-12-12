package func.tenguCity.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   import utils.StringUtil;
   
   public class TenguTimePointConfigData
   {
      
      private static var instance:TenguTimePointConfigData;
      
      private const XML_NAME:String = "propTenguTimePoint";
      
      private var m_timePointDic:Dictionary;
      
      public var timePointCount:int = 0;
      
      public function TenguTimePointConfigData()
      {
         var _loc2_:Object = null;
         var _loc4_:TenguTimePointConfigDataItem = null;
         var _loc3_:Array = null;
         super();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propTenguTimePoint");
         if(!_loc1_)
         {
            throw Error("进度时间点配置不存在");
         }
         m_timePointDic = new Dictionary();
         for each(_loc2_ in _loc1_)
         {
            _loc4_ = new TenguTimePointConfigDataItem();
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = StringUtil.extractStringToArray(_loc2_["TimePoint"].toString(),";");
               _loc4_.setStartPoint(_loc3_[0].toString());
               _loc4_.setEndPoint(_loc3_[1].toString());
               _loc3_ = StringUtil.extractStringToIntArray(_loc2_["ProgressValue"].toString());
               _loc4_.startValue = _loc3_[0];
               _loc4_.endValue = _loc3_[1];
               _loc4_.timePointId = int(_loc2_["Id"]);
               m_timePointDic[_loc4_.timePointId] = _loc4_;
               timePointCount = timePointCount + 1;
            }
         }
      }
      
      public static function getInstance() : TenguTimePointConfigData
      {
         if(instance == null)
         {
            instance = new TenguTimePointConfigData();
            return instance;
         }
         return instance;
      }
      
      public function get timePointDic() : Dictionary
      {
         return m_timePointDic;
      }
   }
}

