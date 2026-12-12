package ui.newReward
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.load.IProxyMsg;
   import control.load.IResetResourceWithProgress;
   import control.pass.PassControl;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import cookie.CacheData;
   import data.GameData;
   import data.passData.DamageData;
   import data.passData.PassData;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import event.ParameterEvent;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import func.leavePassGuide.LeavePassGuideControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.uiLoad.UILoadControl;
   
   public class RewardControl extends EventDispatcher implements IResetResourceWithProgress, ITween
   {
      
      public static const CLICK_ITEM:String = "CLICK_ITEM";
      
      public static const CLICK_CONFIRM:String = "CLICK_CONFIRM";
      
      public static const CLICK_RESELECT:String = "CLICK_RESELECT";
      
      public static const COUNT_DOWN_OVER:String = "COUNT_DOWN_OVER";
      
      private static const MODE_COUNT:int = 1;
      
      private static const MODE_DELAY:int = 2;
      
      private static const MODE_CONFIRM_COUNT:int = 3;
      
      public static const REWARD_TYPE_CONQUER:int = 1;
      
      public static const REWARD_TYPE_SOULBATTLE:int = 2;
      
      public static const REWARD_TYPE_ADVENTURE_RISK:int = 3;
      
      public static const REWARD_TYPE_ADVENTURE_STORY:int = 4;
      
      public static var g_evaluateTime:int = 9;
      
      public static var g_rewardTime:int = 33000;
      
      public static var g_confirmTime:int = 10000;
      
      private static var g_instance:RewardControl;
      
      private var m_loadComplete:Boolean = false;
      
      private var m_tobeOpen:Boolean = false;
      
      private var m_data:RewardData;
      
      private var m_panel:RewardPanel;
      
      private var m_showSelfFrame:Boolean;
      
      private var m_callBackArr:Array;
      
      private var m_openCallBackArr:Array;
      
      private var m_countTime:int;
      
      private var m_delayTime:int;
      
      private var m_mode:int;
      
      private var m_showPlayerName:Boolean;
      
      private var m_rewardMode:int;
      
      private var m_toBeFlipArr:Array;
      
      private var m_rewardType:int;
      
      private var m_rewardHintPanel:RewardHintPanel;
      
      public function RewardControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("RewardControl是单例");
         }
         m_callBackArr = [];
         m_openCallBackArr = [];
         m_toBeFlipArr = [];
      }
      
      public static function getInstance() : RewardControl
      {
         if(!g_instance)
         {
            g_instance = new RewardControl();
         }
         return g_instance;
      }
      
      public function startLoading() : void
      {
         trace("开始奖励界面资源");
         UILoadControl.getInstance().target = this;
         Global.g_ResourcesManager.loadingSwf("RewardPanel",this);
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         var _loc2_:Function = null;
         trace("加载奖励界面资源完毕：");
         UILoadControl.getInstance().onComplete(this);
         this.m_loadComplete = true;
         if(this.m_tobeOpen)
         {
            this.m_tobeOpen = false;
            this.openPanel();
            for each(_loc2_ in this.m_openCallBackArr)
            {
               _loc2_();
            }
            m_openCallBackArr = [];
         }
      }
      
      public function onProgress(param1:Number) : void
      {
         UILoadControl.getInstance().onProgress(param1,this);
      }
      
      public function get loadComplete() : Boolean
      {
         return this.m_loadComplete;
      }
      
      public function openPanel() : void
      {
         var _loc2_:String = null;
         var _loc1_:Function = null;
         if(!this.m_loadComplete)
         {
            this.m_tobeOpen = true;
            this.startLoading();
         }
         else
         {
            if(!this.m_panel)
            {
               this.m_panel = new RewardPanel();
               initListener();
               for(_loc2_ in this.m_callBackArr)
               {
                  for each(_loc1_ in this.m_callBackArr[_loc2_] as Vector.<Function>)
                  {
                     this.m_panel.addEventListener(_loc2_,_loc1_);
                  }
               }
               this.m_callBackArr = [];
            }
            this.m_panel.setData(this.m_data);
            this.m_panel.show();
            trace("打开奖励界面！！");
         }
      }
      
      public function refreshData() : void
      {
         this.m_panel.setData(this.m_data);
      }
      
      private function initListener() : void
      {
         this.m_panel.addEventListener("CLICK_ITEM",onSendClickItem);
         this.m_panel.addEventListener("CLICK_CONFIRM",onSendConfirm);
         this.m_panel.addEventListener("CLICK_RESELECT",onSendReselect);
      }
      
      private function onSendClickItem(param1:ParameterEvent) : void
      {
         this.dispatchEvent(param1.clone());
      }
      
      private function onSendConfirm(param1:Event) : void
      {
         this.dispatchEvent(new Event("CLICK_CONFIRM"));
      }
      
      private function onSendReselect(param1:Event) : void
      {
         this.dispatchEvent(new Event("CLICK_RESELECT"));
      }
      
      public function set itemNumber(param1:int) : void
      {
         if(!this.m_data)
         {
            this.m_data = new RewardData();
         }
         this.m_data.itemNum = param1;
         if(this.m_panel)
         {
            this.m_panel.itemNumber = param1;
         }
      }
      
      public function resetItemData() : void
      {
         if(!this.m_data)
         {
            this.m_data = new RewardData();
         }
         else
         {
            this.m_data.clearItemData();
         }
      }
      
      public function pushRewardItem(param1:RewardItemData) : void
      {
         if(!this.m_data)
         {
            this.m_data = new RewardData();
         }
         this.m_data.itemVec.push(param1);
      }
      
      public function pushRewardItemAndFlip(param1:RewardItemData) : void
      {
         this.pushRewardItem(param1);
         if(this.m_panel && this.m_panel.appearOver)
         {
            this.m_panel.setData(this.m_data);
            this.m_panel.flipItem(param1._index,param1._doubleReward == 1);
         }
         else
         {
            this.m_toBeFlipArr.push(param1);
         }
         if(this.m_rewardType == 4)
         {
            if(param1._playerName == GameData.me.name)
            {
               this.setSelectCount(0);
            }
            this.stopCountDown();
            this.showConfirm();
            this.startConfirmCountDown(5000);
            this.addEventListener("CLICK_CONFIRM",onAdventureStoryConfirm);
         }
         else if(this.m_rewardType == 3)
         {
            if(param1._playerName == GameData.me.name)
            {
               this.setSelectCount(0);
            }
            this.addEventListener("CLICK_CONFIRM",onAdventureRiskConfirm);
         }
      }
      
      public function showDamageExtraReward() : void
      {
         var _loc6_:int = 0;
         var _loc3_:DamageData = null;
         var _loc1_:String = null;
         var _loc9_:String = null;
         var _loc7_:PromptMsgCanCallBack = null;
         var _loc4_:Array = null;
         var _loc8_:int = 0;
         var _loc5_:PropBaseData = null;
         var _loc2_:PassData = PassControl.getInstance().cachePassData;
         if(!_loc2_ || _loc2_.arrDamageRankReward.length == 0)
         {
            return;
         }
         var _loc10_:Array = PassControl.getInstance().follow.getDamageRank();
         _loc6_ = 0;
         while(_loc6_ < _loc10_.length)
         {
            _loc3_ = _loc10_[_loc6_];
            if(_loc3_ && _loc3_.roleData.id == GameData.me.id)
            {
               _loc1_ = _loc2_.arrDamageRankReward[_loc6_];
               _loc9_ = "根据排名,刚才你额外获得了";
               _loc7_ = new PromptMsgCanCallBack(_loc9_,"系统提示",3);
               _loc4_ = _loc1_.split(",");
               _loc8_ = 0;
               while(_loc8_ < _loc4_.length)
               {
                  _loc5_ = GameData.g_propList.getProp(_loc4_[_loc8_]);
                  _loc5_.curHeapNum = _loc4_[_loc8_ + 1];
                  _loc7_.pustProp(_loc5_);
                  _loc8_ += 2;
               }
               _loc7_.yesLabel = "确认";
               PromptWindowControl.getInstance().prompt(_loc7_);
            }
            _loc6_++;
         }
      }
      
      private function onAdventureStoryConfirm(param1:Event) : void
      {
         if(this.m_rewardType == 4)
         {
            this.closePanel();
            this.stopConfirmCountDown();
            this.removeEventListener("CLICK_CONFIRM",onAdventureStoryConfirm);
         }
      }
      
      private function onAdventureRiskConfirm(param1:Event) : void
      {
         if(this.m_rewardType == 3)
         {
            this.closePanel();
            this.stopConfirmCountDown();
            this.removeEventListener("CLICK_CONFIRM",onAdventureRiskConfirm);
         }
      }
      
      public function closePanel() : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.hide();
            this.showConfirm();
            this.showReselect();
            this.clear();
            trace("关闭奖励界面！！");
            if(CacheData.getInstance().checkLookBattleStory(RoomControl.getInstance().stateData.roomType) == 0)
            {
               Global.g_LocalEvents.dispatchEvent(new GameEvent("STORY_CLOSE_REWARD"));
            }
            else
            {
               LeavePassGuideControl.getInstance().showGuide();
            }
         }
      }
      
      public function isItemFlip(param1:int) : Boolean
      {
         if(param1 > this.m_data.itemNum)
         {
            return false;
         }
         return this.m_panel.isItemFlip(param1);
      }
      
      public function hideReselect() : void
      {
         this.m_panel.hideReselect();
      }
      
      public function hideConfirm() : void
      {
         this.m_panel.hideConfirm();
         this.stopConfirmCountDown();
      }
      
      public function showReselect() : void
      {
         this.m_panel.showReselect();
      }
      
      public function showConfirm() : void
      {
         this.m_panel.showConfirm();
         if(this.m_rewardType == 3)
         {
            this.m_panel.hideConfirm();
         }
         else
         {
            this.m_panel.confirmEnabled = true;
         }
      }
      
      public function setSelectCount(param1:int) : void
      {
         this.m_panel.setSelectCount(param1);
      }
      
      public function setStepCount(param1:int) : void
      {
         this.m_panel.resetStep(param1);
      }
      
      public function setReselectCount(param1:int) : void
      {
         this.m_panel.reselectCount = param1;
      }
      
      public function tryOpenPanel(param1:Function) : void
      {
         if(this.m_loadComplete)
         {
            this.openPanel();
            param1();
         }
         else
         {
            this.m_openCallBackArr.push(param1);
            this.openPanel();
         }
      }
      
      public function setRewardType(param1:int) : void
      {
         this.m_rewardType = param1;
         if(this.m_rewardType == 4)
         {
            this.stopCountDown();
         }
      }
      
      public function startCountDown(param1:int = 10000) : void
      {
         this.m_countTime = param1;
         this.m_mode = 1;
         this.m_panel.showCountDown();
         TweenControl.getInstance().addTween(this);
      }
      
      public function stopCountDown() : void
      {
         if(this.m_mode == 1)
         {
            this.m_countTime = 0;
            TweenControl.getInstance().removeTween(this);
            this.m_mode = 0;
         }
         this.m_panel.hideCountDown();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         if(this.m_mode == 1)
         {
            if(this.m_countTime < 0)
            {
               return;
            }
            this.m_countTime -= param1;
            if(this.m_countTime < 0)
            {
               this.m_countTime = 0;
               this.m_panel.hideCountDown();
               TweenControl.getInstance().removeTween(this);
               this.m_mode = 0;
               this.dispatchEvent(new Event("COUNT_DOWN_OVER"));
            }
            this.m_panel.countDown = this.m_countTime / 1000;
         }
         else if(this.m_mode == 2)
         {
            this.m_delayTime -= param1;
            if(this.m_delayTime < 0)
            {
               TweenControl.getInstance().removeTween(this);
               this.m_mode = 0;
               this.flipAll();
            }
         }
         else if(this.m_mode == 3)
         {
            if(this.m_countTime < 0)
            {
               return;
            }
            this.m_countTime -= param1;
            if(this.m_countTime < 0)
            {
               this.m_countTime = 0;
               TweenControl.getInstance().removeTween(this);
               this.m_mode = 0;
               this.onSendConfirm(null);
            }
            this.m_panel.confirmCountDown = this.m_countTime / 1000;
         }
         else
         {
            TweenControl.getInstance().removeTween(this);
         }
      }
      
      public function destroy() : void
      {
         TweenControl.getInstance().removeTween(this);
      }
      
      public function delayFlipAll() : void
      {
         this.m_mode = 2;
         this.m_delayTime = 500;
         TweenControl.getInstance().addTween(this);
      }
      
      private function flipAll() : void
      {
         var _loc1_:int = 0;
         this.m_panel.setData(this.m_data);
         _loc1_ = 1;
         while(_loc1_ <= this.m_data.itemNum)
         {
            if(!this.isItemFlip(_loc1_))
            {
               this.m_panel.flipItem(_loc1_);
            }
            _loc1_++;
         }
         this.showConfirm();
         this.startConfirmCountDown(g_confirmTime);
         this.showReselect();
      }
      
      public function set showSelfFrame(param1:Boolean) : void
      {
         this.m_showSelfFrame = param1;
      }
      
      public function get showSelfFrame() : Boolean
      {
         return this.m_showSelfFrame;
      }
      
      public function isPopUp() : Boolean
      {
         if(this.m_panel)
         {
            return this.m_panel.isPopUp;
         }
         return false;
      }
      
      public function get showPlayerName() : Boolean
      {
         return m_showPlayerName;
      }
      
      public function set showPlayerName(param1:Boolean) : void
      {
         m_showPlayerName = param1;
      }
      
      public function shuffle() : void
      {
         this.hideConfirm();
         this.hideReselect();
         this.m_panel.shuffle();
      }
      
      public function startConfirmCountDown(param1:int) : void
      {
         this.m_countTime = param1;
         this.m_mode = 3;
         this.m_panel.hideCountDown();
         TweenControl.getInstance().addTween(this);
      }
      
      public function stopConfirmCountDown() : void
      {
         if(this.m_mode == 3)
         {
            this.m_countTime = 0;
            TweenControl.getInstance().removeTween(this);
            this.m_mode = 0;
         }
      }
      
      public function clear() : void
      {
         TweenControl.getInstance().removeTween(this);
         if(this.m_panel)
         {
            this.m_panel.hide();
         }
         this.m_mode = 0;
         this.m_toBeFlipArr = [];
      }
      
      public function get toBeFlipArr() : Array
      {
         return this.m_toBeFlipArr;
      }
      
      public function clearToBeFlipArr() : void
      {
         this.m_toBeFlipArr = [];
      }
      
      public function showRewardHint(param1:PropBaseData, param2:String = "隐藏关卡挑战成功！") : void
      {
         if(!this.m_rewardHintPanel)
         {
            this.m_rewardHintPanel = new RewardHintPanel();
         }
         m_rewardHintPanel.setItem(param1,param2);
         m_rewardHintPanel.show();
      }
   }
}

