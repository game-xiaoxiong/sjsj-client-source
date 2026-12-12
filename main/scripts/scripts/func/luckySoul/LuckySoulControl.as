package func.luckySoul
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.ChatGoods;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import func.luckySoul.protocal.LuckySoulSend;
   import func.mallActivity.MallMainViewControl;
   import func.specialReward.SpecialRewardControl;
   import func.yuanXiaoHuaDeng.YuanXiaoHuaDengPanel;
   import net.protocol.chat.Send;
   import ui.PopUpControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.RandomCreator;
   import utils.StringUtil;
   
   public class LuckySoulControl implements ITween
   {
      
      public static var isStratching:Boolean;
      
      public static const ONCE_COST:int = 30;
      
      private static var g_instance:LuckySoulControl;
      
      public static const ICON_ARR:Array = [5,6,7,8,9,10];
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      public var needWait:Boolean = true;
      
      private const LUCKY_SOUL:Array = [4,4,4,4,4,4];
      
      public var PRIZE_NAME:Array;
      
      public var PRIZE_REWARD:Array;
      
      private var g_rewardArr:Array;
      
      private var m_totalGold:int;
      
      private var m_myGold:int;
      
      private var m_isStratching:Boolean;
      
      private var m_rewardSoulList:Array;
      
      private var m_rewardList:Array;
      
      public var m_rewardTen:Array;
      
      public var m_level:int;
      
      public var m_materialNum:int;
      
      public var m_exchangeList:Array;
      
      private var m_normalSoulCreator:RandomCreator;
      
      private var m_luckySoulCreator:RandomCreator;
      
      private var m_panel:YuanXiaoHuaDengPanel;
      
      public var m_lotteryType:int = 0;
      
      public var m_lotteryState:Boolean = false;
      
      public var m_deltaTime:int = 0;
      
      public function LuckySoulControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         initConfig();
         this.requestInfo();
      }
      
      public static function getInstance() : LuckySoulControl
      {
         if(!g_instance)
         {
            g_instance = new LuckySoulControl();
         }
         return g_instance;
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propLotteryNow");
         g_rewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_rewardArr.push(_loc2_);
            }
         }
         g_rewardArr.sort(compareTask);
         PRIZE_NAME = [];
         PRIZE_REWARD = [];
         for each(_loc2_ in g_rewardArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               PRIZE_NAME.push(_loc2_["show_prize"]);
               PRIZE_REWARD.push(StringUtil.extractStringToNumberArray(_loc2_["reward"]));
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
         while(_loc2_ <= 6)
         {
            _loc4_ = StringUtil.extractStringToNumberArray(g_rewardArr[_loc2_]["reward"]);
            _loc3_ = GameData.g_propList.getProp(_loc4_[0]);
            if(_loc3_ != null)
            {
               if(_loc2_ == 0)
               {
                  _loc1_ = _loc1_ + "<font color=\'#00FF00\'>特等奖（" + (6 - _loc2_) + "个贝壳） </font>" + _loc3_.name + "*" + _loc4_[1] + " :<font color=\'#FFFF00\'> " + int(g_rewardArr[_loc2_]["prop_cfg"] / 10) + "%</font>\n";
               }
               else if(_loc2_ == 6)
               {
                  _loc1_ = _loc1_ + "<font color=\'#00FF00\'>" + _loc2_ + "等奖（0个贝壳）</font> 星魂碎片*10:<font color=\'#FFFF00\'> " + 76 + "%</font>\n";
               }
               else
               {
                  _loc1_ = _loc1_ + "<font color=\'#00FF00\'>" + _loc2_ + "等奖（" + (6 - _loc2_) + "个贝壳） </font>" + _loc3_.name + "*" + _loc4_[1] + " :<font color=\'#FFFF00\'> " + int(g_rewardArr[_loc2_]["prop_cfg"] / 10) + "%</font>\n";
               }
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      private function compareTask(param1:Object, param2:Object) : int
      {
         return int(param1["id"]) - int(param2["id"]);
      }
      
      private function updateGoldBrick(param1:LocalEvent) : void
      {
      }
      
      public function get totalGold() : int
      {
         return m_totalGold;
      }
      
      public function get myGold() : int
      {
         if(m_myGold > 0)
         {
            return m_myGold;
         }
         return 0;
      }
      
      public function set myGold(param1:int) : void
      {
         m_myGold = param1;
         if(!m_isStratching)
         {
            this.updatePanel();
         }
      }
      
      public function receiveInfo(param1:int, param2:int, param3:Array) : void
      {
         m_totalGold = param2;
         m_rewardList = param3;
         m_myGold = int(param2 / 30) - param1;
         if(m_myGold > 0)
         {
            SpecialRewardControl.getInstance().updateCount(31,m_myGold);
         }
         else
         {
            SpecialRewardControl.getInstance().updateCount(31,0);
         }
         if(!m_isStratching)
         {
            this.updatePanel();
         }
      }
      
      public function getReward(param1:int) : int
      {
         if(m_rewardList)
         {
            return m_rewardList[param1];
         }
         return 0;
      }
      
      public function requestInfo() : void
      {
         LuckySoulSend.requestData();
      }
      
      public function receiveReward(param1:int, param2:Array) : void
      {
         m_level = param1;
         m_rewardTen = param2;
         if(param1 > 0)
         {
            if(param1 > 6)
            {
               m_panel.updateSoulAvatar(createSoulArr(6,0));
            }
            else
            {
               m_panel.updateSoulAvatar(createSoulArr(param1 - 1,7 - param1));
            }
         }
         else if(param1 == -1)
         {
            m_panel.updateSoulAvatar(createSoulArr(6,0));
         }
         else if(param1 == -2)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("你没有剩余次数");
         }
         this.playAnimation();
      }
      
      public function playAnimation() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.AnimationStart();
         }
      }
      
      private function sendInfoToAll() : void
      {
         var _loc1_:int = 4035;
         var _loc2_:ChatGoods = new ChatGoods();
         _loc2_.putPlayer(1,GameData.me);
         Send.sendTextMsgItems(9,_loc1_,_loc2_);
      }
      
      public function showReward() : void
      {
         var _loc4_:String = null;
         var _loc2_:* = null;
         var _loc1_:Array = null;
         var _loc3_:PropBaseData = null;
         if(m_level > 0)
         {
            if(m_level == 2)
            {
               sendInfoToAll();
            }
            _loc4_ = "恭喜你！获得" + PRIZE_NAME[m_level - 1] + "等奖";
            _loc1_ = PRIZE_REWARD[m_level - 1];
            if(_loc1_ != null)
            {
               _loc3_ = GameData.g_propList.getProp(_loc1_[0]);
               if(_loc3_)
               {
                  _loc3_.curHeapNum = _loc1_[1];
                  if(_loc1_.length >= 2 && _loc1_[2] == 1)
                  {
                     _loc3_.quality = 4;
                  }
               }
               this.m_panel.setLotteryData(m_level,_loc4_,_loc1_);
            }
         }
      }
      
      public function showRewardTen() : void
      {
         if(this.m_panel)
         {
            this.m_panel.setLotteryDataTen();
         }
      }
      
      public function requestReward() : Boolean
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         if(m_myGold < 1)
         {
            _loc2_ = "亲爱的小武将，你没有剩余开启次数，商城购买每花费30元宝可以获得次数哦~";
            _loc1_ = new PromptMsgCanCallBack(_loc2_,"系统提示",4,openMallToOrbment);
            _loc1_.yesLabel = "商城逛逛";
            _loc1_.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_loc1_);
            return false;
         }
         if(!CommonUtils.checkBagEnoughWithNum(1,0))
         {
            return false;
         }
         LuckySoulSend.requestLottery(1);
         return true;
      }
      
      public function requestRewardTen() : Boolean
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         if(m_myGold < 10)
         {
            _loc2_ = "亲爱的小武将，你剩余次数不足10次，可以去开启一次哦~";
            _loc1_ = new PromptMsgCanCallBack(_loc2_,"系统提示",4,openMallToOrbment);
            _loc1_.yesLabel = "商城逛逛";
            _loc1_.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_loc1_);
            return false;
         }
         if(!CommonUtils.checkBagEnoughWithNum(1,0))
         {
            return false;
         }
         LuckySoulSend.requestLottery(2);
         return true;
      }
      
      private function openMallToOrbment() : void
      {
         MallMainViewControl.getInstance().openToTab(1,1);
      }
      
      private function initSoulCreator() : void
      {
         var _loc1_:int = 0;
         m_normalSoulCreator = new RandomCreator();
         m_luckySoulCreator = new RandomCreator();
         _loc1_ = 0;
         while(_loc1_ < LUCKY_SOUL.length)
         {
            m_luckySoulCreator.addElement(LUCKY_SOUL[_loc1_]);
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < ICON_ARR.length)
         {
            m_normalSoulCreator.addElement(ICON_ARR[_loc1_]);
            _loc1_++;
         }
      }
      
      private function createSoulArr(param1:int, param2:int) : Array
      {
         var _loc6_:int = 0;
         if(!m_normalSoulCreator)
         {
            initSoulCreator();
         }
         var _loc4_:Array = m_normalSoulCreator.getRandomArr(param1);
         var _loc3_:Array = m_luckySoulCreator.getRandomArr(param2);
         var _loc5_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < 6)
         {
            if(Math.random() < _loc4_.length / (6 - _loc5_.length))
            {
               _loc5_.push([_loc4_.shift(),0]);
            }
            else
            {
               _loc5_.push([_loc3_.shift(),1]);
            }
            _loc6_++;
         }
         return _loc5_;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new YuanXiaoHuaDengPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         else
         {
            PopUpControl.switchWindowToTop(m_panel);
         }
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.readyToUpdateWhenMainData();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function refresh(param1:int) : void
      {
         if(m_lotteryState)
         {
            m_deltaTime += param1;
            frameCount = frameCount + 1;
            frameTime += 33;
            if(frameTime >= 1000 || !needWait)
            {
               frameTime = 0;
               m_panel.setCloseTime(int((6000 - m_deltaTime) / 1000));
               if(m_deltaTime >= 6000)
               {
                  m_panel.closeLottery();
               }
            }
         }
      }
      
      public function checkOpenPanel() : Boolean
      {
         if(m_panel && m_panel.isPopUp)
         {
            return true;
         }
         return false;
      }
   }
}

