package func.soulStarSplendor
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import utils.StringUtil;
   
   public class SoulStarSplendorControl
   {
      
      private static var m_instance:SoulStarSplendorControl;
      
      private static const NORMAL_ITEM:int = 521001;
      
      private static const NORMAL_ITEM_EXCHANGE:int = 2;
      
      private static const NORMAL_ITEM_PROTECT:int = 15;
      
      public var lotteryList:Array = [];
      
      public var lotteryItem:PropBaseData;
      
      private var m_starLotteryCount:int;
      
      private var m_starLotteryProtect:int;
      
      public var delayUpdate:Boolean;
      
      public var openFrom:int = 0;
      
      private var m_panel:SoulStarSplendorPanel;
      
      public var _isShow:Boolean = true;
      
      private var m_lotteryConfList:Array;
      
      private var m_lotteryRewardList:Array;
      
      private var m_exchangePanel:SoulStarSplendorExchangePanel;
      
      public function SoulStarSplendorControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initLotteryCFG();
      }
      
      public static function getInstance() : SoulStarSplendorControl
      {
         if(!m_instance)
         {
            m_instance = new SoulStarSplendorControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new SoulStarSplendorPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         SoulStarSplendorSend.requestSoulStarSplendorData();
         SoulStarSplendorSend.requestSoulStarSplendorBagData();
         delayUpdate = false;
         m_panel.updateBackPack();
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function updateBackPack() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            if(!delayUpdate)
            {
               m_panel.updateBackPack();
            }
         }
      }
      
      public function updateLotteryData() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateLotteryResult();
         }
      }
      
      public function updateLotteryLeftCount() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateLotteryLeftCount();
         }
      }
      
      public function updateBtnStatus() : void
      {
         m_panel.updateBtnStatus();
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function isRemove(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_lotteryRewardList.length - 1)
         {
            if(int(m_lotteryRewardList[_loc2_ + 1][0]) == param1)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function initLotteryCFG() : void
      {
         var _loc2_:Object = null;
         var _loc7_:Array = null;
         var _loc3_:Array = null;
         var _loc1_:PropBaseData = null;
         var _loc4_:* = null;
         var _loc5_:int = 0;
         var _loc6_:Object = Global.g_ResourcesManager.getResXMLObject("propSoulCastingLottery");
         if(!_loc6_)
         {
            throw new Error("propSoulCastingLottery 配置不存在");
         }
         m_lotteryConfList = [];
         m_lotteryRewardList = [];
         for each(_loc2_ in _loc6_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = StringUtil.extractStringToArray(_loc2_["rewardList"],";");
               _loc7_ = StringUtil.extractStringToIntArray(_loc3_[0]);
               _loc1_ = GameData.g_propList.getProp(_loc7_[0]);
               if(_loc1_)
               {
                  _loc1_.curHeapNum = _loc7_[1];
               }
               _loc2_["itemData"] = _loc1_;
               _loc5_ = int(_loc2_["id"]);
               m_lotteryConfList[_loc5_ - 1] = _loc2_;
               m_lotteryRewardList[_loc5_] = _loc7_;
            }
         }
      }
      
      public function getLotteryById(param1:int) : PropBaseData
      {
         return m_lotteryRewardList[param1 + 1];
      }
      
      public function getlotteryConfList() : Array
      {
         return m_lotteryConfList;
      }
      
      public function get starLotteryCount() : int
      {
         return m_starLotteryCount;
      }
      
      public function set starLotteryCount(param1:int) : void
      {
         m_starLotteryCount = param1;
      }
      
      public function get starLotteryProtect() : int
      {
         return m_starLotteryProtect;
      }
      
      public function set starLotteryProtect(param1:int) : void
      {
         m_starLotteryProtect = param1;
      }
      
      public function setSoulStarSplendorData(param1:int, param2:int) : void
      {
         m_starLotteryCount = param1;
         m_starLotteryProtect = param2;
      }
      
      public function get soulStarSplendorNormalItem() : int
      {
         return 521001;
      }
      
      public function get soulStarSplendorNormalItemExchange() : int
      {
         return 2;
      }
      
      public function get soulStarSplendorNormalItemProtect() : int
      {
         return 15;
      }
      
      public function openExchangePanel(param1:PropBaseData) : void
      {
         if(!m_exchangePanel)
         {
            m_exchangePanel = new SoulStarSplendorExchangePanel();
         }
         m_exchangePanel.setData(param1);
         if(!m_exchangePanel.isPopUp)
         {
            m_exchangePanel.show();
         }
         m_exchangePanel.refresh();
      }
      
      public function closeExchangePanel() : void
      {
         if(this.m_exchangePanel && this.m_exchangePanel.isPopUp)
         {
            this.m_exchangePanel.hide();
         }
      }
   }
}

