package func.awakeWeaponSystem.configData
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class WeaponSynthConfigData
   {
      
      private static var g_instance:WeaponSynthConfigData;
      
      private const XML_NAME:String = "propAwakeSynth";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_realDic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function WeaponSynthConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:WeaponSynthConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propAwakeSynth");
         if(!_loc1_)
         {
            throw Error("材料合成配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new WeaponSynthConfigDataItem(_loc2_);
               m_dic[_loc3_.productProp.itemId] = _loc3_;
               m_realDic[_loc3_.id] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : WeaponSynthConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new WeaponSynthConfigData();
         return g_instance;
      }
      
      public function getItemById(param1:int) : WeaponSynthConfigDataItem
      {
         if(!m_realDic[param1])
         {
            return null;
         }
         return m_realDic[param1] as WeaponSynthConfigDataItem;
      }
      
      public function getItem(param1:int) : WeaponSynthConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as WeaponSynthConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

