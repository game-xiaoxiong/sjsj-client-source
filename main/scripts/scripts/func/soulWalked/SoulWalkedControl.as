package func.soulWalked
{
   import cfg.Global;
   import func.specialReward.SpecialRewardControl;
   import net.protocol.soulWalked.Send;
   import utils.StringUtil;
   
   public class SoulWalkedControl
   {
      
      private static var g_instance:SoulWalkedControl;
      
      public var soulWalkedList:Array = [new WalkedData(1),new WalkedData(2),new WalkedData(3)];
      
      public var walkedExchangeList:Array = [];
      
      private var m_data:WalkedData;
      
      public var showIcon:Boolean;
      
      public var planId:int;
      
      public var soulList:Array = [];
      
      private var m_selectPanel:SoulWalkedSelectPanel;
      
      private var m_walkedPanel:SoulWalkedPanel;
      
      public function SoulWalkedControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initSoulPlanCFG();
         initWalkedExchangeCFG();
         m_walkedPanel = new SoulWalkedPanel();
      }
      
      public static function getInstance() : SoulWalkedControl
      {
         if(!g_instance)
         {
            g_instance = new SoulWalkedControl();
         }
         return g_instance;
      }
      
      private function initSoulPlanCFG() : void
      {
         var _loc2_:Object = null;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propRecommendPlan");
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               soulList[int(_loc2_["Id"])] = StringUtil.extractStringToArray(_loc2_["PlanSoul"],";");
            }
         }
      }
      
      public function updateWalkedExchangeCFG(param1:int) : void
      {
         this.planId = param1;
         initWalkedExchangeCFG();
      }
      
      private function initWalkedExchangeCFG() : void
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         walkedExchangeList[1] = [];
         walkedExchangeList[2] = [];
         walkedExchangeList[3] = [];
         if(this.planId > 0)
         {
            _loc1_ = Global.g_ResourcesManager.getResXMLObject("propRecommendPlanExchange");
            for each(_loc2_ in _loc1_)
            {
               if(_loc2_ && !(_loc2_ is String))
               {
                  _loc3_ = int(_loc2_["MainType"]);
                  if(walkedExchangeList[_loc3_])
                  {
                     if(int(_loc2_["PlanId"]) == this.planId)
                     {
                        walkedExchangeList[_loc3_].push(_loc2_);
                     }
                  }
               }
            }
         }
      }
      
      public function checkShowReset() : Boolean
      {
         return this.planId != soulList.length - 1;
      }
      
      public function openPlan() : void
      {
         if(SoulWalkedControl.getInstance().checkActiveSoulWalked(1))
         {
            SoulWalkedControl.getInstance().openWalkedPanel();
         }
         else
         {
            SoulWalkedControl.getInstance().openSelectPanel();
         }
      }
      
      public function openSelectPanel(param1:int = 1) : void
      {
         if(!m_selectPanel)
         {
            m_selectPanel = new SoulWalkedSelectPanel();
         }
         m_selectPanel.activeIndex = param1;
         if(!m_selectPanel.isPopUp)
         {
            m_selectPanel.show();
         }
      }
      
      public function closeSelectPanel() : void
      {
         if(m_selectPanel && m_selectPanel.isPopUp)
         {
            m_selectPanel.hide();
         }
      }
      
      public function initWalkedPanel() : void
      {
         if(m_selectPanel)
         {
            m_selectPanel.activeIndex = 1;
         }
         m_walkedPanel.main = 1;
      }
      
      public function openWalkedPanel() : void
      {
         if(!m_walkedPanel)
         {
            m_walkedPanel = new SoulWalkedPanel();
         }
         if(!m_walkedPanel.isPopUp)
         {
            m_walkedPanel.show();
         }
         Send.sendSoulWalkedInfo();
      }
      
      public function closeWalkedPanel() : void
      {
         if(m_walkedPanel && m_walkedPanel.isPopUp)
         {
            m_walkedPanel.hide();
         }
      }
      
      public function updateWalkedPanel() : void
      {
         if(checkOpenWalkedPanel())
         {
            m_walkedPanel.Update();
         }
      }
      
      public function updateWalkedChannelData() : void
      {
         if(checkOpenWalkedPanel())
         {
            m_walkedPanel.updateChannelData();
         }
      }
      
      public function updateReadRedot() : void
      {
         var _loc1_:WalkedData = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(!this.checkActiveSoulWalked(1) && this.showIcon)
         {
            _loc2_ = 1;
         }
         _loc3_ = 0;
         while(_loc3_ < this.soulWalkedList.length)
         {
            _loc1_ = this.soulWalkedList[_loc3_];
            if(_loc1_.isActive && _loc1_.itemNum > 0)
            {
               _loc2_ += _loc1_.getRewardRedCount();
            }
            _loc3_++;
         }
         SpecialRewardControl.getInstance().updateCount(40,_loc2_);
      }
      
      public function checkShowResetTips() : Boolean
      {
         var _loc1_:WalkedData = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this.soulWalkedList.length)
         {
            _loc1_ = this.soulWalkedList[_loc3_];
            if(_loc1_.checkRewadNotAllGet())
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function checkOpenWalkedPanel() : Boolean
      {
         if(m_walkedPanel && m_walkedPanel.isPopUp)
         {
            return true;
         }
         return false;
      }
      
      public function getWalkedList(param1:int, param2:int) : Array
      {
         var _loc5_:Object = null;
         var _loc7_:int = 0;
         var _loc4_:String = null;
         var _loc6_:Array = null;
         var _loc8_:Array = [];
         var _loc3_:Array = walkedExchangeList[param1];
         m_data = this.getWalkedData(param1);
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc7_];
            if(_loc5_ && int(_loc5_["SubType"]) == param2)
            {
               _loc4_ = _loc5_["Condition"];
               _loc6_ = _loc4_.split(",");
               if(_loc6_ && _loc6_.length > 0)
               {
                  if(_loc6_[0] == 1)
                  {
                     if(_loc6_[1] == m_data.soulNation)
                     {
                        _loc8_.push(_loc5_);
                     }
                  }
                  else if(_loc6_[0] == 2)
                  {
                     if(_loc6_[1] == m_data.soulId)
                     {
                        _loc8_.push(_loc5_);
                     }
                  }
                  else
                  {
                     _loc8_.push(_loc5_);
                  }
               }
               else
               {
                  _loc8_.push(_loc5_);
               }
            }
            _loc7_++;
         }
         _loc8_.sort(compare);
         return _loc8_;
      }
      
      private function compare(param1:Object, param2:Object) : int
      {
         var _loc4_:int = m_data.checkRewardStatus(param1);
         var _loc3_:int = m_data.checkRewardStatus(param2);
         if(_loc4_ == _loc3_)
         {
            return int(param1["ExchangeId"]) - int(param2["ExchangeId"]);
         }
         return _loc3_ - _loc4_;
      }
      
      public function checkActiveSoulWalked(param1:int = 1) : Boolean
      {
         return (soulWalkedList[param1 - 1] as WalkedData).isActive;
      }
      
      public function checkChannelOpen(param1:int, param2:int) : Boolean
      {
         return (soulWalkedList[param1 - 1] as WalkedData).openDay >= param2 || param1 > 1 && param2 == 7;
      }
      
      public function getWalkedData(param1:int) : WalkedData
      {
         return soulWalkedList[param1 - 1];
      }
      
      public function updateActiveData(param1:int) : void
      {
         if(m_walkedPanel && m_walkedPanel.isPopUp)
         {
            m_walkedPanel.updateAfterActive(param1);
         }
      }
   }
}

