package func.chuoPaoPao
{
   import cfg.Global;
   import control.DelayManage;
   import control.TimeManage;
   import control.data.DataBackpackControl;
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import func.chuoPaoPao.data.ChuoPaoPaoData;
   import func.chuoPaoPao.data.PaoPaoConfigData;
   import func.chuoPaoPao.data.PaoPaoConfigDataItem;
   import func.chuoPaoPao.ui.BubbleItem;
   import func.chuoPaoPao.ui.ChuoPaoPaoStartPanel;
   import func.chuoPaoPao.ui.PaoPaoPanel;
   import func.chuoPaoPao.ui.PaoPaoResultPanel;
   import func.chuoPaoPao.ui.TickCountPaoPaoPanel;
   import net.protocol.chuoPaoPao.PaoPaoCallBack;
   import net.protocol.chuoPaoPao.PaoPaoSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.easing.TweenUtil;
   
   public class ChuoPaoPaoControl
   {
      
      private static var g_instance:ChuoPaoPaoControl;
      
      public static const SPECIAL_CLOCK:int = 30094;
      
      public static const SPECIAL_BOMB:int = 30117;
      
      public static const GAME_TIME:int = 90;
      
      public static const REWARD_NUM:int = 9;
      
      private static const IS_ACTIVITY_OPEN:Boolean = true;
      
      public static const GAME_PLAYED:int = 1;
      
      public static const GAME_READY:int = 2;
      
      public static const GAME_CANSTART:int = 3;
      
      public static const GAME_TIMEOUT:int = 4;
      
      public static const GAME_PLAYING:int = 5;
      
      public static const GAME_PACK:int = 6;
      
      private var isShowDialog:Boolean = false;
      
      private var m_bubbleVec:Vector.<BubbleItem> = new Vector.<BubbleItem>();
      
      private var m_chuoPaoPaoPanel:PaoPaoPanel;
      
      private var m_funcData:ChuoPaoPaoData;
      
      private var m_resultPanel:PaoPaoResultPanel;
      
      private var m_tickCountPanel:TickCountPaoPaoPanel;
      
      public var GAME_CISHU:int;
      
      private var m_startPanel:ChuoPaoPaoStartPanel;
      
      private var m_currentGameTime:int;
      
      private var m_rewardPointDic:Dictionary = new Dictionary();
      
      private var m_isWaitReward:Boolean = false;
      
      private var m_rewardSpreadArr:Array;
      
      private var m_isWithoutServer:Boolean;
      
      private var m_leaveSec:int = 0;
      
      public var preTime:int = 60;
      
      private var m_isPlaying:Boolean = false;
      
      private var m_specialEnableDic:Dictionary = new Dictionary();
      
      private var m_clockTime:int = 3500;
      
      private var m_isWaitRewardProtocal:Boolean;
      
      private var m_bubbleArr:Array;
      
      public function ChuoPaoPaoControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("单例");
         }
         absInitData();
         absInitProtocal();
         absInitPanel();
         TimeManage.getInstance().add(1000,showMainUIBubble);
      }
      
      public static function getInstance() : ChuoPaoPaoControl
      {
         if(!g_instance)
         {
            g_instance = new ChuoPaoPaoControl();
         }
         return g_instance;
      }
      
      public function get isWaitRewardProtocal() : Boolean
      {
         return m_isWaitRewardProtocal;
      }
      
      public function set isWaitRewardProtocal(param1:Boolean) : void
      {
         m_isWaitRewardProtocal = param1;
      }
      
      public function set isWaitReward(param1:Boolean) : void
      {
         m_isWaitReward = param1;
      }
      
      public function get isWaitReward() : Boolean
      {
         return m_isWaitReward;
      }
      
      public function get funcData() : ChuoPaoPaoData
      {
         return m_funcData;
      }
      
      private function getGameTime() : int
      {
         var _loc1_:int = 90;
         if(getLeaveSec("end") < _loc1_)
         {
            m_currentGameTime = getLeaveSec("end");
            return m_currentGameTime;
         }
         m_currentGameTime = _loc1_;
         return m_currentGameTime;
      }
      
      public function openStartDialog(param1:Function) : void
      {
         var _loc3_:String = "你的鼠标准备好了吗？\n点击泡泡获得奖励";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"迎面走来了个怪蜀黍",4);
         _loc2_.yesLabel = "立即开始";
         _loc2_.noLabel = "取消";
         _loc2_.tipContent = "新增【时间漫游】泡泡和【炸弹】泡泡";
         _loc2_.yesCallBack = param1;
         _loc2_.noCallBack = closePanel;
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      public function startGame() : void
      {
         m_isPlaying = true;
         m_funcData.endStamp = DateManage.getInstance().getTime().time + 120000;
         var _loc1_:int = (m_funcData.endStamp - DateManage.getInstance().getTime().time) / 1000;
         m_funcData.currentTickCount = getGameTime();
         TimeManage.getInstance().add(1000,setTickCount);
         startToAddBubble();
      }
      
      private function initFuncDataWhenStart() : void
      {
         m_funcData.currentRewardItemCount = 0;
         for(var _loc1_ in m_funcData.currentRewardPool)
         {
            m_funcData.currentRewardPool[_loc1_] = 0;
         }
         updateRewardItems();
      }
      
      public function getGameStatus() : int
      {
         if(m_isWithoutServer)
         {
            return 3;
         }
         if(m_isPlaying)
         {
            return 5;
         }
         if(checkPlayed())
         {
            return 1;
         }
         if(getLeaveSec() < preTime && getLeaveSec() > 0)
         {
            return 2;
         }
         if(checkTimeEnable())
         {
            if(DataBackpackControl.getInstance().getEmptyStationCount() >= 2)
            {
               return 3;
            }
         }
         return 4;
      }
      
      public function showMainUIBubble() : void
      {
         if(!(checkPlayed() == false && (checkTimeEnable() || getLeaveSec() > 0)))
         {
            if(!CommonUtils.checkIsDebugVer())
            {
               TimeManage.getInstance().remove(showMainUIBubble);
            }
         }
      }
      
      public function openTickCountPanel() : void
      {
         m_tickCountPanel.show();
      }
      
      private function setTickCount() : void
      {
         m_funcData.currentTickCount--;
         var _loc4_:int = m_funcData.currentTickCount / 60 % 60;
         var _loc3_:int = m_funcData.currentTickCount % 60;
         var _loc1_:String = _loc4_ >= 10 ? _loc4_.toString() : "0" + _loc4_.toString();
         var _loc2_:String = _loc3_ >= 10 ? _loc3_.toString() : "0" + _loc3_.toString();
         m_chuoPaoPaoPanel.setTickCount(_loc1_ + ":" + _loc2_);
         if(m_funcData.currentTickCount <= 0)
         {
            overGame();
         }
      }
      
      public function getRewardPoint(param1:int) : Point
      {
         return m_rewardPointDic[param1];
      }
      
      public function pushRewardPoint(param1:int, param2:Point) : void
      {
         m_rewardPointDic[param1] = param2;
      }
      
      public function pushRewardPool(param1:int) : void
      {
         if(m_funcData.currentRewardPool[param1])
         {
            if(m_funcData.currentRewardPool[param1] == 0)
            {
               m_funcData.currentRewardItemCount++;
            }
            m_funcData.currentRewardPool[param1]++;
         }
         else
         {
            m_funcData.currentRewardPool[param1] = 1;
            m_funcData.currentRewardItemCount++;
         }
      }
      
      public function updateRewardItem(param1:int) : void
      {
         m_chuoPaoPaoPanel.updateRewardItem(param1);
      }
      
      private function updateRewardItems() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= 9)
         {
            updateRewardItem(_loc1_);
            _loc1_++;
         }
      }
      
      public function overGame() : void
      {
         TimeManage.getInstance().remove(setTickCount);
         m_isPlaying = false;
         stopAddBubble();
         killAllBubble();
         if(m_isWithoutServer)
         {
            m_resultPanel.show();
         }
         else
         {
            m_isWaitReward = true;
            m_isWaitRewardProtocal = true;
            PaoPaoSend.requestTotalReward(m_funcData.currentRewardItemCount,m_funcData.currentRewardPool);
         }
      }
      
      public function closePanel() : void
      {
         initFuncDataWhenStart();
         m_chuoPaoPaoPanel.hide();
      }
      
      public function checkTimeEnable() : Boolean
      {
         var _loc1_:Number = Number(DateManage.getInstance().getTime().time);
         return _loc1_ >= m_funcData.startStamp - 1000;
      }
      
      public function checkPlayed() : Boolean
      {
         var _loc1_:Boolean = m_funcData.startStamp >= DateManage.getInstance().getTodayTimeStamp(23,0,0);
         return m_funcData.playedTime >= GAME_CISHU || _loc1_;
      }
      
      private function checkShowDialog() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         if(this.isShowDialog == false && checkPlayed() == false)
         {
            if(checkTimeEnable())
            {
               _loc2_ = "是否开始戳泡泡游戏";
               _loc1_ = new PromptMsgCanCallBack(_loc2_,"系统提示",4);
               _loc1_.yesLabel = "是";
               _loc1_.noLabel = "取消";
               _loc1_.yesCallBack = openPaoPaoPanel;
               PromptWindowControl.getInstance().prompt(_loc1_);
               isShowDialog = true;
            }
         }
         else
         {
            TimeManage.getInstance().remove(checkShowDialog);
         }
      }
      
      private function absInitPanel() : void
      {
         m_chuoPaoPaoPanel = new PaoPaoPanel();
         m_resultPanel = new PaoPaoResultPanel();
         m_tickCountPanel = new TickCountPaoPaoPanel();
         m_startPanel = new ChuoPaoPaoStartPanel();
      }
      
      public function openStartPanel() : void
      {
         m_startPanel.show();
         PaoPaoSend.requestPaoPaoData();
      }
      
      private function absInitProtocal() : void
      {
         PaoPaoCallBack.initRegesters();
         PaoPaoSend.requestPaoPaoData();
      }
      
      public function startToAddBubble() : void
      {
         m_rewardSpreadArr = PaoPaoConfigData.getInstance().getRewardSpreadArr().concat();
         var _loc1_:int = Math.floor(getGameTime() * 1000 / m_rewardSpreadArr.length);
         addBubble();
         TimeManage.getInstance().add(_loc1_,addBubble);
      }
      
      public function stopAddBubble() : void
      {
         TimeManage.getInstance().remove(addBubble);
      }
      
      public function killAllBubble() : void
      {
         while(m_bubbleVec.length > 0)
         {
            killBubble(m_bubbleVec.pop());
         }
      }
      
      private function bompAllBubble(param1:* = null) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_bubbleVec.length)
         {
            m_bubbleVec[_loc2_].playBroke(true);
            _loc2_++;
         }
      }
      
      public function killBubble(param1:BubbleItem) : void
      {
         this.recycleBubble(param1);
         if(m_bubbleVec.indexOf(param1) != -1)
         {
            m_bubbleVec.splice(m_bubbleVec.indexOf(param1),1);
         }
         if(m_chuoPaoPaoPanel.getMainViewMc().contains(param1.content))
         {
            m_chuoPaoPaoPanel.getMainViewMc().removeChild(param1.content);
         }
         param1.stopWhenKill();
      }
      
      private function addBubble() : void
      {
         var _loc1_:int = getRandomBubbleReward();
         if(_loc1_ == -1)
         {
            return;
         }
         var _loc4_:BubbleItem = getBubble();
         _loc4_.rewardId = _loc1_;
         _loc4_.playFloat(onDisappear);
         var _loc2_:int = CommonUtils.getRandomInRange(0,830);
         var _loc3_:int = 560;
         _loc4_.content.x = _loc2_;
         _loc4_.content.y = _loc3_;
         m_chuoPaoPaoPanel.getMainViewMc().addChild(_loc4_.content);
         m_bubbleVec.push(_loc4_);
      }
      
      private function onDisappear(param1:Object) : void
      {
         if(param1 is BubbleItem)
         {
            if(m_bubbleVec.indexOf(param1 as BubbleItem) != -1)
            {
               killBubble(param1 as BubbleItem);
            }
         }
      }
      
      private function checkSpecialExist() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_bubbleVec.length)
         {
            if(PaoPaoConfigData.SPECIAL_ARR.indexOf(m_bubbleVec[_loc1_].dataItem.itemId) != -1)
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      private function checkIsSpecial(param1:int) : Boolean
      {
         if(PaoPaoConfigData.SPECIAL_ARR.indexOf(param1 != -1))
         {
            return true;
         }
         return false;
      }
      
      private function getRandomBubbleReward() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:PaoPaoConfigDataItem = null;
         if(m_rewardSpreadArr.length > 0)
         {
            _loc2_ = CommonUtils.getRandomInRange(0,m_rewardSpreadArr.length - 1);
            _loc1_ = int(m_rewardSpreadArr[_loc2_]);
            _loc3_ = PaoPaoConfigData.getInstance().getItem(_loc1_);
            if(checkIsSpecial(_loc3_.itemId) && checkSpecialExist())
            {
               m_rewardSpreadArr.splice(_loc2_,1);
            }
            else
            {
               m_rewardSpreadArr.splice(_loc2_,1);
            }
            return _loc1_;
         }
         return -1;
      }
      
      private function absInitData() : void
      {
         m_funcData = new ChuoPaoPaoData();
         m_bubbleArr = [];
      }
      
      public function openPaoPaoPanel() : void
      {
         if(m_chuoPaoPaoPanel)
         {
            if(CommonUtils.checkBagEnoughWithNum(3,0))
            {
               if(checkPlayed())
               {
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("今日次数已用完，请明天再来");
               }
               else
               {
                  m_chuoPaoPaoPanel.show();
               }
            }
         }
      }
      
      public function playGameWithoutServer() : void
      {
         m_isWithoutServer = true;
         this.openPaoPaoPanel();
         m_chuoPaoPaoPanel.readyToUpdateWhenMainData();
      }
      
      public function receiveData(param1:Number, param2:Number, param3:Number) : void
      {
      }
      
      public function getLeaveSec(param1:String = "start") : int
      {
         var _loc2_:int = 0;
         switch(param1)
         {
            case "start":
               _loc2_ = Math.floor((m_funcData.startStamp - DateManage.getInstance().getTime().time) / 1000);
               break;
            case "end":
               _loc2_ = Math.floor((m_funcData.endStamp - DateManage.getInstance().getTime().time) / 1000);
         }
         return _loc2_;
      }
      
      public function openResultPanel() : void
      {
         m_resultPanel.show();
      }
      
      public function receiveDataNew(param1:int, param2:int, param3:int, param4:int) : void
      {
         m_funcData.lastRewardStamp = param1 * 1000;
         m_funcData.startStamp = param2 * 1000;
         m_funcData.playedTime = param3;
         GAME_CISHU = param4;
         m_startPanel.readyToUpdateWhenMainData();
         m_chuoPaoPaoPanel.readyToUpdateWhenMainData();
      }
      
      public function getCurrentSpeedOff() : int
      {
         return -30 + (m_currentGameTime - m_funcData.currentTickCount) / m_currentGameTime * 90;
      }
      
      public function checkSpecialEnable(param1:int) : Boolean
      {
         if(m_specialEnableDic[param1] != null && m_specialEnableDic[param1] == true)
         {
            return true;
         }
         return false;
      }
      
      public function setSpecialEnable(param1:int, param2:Boolean) : void
      {
         m_specialEnableDic[param1] = param2;
      }
      
      public function clickClock() : void
      {
         m_clockTime = 3500;
         if(!checkSpecialEnable(30094))
         {
            TimeManage.getInstance().add(100,checkClockTime);
            setSpecialEnable(30094,true);
         }
      }
      
      private function checkClockTime() : void
      {
         m_clockTime -= 100;
         if(m_clockTime <= 0)
         {
            TimeManage.getInstance().remove(checkClockTime);
            cancelClock();
         }
      }
      
      private function cancelClock() : void
      {
         setSpecialEnable(30094,false);
      }
      
      public function clickBomb() : void
      {
         TweenUtil.tweenTo(m_chuoPaoPaoPanel.commonTransform,0.3,{
            "brightness":180,
            "onComplete":lightDown
         });
      }
      
      private function lightDown(param1:*) : void
      {
         DelayManage.getInstance().doDelay(200,bompAllBubble);
         TweenUtil.tweenTo(m_chuoPaoPaoPanel.commonTransform,0.8,{"brightness":0});
      }
      
      public function getBubble() : BubbleItem
      {
         var _loc1_:BubbleItem = null;
         var _loc2_:MovieClip = null;
         if(this.m_bubbleArr.length > 0)
         {
            _loc1_ = this.m_bubbleArr.pop();
         }
         else
         {
            _loc2_ = Global.g_ResourcesManager.getResForDisObj("ChuoPaoPao_paopao") as MovieClip;
            if(_loc2_ == null)
            {
               throw Error("ChuoPaoPao资源还没加载完");
            }
            _loc1_ = new BubbleItem(_loc2_);
         }
         return _loc1_;
      }
      
      public function recycleBubble(param1:BubbleItem) : void
      {
         param1.content.alpha = 1;
         param1.content.visible = true;
         if(m_bubbleArr.indexOf(param1) != -1)
         {
            this.m_bubbleArr.push(param1);
         }
      }
   }
}

