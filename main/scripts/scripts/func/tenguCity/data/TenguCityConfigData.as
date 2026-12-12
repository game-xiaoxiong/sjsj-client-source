package func.tenguCity.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class TenguCityConfigData
   {
      
      private static var instance:TenguCityConfigData;
      
      private const XML_NAME:String = "propTenguCityProgress";
      
      private var m_progressDic:Dictionary;
      
      public var progressCount:int = 0;
      
      public function TenguCityConfigData()
      {
         var _loc2_:Object = null;
         var _loc3_:TenguCityConfigDataItem = null;
         super();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propTenguCityProgress");
         if(!_loc1_)
         {
            throw Error("天狗之城攻城进度配置不存在");
         }
         m_progressDic = new Dictionary();
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new TenguCityConfigDataItem(_loc2_);
               m_progressDic[_loc3_.progressId] = _loc3_;
               progressCount = progressCount + 1;
            }
         }
      }
      
      public static function getInstance() : TenguCityConfigData
      {
         if(instance == null)
         {
            instance = new TenguCityConfigData();
            return instance;
         }
         return instance;
      }
      
      public function getProgressDicById(param1:int) : TenguCityConfigDataItem
      {
         return m_progressDic[param1];
      }
   }
}

