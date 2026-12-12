package func.barracks.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class GodCampIconConfigData
   {
      
      private static var g_instance:GodCampIconConfigData;
      
      private const XML_NAME:String = "propBarracksIcon";
      
      private var m_iconTypeDic:Dictionary = new Dictionary();
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function GodCampIconConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:GodCampIconConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propBarracksIcon");
         if(!_loc1_)
         {
            throw Error("神军营icon配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new GodCampIconConfigDataItem(_loc2_);
               m_dic[_loc3_.id] = _loc3_;
               if(m_iconTypeDic[_loc3_.iconType] == null)
               {
                  m_iconTypeDic[_loc3_.iconType] = [];
               }
               (m_iconTypeDic[_loc3_.iconType] as Array).push(_loc3_);
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : GodCampIconConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new GodCampIconConfigData();
         return g_instance;
      }
      
      public function getItem(param1:int) : GodCampIconConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as GodCampIconConfigDataItem;
      }
      
      public function getIconType(param1:int) : Array
      {
         if(!m_iconTypeDic[param1])
         {
            return null;
         }
         return m_iconTypeDic[param1] as Array;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

