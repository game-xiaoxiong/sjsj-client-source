package func.dongzhuoExchange
{
   import cfg.Global;
   import data.GameData;
   import data.PackRewardConfigData;
   import data.PackRewardConfigDataItem;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import func.dongzhuoExchange.data.DongzhuoExchangeData;
   import func.dongzhuoExchange.panel.DongzhuoExchangePanel;
   import func.dongzhuoExchange.protocal.DongzhuoSend;
   import ui.PopUpControl;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   
   public class DongzhuoExchangeControl
   {
      
      private static var g_instance:DongzhuoExchangeControl;
      
      public var m_resArr:Array;
      
      private var m_exchangeArr:Array;
      
      private var m_exchangeId:int;
      
      private var m_alert:Boolean;
      
      private var m_mixNum:int;
      
      private var m_exchangePanel:DongzhuoExchangePanel;
      
      private var m_exchangePanelGP:DongzhuoExchangePanel;
      
      public function DongzhuoExchangeControl()
      {
         super();
         initData();
      }
      
      public static function getInstance() : DongzhuoExchangeControl
      {
         if(!g_instance)
         {
            g_instance = new DongzhuoExchangeControl();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         Global.g_LocalEvents.addEventListener("updatePackNum",onItemNumChanged);
      }
      
      private function onItemNumChanged(param1:LocalEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         if(_loc2_ == 22003 || _loc2_ == 22004)
         {
            this.checkSpecial();
         }
      }
      
      public function receiveExchangeData(param1:Array, param2:Array) : void
      {
         m_resArr = param1;
         m_exchangeArr = param2;
         this.checkSpecial();
         this.updateExchangePanel();
      }
      
      private function checkSpecial() : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Boolean = false;
         var _loc1_:DongzhuoExchangeData = null;
         var _loc6_:int = DongzhuoExchangeData.getExchangeDataLength();
         _loc4_ = 0;
         while(_loc4_ < _loc6_)
         {
            _loc5_ = true;
            _loc1_ = DongzhuoExchangeData.getExchangeDataByIndex(_loc4_);
            for each(var _loc3_:Array in _loc1_.costArr)
            {
               if(getResNum(_loc3_[0]) < int(_loc3_[1]))
               {
                  _loc5_ = false;
               }
            }
            if(_loc5_)
            {
               _loc2_++;
            }
            _loc4_++;
         }
      }
      
      public function getResNum(param1:int) : int
      {
         if(!m_resArr)
         {
            return 0;
         }
         if(m_resArr[param1])
         {
            return m_resArr[param1];
         }
         return GameData.g_goodsList.getCountByItemId(param1);
      }
      
      public function getExchangeTimes(param1:int) : int
      {
         if(m_exchangeArr)
         {
            return m_exchangeArr[param1];
         }
         return 0;
      }
      
      public function requestExchange(param1:DongzhuoExchangeData, param2:int) : void
      {
         if(param1.limit > 0 && getExchangeTimes(param1.exchangeId) >= param1.limit)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("兑换次数已达上限");
            return;
         }
         var _loc4_:PackRewardConfigDataItem = PackRewardConfigData.getInstance().getItem(param1.rewardId);
         if(!CommonUtils.checkBagEnoughWithPropVec(_loc4_.rawList))
         {
            return;
         }
         var _loc3_:PropBaseData = GameData.g_propList.getProp(param1.costArr[0][0]);
         m_exchangeId = param1.exchangeId;
         m_mixNum = param2;
         if(_loc4_.rawList.length > 0)
         {
            confirmRequestExchange();
         }
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         m_alert = param1;
      }
      
      private function confirmRequestExchange() : void
      {
         DongzhuoSend.requestExchange(m_exchangeId,m_mixNum);
      }
      
      public function updateExchangeData() : void
      {
         if(m_exchangePanel && m_exchangePanel.isPopUp)
         {
            m_exchangePanel.updateData();
         }
      }
      
      public function openExchangePanel() : void
      {
         if(!m_exchangePanel)
         {
            m_exchangePanel = new DongzhuoExchangePanel();
            m_exchangePanel.x = 140;
            m_exchangePanel.y = 15;
         }
         if(!m_exchangePanel.isPopUp)
         {
            m_exchangePanel.show();
         }
         else
         {
            PopUpControl.switchToTop(m_exchangePanel);
         }
      }
      
      public function updateExchangePanel() : void
      {
         if(m_exchangePanelGP)
         {
            m_exchangePanelGP.readyToUpdateWhenMainData();
         }
      }
      
      public function initPanel(param1:MovieClip) : void
      {
         if(!m_exchangePanelGP)
         {
            m_exchangePanelGP = new DongzhuoExchangePanel(param1);
         }
      }
      
      public function forceToUpdate() : void
      {
         if(m_exchangePanel)
         {
            m_exchangePanel.forceToUpdate();
         }
      }
      
      public function setPanelPopup(param1:Boolean) : void
      {
         if(m_exchangePanelGP)
         {
            m_exchangePanelGP.isPopUp = param1;
         }
      }
   }
}

