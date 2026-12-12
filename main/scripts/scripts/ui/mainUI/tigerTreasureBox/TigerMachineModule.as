package ui.mainUI.tigerTreasureBox
{
   import control.data.DataBackpackControl;
   import control.prompt.PromptWindowControl;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import func.rewardBubble.RewardBubbleControl;
   import func.specialReward.SpecialRewardControl;
   import net.protocol.tigerMachine.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.mainUI.tigerTreasureBox.data.TigerMachineData;
   import ui.mainUI.tigerTreasureBox.ui.StarFlyAnimationMaker;
   import ui.mainUI.tigerTreasureBox.ui.TigerMachinePanel;
   import ui.mainUI.tigerTreasureBox.ui.TigerMachineTopButton;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import uiComponent.grid.F_absGrid;
   import utils.baseAnimation.AnimationFlowContainer;
   import utils.baseAnimation.flow.AnimationFlowItem;
   import utils.baseAnimation.flow.FunctionFlowItem;
   import utils.baseAnimation.flow.IFlow;
   
   public class TigerMachineModule
   {
      
      private static var g_instance:TigerMachineModule;
      
      private var m_data:TigerMachineData;
      
      public var m_rewardPanel:TigerMachinePanel;
      
      public var m_topButton:TigerMachineTopButton;
      
      private var m_hasShowReward:Boolean = true;
      
      private var m_currentShowAvatar:Array;
      
      public function TigerMachineModule()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_data = TigerMachineData.getInstance();
         m_rewardPanel = new TigerMachinePanel();
         m_topButton = new TigerMachineTopButton();
      }
      
      public static function getInstance() : TigerMachineModule
      {
         if(!g_instance)
         {
            g_instance = new TigerMachineModule();
         }
         return g_instance;
      }
      
      public function get machineData() : TigerMachineData
      {
         return m_data;
      }
      
      public function openRewardPanel() : void
      {
         if(!m_rewardPanel)
         {
            m_rewardPanel = new TigerMachinePanel();
         }
         m_rewardPanel.show();
      }
      
      public function requestCheskData() : void
      {
         Send.requestChestData();
      }
      
      public function requestCheskLottery() : void
      {
         Send.requestChestLottery();
      }
      
      public function requestCheskPack() : void
      {
         Send.requestChestPack();
      }
      
      public function addStartCount() : void
      {
         TigerMachineData.getInstance().countSunceWeek = TigerMachineData.getInstance().countSunceWeek + 1;
         TigerMachineModule.getInstance().m_rewardPanel.updateWhenShow();
      }
      
      public function showAnimation(param1:Array = null) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         m_currentShowAvatar = param1;
         var _loc8_:Array = [];
         var _loc7_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < 3)
         {
            if(param1[_loc6_] == 0)
            {
               _loc7_++;
               _loc8_.push(_loc6_);
            }
            _loc6_++;
         }
         if(_loc7_ == 0)
         {
            _loc8_ = [0,1,2];
         }
         var _loc2_:AnimationFlowContainer = new AnimationFlowContainer();
         var _loc4_:AnimationFlowItem = StarFlyAnimationMaker.makeRewardAnimation(TigerMachineData.getInstance().m_currentLotteryData.m_rewardId - 1,_loc8_);
         _loc2_.addFlow(_loc5_++,_loc4_);
         var _loc3_:FunctionFlowItem = new FunctionFlowItem();
         _loc3_.pushFunction(showTheRewardTip);
         _loc2_.addFlow(_loc5_++,_loc3_);
         _loc2_.start();
      }
      
      public function showStarFlyAnimation() : void
      {
         var _loc3_:int = 0;
         var _loc2_:IFlow = null;
         var _loc1_:AnimationFlowContainer = new AnimationFlowContainer();
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            if(m_currentShowAvatar[_loc5_] == 0)
            {
               _loc6_++;
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            if(TigerMachineData.getInstance().countSunceWeek - _loc6_ < 7)
            {
               if(m_currentShowAvatar[_loc5_] == 0)
               {
                  _loc2_ = StarFlyAnimationMaker.makeStarAnimation(_loc5_,TigerMachineData.getInstance().countSunceWeek - _loc6_);
                  _loc1_.addFlow(_loc3_++,_loc2_);
                  _loc6_--;
               }
            }
            _loc5_++;
         }
         var _loc4_:FunctionFlowItem = new FunctionFlowItem();
         _loc4_.pushFunction(this.m_rewardPanel.updateStars);
         _loc1_.addFlow(_loc3_++,_loc4_);
         _loc1_.start();
      }
      
      public function showRewardItem() : void
      {
         var _loc2_:int = 0;
         var _loc3_:F_absGrid = null;
         var _loc1_:PropBaseData = null;
         if(!m_hasShowReward)
         {
            m_hasShowReward = true;
            _loc2_ = this.getTheRewardId();
            _loc3_ = StarFlyAnimationMaker.g_rewardVec[_loc2_ - 1];
            _loc1_ = TigerMachineData.getInstance().propRewardVec[_loc2_];
            RewardBubbleControl.getInstance().addBubble(_loc1_.itemId,_loc1_.curHeapNum,_loc3_.getSelf().localToGlobal(new Point(20,20)));
         }
      }
      
      public function getTheRewardId() : int
      {
         return TigerMachineData.getInstance().m_currentLotteryData.m_rewardId;
      }
      
      public function checkCanRollStatus() : int
      {
         if(m_data.curRound < 1 || m_data.curRound > 5)
         {
            return 3;
         }
         if(m_data.leaveTime > 0)
         {
            return 1;
         }
         if(DataBackpackControl.getInstance().getEmptyStationCount() < 1)
         {
            return 2;
         }
         return 0;
      }
      
      public function receiveCheskData(param1:int, param2:Date, param3:int, param4:int, param5:int) : void
      {
         TigerMachineData.getInstance().curRound = param1;
         TigerMachineData.getInstance().nextRewardTime = param2;
         TigerMachineData.getInstance().countSunceWeek = param3;
         TigerMachineData.getInstance().ifNextSunce = param1 == param5;
         TigerMachineData.getInstance().ifReward = param4 == 1;
         TigerMachineModule.getInstance().m_rewardPanel.updateWhenProtocal();
         if(TigerMachineData.getInstance().countSunceWeek >= 7 && TigerMachineData.getInstance().ifReward == false)
         {
            SpecialRewardControl.getInstance().updateCount(22,1);
         }
         else
         {
            SpecialRewardControl.getInstance().updateCount(22,0);
         }
         if(TigerMachineData.getInstance().curRound == 6)
         {
            TigerMachineModule.getInstance().m_topButton.hideTreasureBox();
         }
         else
         {
            TigerMachineModule.getInstance().m_topButton.showTreasureBox();
         }
      }
      
      public function receiveCurrentLotteryData(param1:int) : void
      {
         m_data.m_currentLotteryData.m_rewardId = param1;
         m_hasShowReward = false;
         TigerMachineModule.getInstance().m_rewardPanel.updateWhenRoll();
      }
      
      public function showTheRewardTip(param1:Boolean = false) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         var _loc3_:String = "恭喜你，获得以下奖励";
         if(!param1)
         {
            if(TigerMachineData.getInstance().curRound == 4)
            {
               _loc3_ += "\n<font color=\"#FF0000\">下一轮必出张辽，记得来抽奖哦</font>";
            }
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"提示",3,showStarFlyAnimation);
            _loc2_.pustProp(TigerMachineData.getInstance().propRewardVec[getTheRewardId()]);
            _loc2_.noCallBack = this.showStarFlyAnimation;
            PromptWindowControl.getInstance().prompt(_loc2_);
            PromptControl.getInstance().debugText("奖励ID:" + getTheRewardId());
         }
         else
         {
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"提示",3);
            _loc2_.pustProp(TigerMachineData.getInstance().propRewardVec[11]);
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
      }
      
      public function getTopButton() : MovieClip
      {
         return TopButtonControl.getInstance().getButton(27) as MovieClip;
      }
      
      public function receiveChestPack(param1:int) : void
      {
         switch(param1)
         {
            case 0:
               showTheRewardTip(true);
               break;
            case 1:
            case 2:
         }
      }
   }
}

