package ui.soul.soulInfo
{
   import cfg.Global;
   
   public class SoulShopControl
   {
      
      private static var m_instance:SoulShopControl;
      
      private var m_panel:SoulShopPanel;
      
      public var exchangeData:Array;
      
      public var expData:Array;
      
      public function SoulShopControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         initCFG();
         initEXP();
      }
      
      public static function getInstance() : SoulShopControl
      {
         if(!m_instance)
         {
            m_instance = new SoulShopControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new SoulShopPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         this.update();
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      private function initCFG() : void
      {
         var _loc2_:Object = null;
         this.exchangeData = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propExtendAbilityExchange");
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               this.exchangeData.push(_loc2_);
            }
         }
      }
      
      public function sortExchangeData() : void
      {
         this.exchangeData.sort(sortED);
      }
      
      private function sortED(param1:Object, param2:Object) : int
      {
         return int(param2["Sort"]) - int(param1["Sort"]);
      }
      
      private function initEXP() : void
      {
         var _loc2_:Object = null;
         this.expData = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propExtendAbilityLevel");
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               this.expData.push(_loc2_);
            }
         }
      }
      
      public function getImproveQualityExp(param1:int) : int
      {
         var _loc3_:Object = null;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propExtendAbilityLevel");
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               if(int(param1 + 1) == int(_loc3_["Id"]))
               {
                  return _loc3_["CostNum"];
               }
            }
         }
         return null;
      }
      
      public function getImproveQualityRate(param1:int) : String
      {
         var _loc3_:Object = null;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propExtendAbilityLevel");
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               if(param1 == int(_loc3_["Id"]))
               {
                  return _loc3_["Rate"];
               }
            }
         }
         return null;
      }
   }
}

