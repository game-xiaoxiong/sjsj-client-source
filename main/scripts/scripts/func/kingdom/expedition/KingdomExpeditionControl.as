package func.kingdom.expedition
{
   import cfg.Global;
   import data.propData.PropBaseData;
   import utils.CommonUtils;
   
   public class KingdomExpeditionControl
   {
      
      private static var g_instance:KingdomExpeditionControl;
      
      public static var elite_mode_cost:int;
      
      public static var general_mode_cost:int;
      
      private var m_expeditionPanel:ExpeditionPanel;
      
      public function KingdomExpeditionControl()
      {
         super();
         initData();
      }
      
      public static function getInstance() : KingdomExpeditionControl
      {
         if(!g_instance)
         {
            g_instance = new KingdomExpeditionControl();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         var _loc3_:Array = null;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propUnifyExped");
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ is String)
            {
               continue;
            }
            _loc3_ = CommonUtils.readRewardArrFromXML(_loc2_["ResConsume"]);
            switch(int(_loc2_["ExpedId"]) - 1)
            {
               case 0:
                  general_mode_cost = (_loc3_[0] as PropBaseData).curHeapNum;
                  break;
               case 1:
                  elite_mode_cost = (_loc3_[0] as PropBaseData).curHeapNum;
            }
         }
      }
      
      public function openExpeditionPanel() : void
      {
         if(!m_expeditionPanel)
         {
            m_expeditionPanel = new ExpeditionPanel();
         }
         if(!m_expeditionPanel.isPopUp)
         {
            m_expeditionPanel.show();
         }
      }
      
      public function closeExpeditionPanel() : void
      {
         if(m_expeditionPanel && m_expeditionPanel.isPopUp)
         {
            m_expeditionPanel.hide();
         }
      }
      
      public function refreshExpeditionPanel() : void
      {
         if(m_expeditionPanel && (m_expeditionPanel.isPopUp || !m_expeditionPanel.visible))
         {
            m_expeditionPanel.refresh();
         }
      }
   }
}

