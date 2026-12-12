package func.barracks.godCamp.godcampBless
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class GodCampBlessConfigData
   {
      
      private static var g_instance:GodCampBlessConfigData;
      
      private const XML_NAME:String = "propBarracksBless";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function GodCampBlessConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:GodCampBlessConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propBarracksBless");
         if(!_loc1_)
         {
            throw Error("祝福配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new GodCampBlessConfigDataItem(_loc2_);
               if(m_dic[_loc3_.blessType] == null)
               {
                  m_dic[_loc3_.blessType] = [];
               }
               m_dic[_loc3_.blessType][_loc3_.blessLevel] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : GodCampBlessConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new GodCampBlessConfigData();
         return g_instance;
      }
      
      public function getItem(param1:int, param2:int) : GodCampBlessConfigDataItem
      {
         if(m_dic[param1] != null && m_dic[param1][param2] != null)
         {
            return m_dic[param1][param2] as GodCampBlessConfigDataItem;
         }
         return null;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

