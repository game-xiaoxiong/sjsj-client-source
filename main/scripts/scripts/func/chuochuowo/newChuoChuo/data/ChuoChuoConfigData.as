package func.chuochuowo.newChuoChuo.data
{
   import cfg.Global;
   
   public class ChuoChuoConfigData
   {
      
      private static var instance:ChuoChuoConfigData;
      
      private const XML_NAME:String = "propChuoChuoWoAward";
      
      private var m_rewardArr:Array = [];
      
      private var m_length:int = 0;
      
      public function ChuoChuoConfigData()
      {
         var _loc2_:Object = null;
         var _loc3_:ChuoChuoConfigDataItem = null;
         super();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propChuoChuoWoAward");
         if(!_loc1_)
         {
            throw Error("戳戳我配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String) && int(_loc2_["Id"] != 0))
            {
               _loc3_ = new ChuoChuoConfigDataItem(_loc2_);
               m_rewardArr[_loc3_.id] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : ChuoChuoConfigData
      {
         if(instance == null)
         {
            instance = new ChuoChuoConfigData();
            return instance;
         }
         return instance;
      }
      
      public function get length() : int
      {
         return m_length;
      }
      
      public function getDataItem(param1:int) : ChuoChuoConfigDataItem
      {
         if(m_rewardArr[param1])
         {
            return m_rewardArr[param1] as ChuoChuoConfigDataItem;
         }
         return null;
      }
      
      public function ChuoChuoExchangeLength() : int
      {
         return m_rewardArr.length - 1;
      }
   }
}

