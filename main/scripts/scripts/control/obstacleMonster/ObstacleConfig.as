package control.obstacleMonster
{
   import cfg.Global;
   import utils.StringUtil;
   
   public class ObstacleConfig
   {
      
      private static var g_instance:ObstacleConfig;
      
      private var m_monList:Array;
      
      private var m_monCreator:Array;
      
      public function ObstacleConfig()
      {
         super();
         initData();
      }
      
      public static function getInstance() : ObstacleConfig
      {
         if(!g_instance)
         {
            g_instance = new ObstacleConfig();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         m_monList = [];
         initCreator();
      }
      
      public function getMonInfo(param1:int) : ObstacleMonsterData
      {
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc2_:ObstacleMonsterData = null;
         var _loc5_:Array = null;
         if(!m_monList[param1])
         {
            _loc3_ = Global.g_ResourcesManager.getResXMLObject("propObstacleMonster");
            _loc4_ = _loc3_[param1];
            if(_loc4_)
            {
               _loc2_ = new ObstacleMonsterData();
               _loc2_.id = _loc4_.Id;
               _loc2_.classId = _loc4_.MonId;
               _loc2_.dir = _loc4_.Dir;
               _loc2_.effect = StringUtil.extractStringToIntArray(_loc4_.Effect);
               _loc2_.speed = _loc4_.Speed;
               _loc5_ = StringUtil.extractStringToIntArray(_loc4_.Position);
               _loc2_.originX = _loc5_[0];
               _loc2_.originY = _loc5_[1];
               _loc2_.originH = _loc5_[2];
               m_monList[param1] = _loc2_;
               return _loc2_;
            }
            return null;
         }
         return m_monList[param1];
      }
      
      private function initCreator() : void
      {
         m_monCreator = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propObstacleCreator");
         for each(var _loc2_:Object in _loc1_)
         {
            if(!(_loc2_ is String))
            {
               m_monCreator[int(_loc2_.Id)] = StringUtil.extractStringToArrayInArray(_loc2_.MonList);
            }
         }
      }
      
      public function getMonList(param1:int) : Array
      {
         return m_monCreator[param1];
      }
   }
}

