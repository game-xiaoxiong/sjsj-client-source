package newFunc.signalCharge
{
   import cfg.Global;
   import func.specialReward.SpecialRewardControl;
   import ui.topButton.TopButtonControl;
   
   public class signalChargeControl
   {
      
      private static var m_instance:signalChargeControl;
      
      private var m_panel:SignalChargePanel;
      
      private var effect:Boolean = true;
      
      private var m_tipPanel:signalChargeTips;
      
      public var m_rewardArr:Array = [];
      
      private var rewardCFGList:Object;
      
      public function signalChargeControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initCFG();
      }
      
      public static function getInstance() : signalChargeControl
      {
         if(!m_instance)
         {
            m_instance = new signalChargeControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new SignalChargePanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         effect = false;
         signalChargeSend.requestAllData();
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function openTips() : void
      {
         if(!m_tipPanel)
         {
            m_tipPanel = new signalChargeTips();
         }
         if(!m_tipPanel.isPopUp)
         {
            m_tipPanel.show();
         }
      }
      
      public function updateSignalChargeRedPoint() : void
      {
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < 6)
         {
            _loc2_ = signalChargeControl.getInstance().getRewardCFG(_loc4_ + 1);
            _loc1_ = int(_loc2_["RewardNum"]);
            _loc6_ = int(_loc2_["YuanBao"]);
            _loc5_ = 0;
            while(_loc5_ < m_rewardArr.length)
            {
               if(_loc6_ == m_rewardArr[_loc5_][0] && _loc1_ > m_rewardArr[_loc5_][2])
               {
                  _loc3_ += m_rewardArr[_loc5_][1];
               }
               _loc5_++;
            }
            _loc4_++;
         }
         SpecialRewardControl.getInstance().updateCount(114,_loc3_);
         TopButtonControl.getInstance().showSignalChargeRoundEffect(effect);
      }
      
      private function initCFG() : void
      {
         rewardCFGList = Global.g_ResourcesManager.getResXMLObject("propSignalCharge");
      }
      
      public function getRewardCFG(param1:*) : Object
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         for each(_loc3_ in rewardCFGList)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc2_ = int(_loc3_["Id"]);
               if(_loc2_ == param1)
               {
                  return _loc3_;
               }
            }
         }
         return null;
      }
   }
}

