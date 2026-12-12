package func.awakeWeaponSystem.configData
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class WeaponMaterialConfigData
   {
      
      private static var g_instance:WeaponMaterialConfigData;
      
      private const XML_NAME:String = "propAwakeOrigin";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function WeaponMaterialConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:WeaponMaterialConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propAwakeOrigin");
         if(!_loc1_)
         {
            throw Error("材料表配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new WeaponMaterialConfigDataItem(_loc2_);
               m_dic[_loc3_.itemId] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : WeaponMaterialConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new WeaponMaterialConfigData();
         return g_instance;
      }
      
      public function getItem(param1:int) : WeaponMaterialConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as WeaponMaterialConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

