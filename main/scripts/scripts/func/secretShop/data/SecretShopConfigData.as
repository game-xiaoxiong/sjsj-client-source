package func.secretShop.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   import utils.DateManage;
   
   public class SecretShopConfigData
   {
      
      private static var g_instance:SecretShopConfigData;
      
      private const XML_NAME:String = "propSecretShop";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_treasureVec:Vector.<SecretShopConfigDataItem> = new Vector.<SecretShopConfigDataItem>();
      
      private var m_treasureDic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function SecretShopConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:SecretShopConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propSecretShop");
         if(!_loc1_)
         {
            throw Error("神秘商城配置不存在");
         }
         _loc3_ = DateManage.getInstance().getTime().time / 1000;
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc4_ = new SecretShopConfigDataItem(_loc2_);
               m_dic[_loc4_.id] = _loc4_;
               if(_loc4_.isTreasure)
               {
                  m_treasureVec.push(_loc4_);
                  if(_loc3_ >= _loc4_.startTime && _loc3_ < _loc4_.endTime || _loc4_.startTime == 0 || _loc4_.endTime == 0)
                  {
                     m_treasureDic[_loc4_.prop.itemId] = _loc4_;
                  }
               }
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : SecretShopConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new SecretShopConfigData();
         return g_instance;
      }
      
      public function get treasureDic() : Dictionary
      {
         return m_treasureDic;
      }
      
      public function get treasureVec() : Vector.<SecretShopConfigDataItem>
      {
         return m_treasureVec;
      }
      
      public function getItem(param1:int) : SecretShopConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as SecretShopConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

