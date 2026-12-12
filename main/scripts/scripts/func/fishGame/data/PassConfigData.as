package func.fishGame.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class PassConfigData
   {
      
      private static var instance:PassConfigData;
      
      private const XML_NAME:String = "propFishing";
      
      private var m_passDic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function PassConfigData()
      {
         var _loc2_:Object = null;
         var _loc3_:PassConfigDataItem = null;
         super();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propFishing");
         if(!_loc1_)
         {
            throw Error("钓鱼配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new PassConfigDataItem(_loc2_);
               m_passDic[_loc3_.id] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : PassConfigData
      {
         if(instance == null)
         {
            instance = new PassConfigData();
            return instance;
         }
         return instance;
      }
      
      public function getItem(param1:int) : PassConfigDataItem
      {
         if(!m_passDic[param1])
         {
            return null;
         }
         return m_passDic[param1] as PassConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

