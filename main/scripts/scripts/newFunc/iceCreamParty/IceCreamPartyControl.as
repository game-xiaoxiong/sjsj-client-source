package newFunc.iceCreamParty
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import func.fireWork.FireWorkControl;
   import func.yunTai.YunTaiLottery;
   import func.yunTai.YunTaiLotteryFive;
   import net.protocol.fishinginsongjiang.FishingInSongJiangSend;
   import utils.StringUtil;
   
   public class IceCreamPartyControl
   {
      
      private static var m_instance:IceCreamPartyControl;
      
      public var isRequest:int;
      
      public var diceCount:int;
      
      public var isDouble:Boolean;
      
      public var gridIndex:int = 1;
      
      public var dicePoint:int;
      
      public var event:int;
      
      public var addGrid:int;
      
      public var itemId:int;
      
      public var itemCount:int;
      
      public var isBackStartPoint:Boolean;
      
      public var m_walking:Boolean;
      
      public var m_waitLotteryAnimation:Boolean;
      
      private var m_panel:IceCreamPartyPanel;
      
      public var lotteryResultList:Array = [];
      
      public var lotteryType:int;
      
      private var m_lotteryDelayId:uint;
      
      private var m_lottery:YunTaiLottery;
      
      private var m_lotteryFive:YunTaiLotteryFive;
      
      private var m_lotteryTen:YunTaiLotteryFive;
      
      private var m_walkQueue:Array = [];
      
      private var m_walkIndex:int = 0;
      
      public var m_exchangeList:Array;
      
      public var m_proList:Array;
      
      public var m_touziNum:int;
      
      public var m_cakeNum:int;
      
      public var m_totalCount:int;
      
      public var m_dictList:Array = [];
      
      public var m_isSkip:int;
      
      private var g_rewardArr:Array;
      
      public function IceCreamPartyControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
      }
      
      public static function getInstance() : IceCreamPartyControl
      {
         if(!m_instance)
         {
            m_instance = new IceCreamPartyControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new IceCreamPartyPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         FishingInSongJiangSend.requestFoodFinishingData();
         IceCreamPartySend.requestMonopolyData();
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.update();
         }
         var _loc3_:int = 0;
         var _loc4_:Array = [];
         var _loc1_:Object = this.getMonopolyDataById(1);
         _loc4_ = String(_loc1_["ProArr"]).split(",");
         _loc2_ = 0;
         while(_loc2_ < _loc4_.length)
         {
            if(this.m_totalCount >= _loc4_[_loc2_])
            {
               _loc3_ += 1;
            }
            _loc2_++;
         }
         _loc3_ -= this.m_proList.length;
         FireWorkControl.getInstance().updateRedPointInEnter(2,_loc3_);
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function lotteryAnimation() : void
      {
         if(lotteryType == 1)
         {
            this.openLotteryPanel();
            lotteryType = 0;
         }
         if(lotteryType == 5)
         {
            if(lotteryResultList.length <= 5)
            {
               this.openLotteryFivePanel();
            }
            else
            {
               this.openLotteryTenPanel();
            }
            lotteryType = 0;
         }
         m_waitLotteryAnimation = false;
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.update();
         }
      }
      
      public function delayLotteryAnimation() : void
      {
         if(m_lotteryDelayId)
         {
            clearTimeout(m_lotteryDelayId);
         }
         m_lotteryDelayId = setTimeout(onLotteryDelayComplete,500);
      }
      
      private function onLotteryDelayComplete() : void
      {
         m_lotteryDelayId = 0;
         lotteryAnimation();
      }
      
      public function openLotteryPanel() : void
      {
         if(!m_lottery)
         {
            m_lottery = new YunTaiLottery();
            m_lottery.setResource("IceCreamParty","SJ_IceCream_Lottery");
         }
         if(!m_lottery.isPopUp)
         {
            m_lottery.show();
         }
         this.updateLotteryPanel();
      }
      
      public function updateLotteryPanel() : void
      {
         if(m_lottery)
         {
            m_lottery.setData(lotteryResultList);
         }
      }
      
      public function openLotteryFivePanel() : void
      {
         if(!m_lotteryFive)
         {
            m_lotteryFive = new YunTaiLotteryFive();
            m_lotteryFive.setResource("IceCreamParty","SJ_IceCream_LotteryFive",5);
         }
         if(!m_lotteryFive.isPopUp)
         {
            m_lotteryFive.show();
         }
         this.updateLotteryFivePanel();
      }
      
      public function updateLotteryFivePanel() : void
      {
         if(m_lotteryFive)
         {
            m_lotteryFive.setData(lotteryResultList);
         }
      }
      
      public function openLotteryTenPanel() : void
      {
         if(!m_lotteryTen)
         {
            m_lotteryTen = new YunTaiLotteryFive();
            m_lotteryTen.setResource("IceCreamParty","SJ_IceCream_LotteryTen",10);
         }
         if(!m_lotteryTen.isPopUp)
         {
            m_lotteryTen.show();
         }
         this.updateLotteryTenPanel();
      }
      
      public function updateLotteryTenPanel() : void
      {
         if(m_lotteryTen)
         {
            m_lotteryTen.setData(lotteryResultList);
         }
      }
      
      public function updatePoint() : void
      {
         var _loc1_:Array = null;
         if(m_panel && m_panel.isPopUp)
         {
            _loc1_ = this.m_dictList;
            if(_loc1_.length > 0)
            {
               m_walkQueue = _loc1_.concat();
               m_walkIndex = 0;
               playNextWalk();
            }
         }
      }
      
      private function playNextWalk() : void
      {
         if(m_panel && m_panel.isPopUp && m_walkIndex < m_walkQueue.length)
         {
            m_panel.onStartWalk(m_walkQueue[m_walkIndex],m_walkIndex == 0);
            m_walkIndex = m_walkIndex + 1;
         }
      }
      
      public function onWalkSegmentComplete() : void
      {
         if(m_walkIndex < m_walkQueue.length)
         {
            playNextWalk();
            return;
         }
         m_walkQueue = [];
         m_walkIndex = 0;
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.finishThrow();
         }
         delayLotteryAnimation();
      }
      
      public function abortThrow() : void
      {
         m_walkQueue = [];
         m_walkIndex = 0;
         m_walking = false;
         m_waitLotteryAnimation = false;
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.finishThrow();
         }
      }
      
      public function completeSkipThrow() : void
      {
         m_walkQueue = [];
         m_walkIndex = 0;
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.finishThrow();
         }
         setTimeout(function():void
         {
            lotteryAnimation();
         },500);
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propMonopoly");
         g_rewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_rewardArr.push(_loc2_);
            }
         }
      }
      
      public function getMonopolyDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_rewardArr)
         {
            initConfig();
         }
         for each(var _loc2_:Object in g_rewardArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getRatioDesc() : String
      {
         var _loc5_:int = 0;
         var _loc9_:PropBaseData = null;
         var _loc7_:int = 0;
         var _loc2_:PropBaseData = null;
         var _loc3_:Object = this.getMonopolyDataById(2);
         var _loc1_:Array = StringUtil.extractStringToArrayInArray(_loc3_["ProArr"]);
         var _loc4_:Array = StringUtil.extractStringToArrayInArray(_loc3_["ProR1"]);
         var _loc8_:String = "";
         var _loc10_:String = "";
         _loc5_ = 0;
         while(_loc5_ < _loc1_.length)
         {
            _loc9_ = GameData.g_propList.getProp(_loc1_[_loc5_][0]);
            _loc8_ = _loc8_ + "\n" + _loc9_.name + "*" + _loc1_[_loc5_][1] + ": <font color=\'#FFFF00\'>" + _loc1_[_loc5_][2] + "%</font>";
            _loc5_++;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc2_ = GameData.g_propList.getProp(_loc4_[_loc7_][0]);
            _loc10_ = _loc10_ + "\n" + _loc2_.name + "*" + _loc4_[_loc7_][1] + ": <font color=\'#FFFF00\'>" + _loc4_[_loc7_][2] + "%</font>";
            _loc7_++;
         }
         return "\n<font color=\'#00FF00\'>小宝箱奖励及概率：</font>" + _loc8_ + "\n<font color=\'#00FF00\'>大宝箱奖励及概率：</font>" + _loc10_;
      }
   }
}

