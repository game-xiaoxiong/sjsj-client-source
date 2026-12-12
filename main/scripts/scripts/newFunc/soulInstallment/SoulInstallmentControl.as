package newFunc.soulInstallment
{
   import cfg.Global;
   import data.propData.PropBaseData;
   
   public class SoulInstallmentControl
   {
      
      private static var m_instance:SoulInstallmentControl;
      
      public static var m_soulId:int = 1;
      
      private var m_panel:SoulInstallmentPanel;
      
      public var nowData:Array;
      
      public var m_prop:PropBaseData;
      
      public var upQualityData:Array;
      
      private var m_subPanel:SoulInstallmentSubPanel;
      
      private var m_normalPanel:SoulInstallmentNormalPanel;
      
      public var nowNormalData:Array;
      
      private var InfoList:Object;
      
      public function SoulInstallmentControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         initCFG();
      }
      
      public static function getInstance() : SoulInstallmentControl
      {
         if(!m_instance)
         {
            m_instance = new SoulInstallmentControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new SoulInstallmentPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         SoulInstallmentSend.requestSoulStagePayData();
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
      
      public function openSubPanel() : void
      {
         if(!m_subPanel)
         {
            m_subPanel = new SoulInstallmentSubPanel();
         }
         if(!m_subPanel.isPopUp)
         {
            m_subPanel.show();
         }
      }
      
      public function updateSubPanel() : void
      {
         if(m_subPanel)
         {
            m_subPanel.update();
         }
      }
      
      public function closeSubPanel() : void
      {
         if(m_subPanel && m_subPanel.isPopUp)
         {
            m_subPanel.hide();
         }
      }
      
      public function openNormalPanel() : void
      {
         if(!m_normalPanel)
         {
            m_normalPanel = new SoulInstallmentNormalPanel();
         }
         if(!m_normalPanel.isPopUp)
         {
            m_normalPanel.show();
         }
         SoulInstallmentSend.requestSoulStagePayNormalData();
      }
      
      public function updateNormal() : void
      {
         if(m_normalPanel)
         {
            m_normalPanel.update();
         }
      }
      
      public function closeNormalPanel() : void
      {
         if(m_normalPanel && m_normalPanel.isPopUp)
         {
            m_normalPanel.hide();
         }
      }
      
      private function initCFG() : void
      {
         InfoList = Global.g_ResourcesManager.getResXMLObject("propSoulStagePay");
      }
      
      public function getCFGById(param1:int) : Object
      {
         var _loc2_:Object = null;
         for each(_loc2_ in InfoList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               if(param1 == int(_loc2_["Id"]))
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getCFGBySoulId(param1:int) : Object
      {
         var _loc2_:Object = null;
         for each(_loc2_ in InfoList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               if(param1 == int(_loc2_["SoulId"]))
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getQuailtyByCostAndMonth(param1:int, param2:int, param3:int) : int
      {
         var _loc4_:Object = getCFGBySoulId(param1);
         if(param2 == int(_loc4_["Month1"]) && param3 == int(_loc4_["OnceCost21"]))
         {
            return 4;
         }
         if(param2 == int(_loc4_["Month2"]) && param3 == int(_loc4_["OnceCost22"]))
         {
            return 4;
         }
         return 3;
      }
   }
}

