package func.unifyWorld
{
   import cfg.Global;
   
   public class DistributeArmyModule
   {
      
      private static var m_instance:DistributeArmyModule;
      
      private var m_distributeArmyData:DistributeArmyData;
      
      private var m_distributeArmyPanel:DistributeArmyPanel;
      
      private var m_armyArr:Array;
      
      public function DistributeArmyModule()
      {
         super();
         if(m_instance)
         {
            throw Error("单例！");
         }
         this.m_distributeArmyData = new DistributeArmyData();
         this.m_distributeArmyData.protcolLockNum = 3;
         this.initArmyArr();
      }
      
      public static function getInstance() : DistributeArmyModule
      {
         if(!m_instance)
         {
            m_instance = new DistributeArmyModule();
         }
         return m_instance;
      }
      
      public function get distributeArmyData() : DistributeArmyData
      {
         return m_distributeArmyData;
      }
      
      public function set distributeArmyData(param1:DistributeArmyData) : void
      {
         m_distributeArmyData = param1;
      }
      
      public function openDistributeArmyPanel() : void
      {
         if(!m_distributeArmyPanel)
         {
            this.m_distributeArmyPanel = new DistributeArmyPanel();
         }
         this.m_distributeArmyPanel.show();
      }
      
      public function initArmyArr() : void
      {
         var _loc3_:ArmyAttribute = null;
         var _loc1_:Object = null;
         if(m_armyArr)
         {
            return;
         }
         m_armyArr = [];
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propUnifyWorldDistributeArmy");
         for each(_loc1_ in _loc2_)
         {
            if(_loc1_ && !(_loc1_ is String))
            {
               _loc3_ = new ArmyAttribute(_loc1_);
               m_armyArr[_loc3_.id] = _loc3_;
            }
         }
      }
      
      public function getArmyAttributeDataById(param1:int) : ArmyAttribute
      {
         var _loc3_:Object = null;
         var _loc2_:ArmyAttribute = null;
         if(!m_armyArr[param1])
         {
            _loc3_ = m_armyArr[param1];
            if(_loc3_)
            {
               _loc2_ = new ArmyAttribute(_loc3_);
               m_armyArr[param1] = _loc2_;
            }
         }
         return m_armyArr[param1];
      }
      
      public function update() : void
      {
         this.m_distributeArmyPanel.updateLabels();
      }
   }
}

