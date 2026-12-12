package func.hell.hellMap.data
{
   import cfg.Global;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import flash.utils.Dictionary;
   
   public class HellMapConfigData
   {
      
      private static var g_instance:HellMapConfigData;
      
      private const XML_NAME:String = "propHellMapPoint";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_campDic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      private var m_groupDic:Dictionary = new Dictionary();
      
      public function HellMapConfigData()
      {
         var _loc1_:Object = null;
         var _loc4_:Object = null;
         var _loc6_:HellMapConfigDataItem = null;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propHellMapPoint");
         if(!_loc1_)
         {
            throw Error("冥界配置不存在");
         }
         for each(_loc4_ in _loc1_)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc6_ = new HellMapConfigDataItem(_loc4_);
               m_dic[_loc6_.pointId] = _loc6_;
               _loc2_ = _loc6_.camp;
               _loc5_ = _loc6_.route;
               if(_loc5_ != 0 && _loc2_ == 0)
               {
                  _loc3_ = 1;
                  while(_loc3_ <= 2)
                  {
                     if(m_campDic[_loc3_])
                     {
                        m_campDic[_loc3_][_loc5_] = _loc6_;
                     }
                     else
                     {
                        m_campDic[_loc3_] = [];
                        m_campDic[_loc3_][_loc5_] = _loc6_;
                     }
                     _loc3_++;
                  }
               }
               else if(m_campDic[_loc2_])
               {
                  m_campDic[_loc2_][_loc5_] = _loc6_;
               }
               else
               {
                  m_campDic[_loc2_] = [];
                  m_campDic[_loc2_][_loc5_] = _loc6_;
               }
               m_groupDic[_loc6_.pointGroup] = 1;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : HellMapConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new HellMapConfigData();
         return g_instance;
      }
      
      public function checkIsHellGroup(param1:int) : Boolean
      {
         if(m_groupDic[param1] == 1)
         {
            return true;
         }
         return false;
      }
      
      public function checkIsHellPass(param1:int) : Boolean
      {
         var _loc2_:AdventureData = AdventureModel.getInstance().getDataById(param1);
         if(m_groupDic[_loc2_.groupId] == 1)
         {
            return true;
         }
         return false;
      }
      
      public function getCampArr(param1:int) : Array
      {
         return m_campDic[param1] as Array;
      }
      
      public function getItem(param1:int) : HellMapConfigDataItem
      {
         if(m_dic[param1] == null)
         {
            return null;
         }
         return m_dic[param1] as HellMapConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

