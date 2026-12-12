package newFunc.beastWordMap
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import newFunc.beastWordMap.normalActivity.BeastNormalActivityPanel;
   import ui.adventure.AdventureMapContorl;
   import utils.StringUtil;
   
   public class BeastWorldControl
   {
      
      private static var m_instance:BeastWorldControl;
      
      public var isRequest:int;
      
      public var beastSpeedRankList:Array = [];
      
      private var m_speedRankPanel:BeastSpeedRankPanel;
      
      private var m_panel:BeastWorldMapPanel;
      
      public var m_tipPanel:BeastTipPanel;
      
      public var tipPanelPage:int = 1;
      
      private var m_actPanel:BeastNormalActivityPanel;
      
      private var m_actPassPanel:BeastActivityPassPanel;
      
      private var taskCfgList:Object;
      
      private var rankCfgList:Object;
      
      private var g_exchangeArr:Array;
      
      public var m_score:int;
      
      public var m_propNum:int;
      
      public var m_rankArr:Array;
      
      public var m_taskArr:Array = [];
      
      private var m_exchangeArr:Array;
      
      public function BeastWorldControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         initTaskCFG();
         initRankCFG();
         initExchCFG();
         Global.g_LocalEvents.addEventListener("ADVENTURE_BEAST",onTargetChange);
      }
      
      public static function getInstance() : BeastWorldControl
      {
         if(!m_instance)
         {
            m_instance = new BeastWorldControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new BeastWorldMapPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
            if(isRequest == 0)
            {
               BeastWorldSend.requestBeastGiveData();
            }
         }
      }
      
      public function updateBeastWorldPanel() : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.update();
         }
      }
      
      public function openBeastTip() : void
      {
         if(!m_tipPanel)
         {
            m_tipPanel = new BeastTipPanel();
         }
         m_tipPanel.visible = true;
         Global.g_SceneManager.addChildToScene(m_tipPanel,7);
         m_tipPanel.parent.setChildIndex(m_tipPanel,0);
      }
      
      public function opentipPage() : void
      {
         if(m_tipPanel)
         {
            m_tipPanel.update();
         }
      }
      
      public function closeTip() : void
      {
         if(m_tipPanel)
         {
            m_tipPanel.visible = false;
         }
      }
      
      private function onTargetChange(param1:GameEvent) : void
      {
         AdventureMapContorl.getInstance().closePanel();
         openPanel();
      }
      
      public function openSpeedRankPanel() : void
      {
         if(m_speedRankPanel == null)
         {
            m_speedRankPanel = new BeastSpeedRankPanel();
         }
         if(!m_speedRankPanel.isPopUp)
         {
            m_speedRankPanel.show();
            m_speedRankPanel.move(72,25);
         }
         m_speedRankPanel.switchRank(1);
      }
      
      public function updateSpeedList() : void
      {
         if(m_speedRankPanel && m_speedRankPanel.isPopUp)
         {
            m_speedRankPanel.refresh();
         }
      }
      
      public function openActPassPanel() : void
      {
         if(!m_actPassPanel)
         {
            m_actPassPanel = new BeastActivityPassPanel();
         }
         if(!m_actPassPanel.isPopUp)
         {
            m_actPassPanel.show();
         }
      }
      
      public function openActivityPanel() : void
      {
         if(!m_actPanel)
         {
            m_actPanel = new BeastNormalActivityPanel();
         }
         if(!m_actPanel.isPopUp)
         {
            m_actPanel.show();
            BeastWorldSend.requestBeastRankList();
            BeastWorldSend.requestBeastRankData();
         }
      }
      
      public function updateActivityPanel() : void
      {
         if(m_actPanel && m_actPanel.isPopUp)
         {
            m_actPanel.update();
         }
      }
      
      public function closeActivityPanel() : void
      {
         if(m_actPanel && m_actPanel.isPopUp)
         {
            m_actPanel.hide();
         }
      }
      
      private function initTaskCFG() : void
      {
         taskCfgList = Global.g_ResourcesManager.getResXMLObject("propBeastActTask");
      }
      
      private function initRankCFG() : void
      {
         rankCfgList = Global.g_ResourcesManager.getResXMLObject("propBeastActRank");
      }
      
      private function initExchCFG() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propBeastActExchange");
         g_exchangeArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_exchangeArr.push(_loc2_);
            }
         }
      }
      
      public function getRandCFG(param1:int) : PropBaseData
      {
         var _loc2_:Object = null;
         var _loc5_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:PropBaseData = null;
         for each(_loc2_ in rankCfgList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc5_ = StringUtil.extractStringToNumberArray(_loc2_["Rank"]);
               if(param1 >= _loc5_[0] && param1 <= _loc5_[1])
               {
                  _loc3_ = StringUtil.extractStringToNumberArray(_loc2_["RewardList"]);
                  _loc4_ = GameData.g_propList.getProp(_loc3_[0]);
                  _loc4_.curHeapNum = _loc3_[1];
                  if(_loc3_[2])
                  {
                     _loc4_.quality = _loc3_[2];
                  }
                  return _loc4_;
               }
            }
         }
         return null;
      }
      
      public function getTaskCFG(param1:int) : Object
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         for each(_loc2_ in taskCfgList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["SN"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getExchangeDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_exchangeArr)
         {
            initConfig();
         }
         for each(var _loc2_:Object in g_exchangeArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["ExchId"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getExchangeDataLength() : int
      {
         if(!g_exchangeArr)
         {
            initConfig();
         }
         return g_exchangeArr.length;
      }
      
      public function receiveAllData(param1:Array, param2:Array) : void
      {
         m_taskArr = param1;
         m_exchangeArr = param2;
      }
      
      public function getExchangeTimes(param1:int) : int
      {
         if(m_exchangeArr)
         {
            return m_exchangeArr[param1];
         }
         return 0;
      }
   }
}

