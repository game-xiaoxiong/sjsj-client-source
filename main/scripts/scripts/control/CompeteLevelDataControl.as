package control
{
   import cfg.Global;
   import data.CompeteLevelData;
   
   public class CompeteLevelDataControl
   {
      
      private static var g_instance:CompeteLevelDataControl;
      
      private var m_dataArr:Array;
      
      public function CompeteLevelDataControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("CompeteLevelDataControl是单例");
         }
         m_dataArr = [];
         init();
      }
      
      public static function getInstance() : CompeteLevelDataControl
      {
         if(!g_instance)
         {
            g_instance = new CompeteLevelDataControl();
         }
         return g_instance;
      }
      
      public function init() : void
      {
         var _loc2_:Object = null;
         var _loc3_:CompeteLevelData = null;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propPKLevel");
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new CompeteLevelData();
               _loc3_.readXml(_loc2_);
               m_dataArr[_loc3_.level] = _loc3_;
            }
         }
      }
      
      public function getLevelExp(param1:int) : int
      {
         if(m_dataArr[param1])
         {
            return (m_dataArr[param1] as CompeteLevelData).exp;
         }
         return 0;
      }
      
      public function getLevelIcon(param1:int) : String
      {
         if(m_dataArr[param1])
         {
            return (m_dataArr[param1] as CompeteLevelData).icon;
         }
         return "";
      }
   }
}

