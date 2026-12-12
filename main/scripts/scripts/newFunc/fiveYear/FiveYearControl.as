package newFunc.fiveYear
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import func.fireWork.FireWorkControl;
   import newFunc.fiveYear.lottery.GalaxyGifyLottery;
   import newFunc.fiveYear.lottery.GalaxyGifyLotteryEight;
   import utils.StringUtil;
   
   public class FiveYearControl
   {
      
      private static var m_instance:FiveYearControl;
      
      private var m_panel:FiveYearPanel;
      
      public var m_redState:int;
      
      public var m_bookNum:int;
      
      public var m_isGetreward:int;
      
      public var m_had1:int;
      
      public var m_had2:int;
      
      public var m_lotteryRewardList:Array = [];
      
      public var m_lotteryGiftList:Array = [];
      
      private var m_lotteryPanelEight:GalaxyGifyLotteryEight;
      
      private var m_lotteryPanel:GalaxyGifyLottery;
      
      private var g_rewardArr:Array;
      
      public function FiveYearControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
      }
      
      public static function getInstance() : FiveYearControl
      {
         if(!m_instance)
         {
            m_instance = new FiveYearControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new FiveYearPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
            FiveYearControl.getInstance().enableBtnQiYuan();
         }
         FiverYearSend.requestAllData(0);
         FiverYearSend.requestLotteryData();
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
         var _loc3_:int = 0;
         var _loc2_:int = 1 - this.m_redState;
         var _loc1_:int = this.ifGetGift();
         _loc3_ = _loc2_ + _loc1_;
         FireWorkControl.getInstance().updateRedPointInEnter(2,_loc3_);
      }
      
      private function ifGetGift() : int
      {
         var _loc2_:int = 0;
         var _loc1_:Array = this.m_lotteryRewardList;
         if(_loc1_.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               if(_loc1_[_loc2_] == 2)
               {
                  return 1;
               }
               _loc2_++;
            }
         }
         return 0;
      }
      
      public function receiveData(param1:int, param2:int, param3:int, param4:int) : void
      {
         m_redState = param1;
         m_isGetreward = param2;
         m_had1 = param3;
         m_had2 = param4;
         this.update();
      }
      
      public function openLotteryPanelEight() : void
      {
         if(!m_lotteryPanelEight)
         {
            m_lotteryPanelEight = new GalaxyGifyLotteryEight();
         }
         if(!m_lotteryPanelEight.isPopUp)
         {
            m_lotteryPanelEight.show();
         }
      }
      
      public function openLotteryPanel() : void
      {
         if(!m_lotteryPanel)
         {
            m_lotteryPanel = new GalaxyGifyLottery();
         }
         if(!m_lotteryPanel.isPopUp)
         {
            m_lotteryPanel.show();
         }
      }
      
      public function updateAnimation(param1:int) : void
      {
         if(m_panel)
         {
            m_panel.AnimationMove(param1);
         }
      }
      
      public function enableBtnQiYuan() : void
      {
         if(m_panel)
         {
            m_panel.enableBtnQiYuan();
         }
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propActualItemLottery");
         g_rewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_rewardArr.push(_loc2_);
            }
         }
      }
      
      public function getRatioDesc() : String
      {
         var _loc2_:int = 0;
         var _loc4_:Array = null;
         var _loc3_:PropBaseData = null;
         if(!g_rewardArr)
         {
            initConfig();
         }
         var _loc1_:String = "";
         _loc2_ = 0;
         while(_loc2_ < g_rewardArr.length)
         {
            _loc4_ = StringUtil.extractStringToNumberArray(g_rewardArr[_loc2_]["Reward"]);
            _loc3_ = GameData.g_propList.getProp(_loc4_[0]);
            if(_loc3_ != null)
            {
               _loc1_ = _loc1_ + "<font color=\'#00FF00\'>" + (_loc2_ + 1) + ".</font>" + _loc3_.name + "*" + _loc4_[1] + " :<font color=\'#FFFF00\'> " + int(g_rewardArr[_loc2_]["Ratio"]) / 100 + "%</font>\n";
            }
            _loc2_++;
         }
         return _loc1_;
      }
   }
}

