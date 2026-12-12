package func.clientClue
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class ClientClueConfigData
   {
      
      private static var g_instance:ClientClueConfigData;
      
      private const XML_NAME:String = "propClue";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function ClientClueConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:ClientClueConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propClue");
         if(!_loc1_)
         {
            throw Error("客户端线索配置表不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new ClientClueConfigDataItem(_loc2_);
               m_dic[_loc3_.id] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : ClientClueConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new ClientClueConfigData();
         return g_instance;
      }
      
      public function getItem(param1:int) : ClientClueConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as ClientClueConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

