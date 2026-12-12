package newFunc.deityWeaponLottery
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import utils.StringUtil;
   
   public class DeityWeaponLotteryControl
   {
      
      private static var m_instance:DeityWeaponLotteryControl;
      
      private var m_panel:DeityWeaponLotteryPanel;
      
      private var m_selectPanel:DeityWeaponLotterySelectPanel;
      
      private var m_exchPanel:DeityWeaponLotteryExchPanel;
      
      public var m_buyCut:int;
      
      public var m_totalEnergy:int;
      
      public var m_energy:int;
      
      public var m_luckValue:int;
      
      public var m_bigReward:int;
      
      public var m_exchNum:int;
      
      public var m_resArr:Array;
      
      private var dataList:Object;
      
      private var g_exchangeArr:Array;
      
      public function DeityWeaponLotteryControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         initCFG();
         initExchCFG();
      }
      
      public static function getInstance() : DeityWeaponLotteryControl
      {
         if(!m_instance)
         {
            m_instance = new DeityWeaponLotteryControl();
         }
         return m_instance;
      }
      
      public function requestData() : void
      {
         DeityWeaponLotterySend.requestDeityWeaponLotteryData();
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new DeityWeaponLotteryPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
            DeityWeaponLotterySend.requestDeityWeaponLotteryData();
         }
      }
      
      public function updatePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.update();
         }
         if(m_exchPanel && m_exchPanel.isPopUp)
         {
            m_exchPanel.update();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function openSelectPanel() : void
      {
         if(!m_selectPanel)
         {
            m_selectPanel = new DeityWeaponLotterySelectPanel();
         }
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
      
      public function openExchPanel() : void
      {
         if(!m_exchPanel)
         {
            m_exchPanel = new DeityWeaponLotteryExchPanel();
         }
         if(!m_exchPanel.isPopUp)
         {
            m_exchPanel.show();
         }
         if(m_exchPanel.isPopUp)
         {
            m_exchPanel.update();
         }
      }
      
      public function updateExchPanel() : void
      {
         if(m_exchPanel && m_exchPanel.isPopUp)
         {
            m_exchPanel.update();
         }
      }
      
      public function closeExchPanel() : void
      {
         if(m_exchPanel && m_exchPanel.isPopUp)
         {
            m_exchPanel.hide();
         }
      }
      
      public function getExchangeTimes(param1:int) : int
      {
         if(m_resArr)
         {
            return m_resArr[param1];
         }
         return 0;
      }
      
      private function initCFG() : void
      {
         dataList = Global.g_ResourcesManager.getResXMLObject("propDeityWeaponLottery");
      }
      
      public function getSelectArray() : Array
      {
         var _loc1_:Object = null;
         for each(_loc1_ in dataList)
         {
            if(_loc1_ && !(_loc1_ is String))
            {
               if(_loc1_["BigReward"])
               {
                  return StringUtil.extractStringToNumberInArray(_loc1_["BigReward"]);
               }
            }
         }
         return null;
      }
      
      public function getPropArray(param1:int) : Array
      {
         var _loc2_:Object = null;
         var _loc3_:Array = [];
         for each(_loc2_ in dataList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               if(_loc2_["Type"] == param1)
               {
                  if(_loc2_["RewardList"])
                  {
                     _loc3_.push(StringUtil.extractStringToNumberArray(_loc2_["RewardList"]));
                  }
               }
            }
         }
         return _loc3_;
      }
      
      public function getRatio(param1:int) : Array
      {
         var _loc2_:Object = null;
         var _loc3_:Array = [];
         for each(_loc2_ in dataList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               if(_loc2_["Type"] == param1)
               {
                  if(_loc2_["Ratio"])
                  {
                     _loc3_.push(StringUtil.extractStringToNumberArray(_loc2_["Ratio"]));
                  }
               }
            }
         }
         return _loc3_;
      }
      
      public function getPropId(param1:int) : PropBaseData
      {
         var _loc2_:Object = null;
         var _loc3_:PropBaseData = null;
         _loc3_ = null;
         var _loc4_:Array = [];
         for each(_loc2_ in dataList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               if(_loc2_["Id"] == param1)
               {
                  if(_loc2_["RewardList"])
                  {
                     _loc4_ = StringUtil.extractStringToNumberArray(_loc2_["RewardList"]);
                     _loc3_ = GameData.g_propList.getProp(_loc4_[0]);
                     _loc3_.curHeapNum = _loc4_[1];
                     return _loc3_;
                  }
                  if(_loc2_["IsBigReward"] == 1)
                  {
                     _loc3_ = GameData.g_propList.getProp(m_bigReward);
                     _loc3_.quality = 4;
                     return _loc3_;
                  }
               }
            }
         }
         return undefined;
      }
      
      private function initExchCFG() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propDeityWeaponExchange");
         g_exchangeArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_exchangeArr.push(_loc2_);
            }
         }
      }
      
      public function getExchangeDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_exchangeArr)
         {
            initExchCFG();
         }
         for each(var _loc2_:Object in g_exchangeArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["ExchID"]);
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
            initExchCFG();
         }
         return g_exchangeArr.length;
      }
   }
}

