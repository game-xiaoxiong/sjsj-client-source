package func.yuandan2015
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class Yuandan2015ConfigData
   {
      
      private static var g_instance:Yuandan2015ConfigData;
      
      private const XML_NAME:String = "propEggsExch";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function Yuandan2015ConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:Yuandan2015ConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propEggsExch");
         if(!_loc1_)
         {
            throw Error("propEggsExch兑换配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new Yuandan2015ConfigDataItem(_loc2_);
               m_dic[_loc3_.id] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : Yuandan2015ConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new Yuandan2015ConfigData();
         return g_instance;
      }
      
      public function getItem(param1:int) : Yuandan2015ConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as Yuandan2015ConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

