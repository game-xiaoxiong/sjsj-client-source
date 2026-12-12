package func.shootGame.data
{
   import cfg.Global;
   import data.propData.PropBaseData;
   import flash.utils.Dictionary;
   
   public class ShootGameConfigData
   {
      
      private static var g_instance:ShootGameConfigData;
      
      private const XML_NAME:String = "propShoot";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      private var m_uniqueArr:Array = [];
      
      public function ShootGameConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:ShootGameConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propShoot");
         if(!_loc1_)
         {
            throw Error("捉鬼区域配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new ShootGameConfigDataItem(_loc2_);
               m_dic[_loc3_.id] = _loc3_;
               m_length = m_length + 1;
            }
         }
         initUniqueArr();
      }
      
      public static function getInstance() : ShootGameConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new ShootGameConfigData();
         return g_instance;
      }
      
      public function get uniqueArr() : Array
      {
         return m_uniqueArr;
      }
      
      private function initUniqueArr() : void
      {
         var _loc1_:int = 0;
         var _loc3_:PropBaseData = null;
         for(var _loc2_ in m_dic)
         {
            _loc1_ = 0;
            while(_loc1_ < (m_dic[_loc2_] as ShootGameConfigDataItem).rewardList.length)
            {
               _loc3_ = (m_dic[_loc2_] as ShootGameConfigDataItem).rewardList[_loc1_];
               if(m_uniqueArr.indexOf(_loc3_.itemId) == -1)
               {
                  m_uniqueArr.push(_loc3_.itemId);
               }
               _loc1_++;
            }
         }
      }
      
      public function getItem(param1:int) : ShootGameConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as ShootGameConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

