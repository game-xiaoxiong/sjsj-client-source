package data
{
   import cfg.Global;
   import control.activity.IPackRewardConfigData;
   import flash.utils.Dictionary;
   import module.ModuleManager;
   
   public class PackRewardConfigData implements IPackRewardConfigData
   {
      
      private static var g_instance:PackRewardConfigData;
      
      private const XML_NAME:String = "propPacks";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function PackRewardConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:PackRewardConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propPacks");
         if(!_loc1_)
         {
            throw Error("礼包奖励配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new PackRewardConfigDataItem(_loc2_);
               m_dic[_loc3_.id] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : PackRewardConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new PackRewardConfigData();
         ModuleManager.getInstance().pushModule(IPackRewardConfigData,g_instance);
         return g_instance;
      }
      
      public function getItem(param1:int) : PackRewardConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as PackRewardConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
      
      public function getItemForActivity(param1:int) : *
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1];
      }
      
      public function init() : void
      {
      }
      
      public function openPanel() : void
      {
      }
      
      public function closePanel() : void
      {
      }
   }
}

