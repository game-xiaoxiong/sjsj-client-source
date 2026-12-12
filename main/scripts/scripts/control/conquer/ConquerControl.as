package control.conquer
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.buff.BuffControl;
   import control.buff.client.BuffLimitActionWhenPK;
   import control.sceneAnimation.SceneAnimationControl;
   import data.GameData;
   import data.conquer.ConquerConfig;
   import data.conquer.ConquerData;
   import data.conquer.OneConquerPass;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import event.LocalEvent;
   import event.ParameterEvent;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import net.protocol.conquer.Send;
   import net.protocol.map.Send;
   import ui.conquer.ConquerChoosePanel;
   import ui.conquer.ConquerEvaluateMask;
   import ui.evaluate.EvaluateControl;
   import ui.evaluate.EvaluateData;
   import ui.loading.FightLoadingControl;
   import ui.newReward.RewardControl;
   import ui.newReward.RewardItemData;
   
   public class ConquerControl
   {
      
      private static const STATE_NA:int = 0;
      
      private static const STATE_WAITING_REWARD:int = 1;
      
      private static const STATE_WAITING_KILLING:int = 2;
      
      private static const CONQUER_PASS_ID:int = 900001;
      
      private static var g_instance:ConquerControl;
      
      public static var m_type:int = 1;
      
      private var m_tobeOpen:Boolean;
      
      private var m_data:ConquerData;
      
      private var m_config:ConquerConfig;
      
      private var m_inConquer:Boolean;
      
      private var m_limitBuff:BuffLimitActionWhenPK;
      
      private var m_rewardVec:Vector.<PropBaseData>;
      
      private var m_rewardGotNum:int;
      
      private var m_state:int;
      
      private var m_evaluateData:EvaluateData;
      
      private var m_hasGetReward:Boolean;
      
      private var m_hasGetEvaluate:Boolean;
      
      private var m_evaluateMask:ConquerEvaluateMask;
      
      private var m_choosePanel:ConquerChoosePanel;
      
      public function ConquerControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("ConquerControl是单例");
         }
         m_data = new ConquerData();
         m_config = new ConquerConfig();
         m_limitBuff = new BuffLimitActionWhenPK(GameData.me);
         m_evaluateData = new EvaluateData([1,2,0,4],false,false,false);
         m_choosePanel = new ConquerChoosePanel();
      }
      
      public static function getInstance() : ConquerControl
      {
         if(!g_instance)
         {
            g_instance = new ConquerControl();
         }
         return g_instance;
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         if(staticCFG.currentFightArea != 4)
         {
            Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
            this.resetData();
            m_choosePanel.readyToUpdateWhenMainData();
         }
         if(this.m_state == 2)
         {
            this.showEvaluate();
         }
      }
      
      public function openChoosePanel() : void
      {
         m_choosePanel.show();
      }
      
      public function openPanel(param1:Boolean = false, param2:Boolean = true, param3:int = 0) : void
      {
         if(param3 != 0)
         {
            m_type = param3;
         }
         if(ConquerResourceControl.getInstance().complete)
         {
            ConquerViewControl.getInstance().openPanel(this.m_data,param1,param2);
            initListener();
            BuffControl.getInstance().addClientBuff(m_limitBuff,GameData.g_id);
         }
         else
         {
            this.m_tobeOpen = true;
            this.startLoading();
         }
      }
      
      private function initListener() : void
      {
         Global.g_LocalEvents.addEventListener("CONQUER_RETURN",onConquerReturn);
         Global.g_LocalEvents.addEventListener("CONQUER_START_GAME",onConquerStartGame);
      }
      
      private function removeAllListener() : void
      {
         Global.g_LocalEvents.removeEventListener("CONQUER_RETURN",onConquerReturn);
         Global.g_LocalEvents.removeEventListener("CONQUER_START_GAME",onConquerStartGame);
      }
      
      private function onConquerReturn(param1:LocalEvent) : void
      {
         if(this.m_inConquer)
         {
            net.protocol.conquer.Send.sendExitConquer();
            this.closePanel();
         }
         else
         {
            this.closePanel();
         }
         m_inConquer = false;
         this.m_data.reset();
      }
      
      private function onConquerStartGame(param1:LocalEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = param1.Parameter[0] as int;
         if(_loc2_ == 1)
         {
            net.protocol.conquer.Send.sendEnterConquer(m_type);
         }
         else
         {
            _loc4_ = _loc2_;
            _loc3_ = 1;
            while(_loc3_ < this.m_data.conquerLevel)
            {
               _loc4_ -= _loc3_;
               _loc3_++;
            }
            net.protocol.conquer.Send.sendSelectSoul(_loc4_,_loc2_);
         }
      }
      
      public function closePanel() : void
      {
         ConquerViewControl.getInstance().closePanel();
         removeAllListener();
         BuffControl.getInstance().removeBuff(GameData.g_id,this.m_limitBuff.id);
      }
      
      public function startLoading() : void
      {
         ConquerResourceControl.getInstance().startLoading();
         Global.g_LocalEvents.addEventListener("CONQUER_RESOURCE_LOADING_COMPLETE",onLoadingComplete);
      }
      
      private function onLoadingComplete(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("CONQUER_RESOURCE_LOADING_COMPLETE",onLoadingComplete);
         if(this.m_tobeOpen)
         {
            this.openPanel(false);
         }
      }
      
      public function receiveSelectSoulResult(param1:int) : void
      {
         var _loc3_:int = 0;
         FightLoadingControl.getInstance().type = 1;
         FightLoadingControl.getInstance().start(null);
         var _loc2_:int = 0;
         _loc3_ = 1;
         while(_loc3_ < this.m_data.conquerLevel)
         {
            _loc2_ += _loc3_;
            _loc3_++;
         }
         if(this.m_data.conquerLevel != 1)
         {
            net.protocol.map.Send.activeInstanceArea();
         }
         else
         {
            if(m_type == 1)
            {
               GameData.g_comPassList.onPassPass(900001);
            }
            else if(m_type == 2)
            {
               GameData.g_comPassList.onPassPass(910001);
            }
            Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
         }
         if(this.m_data.conquerLevel < 5)
         {
            this.m_data.conquerLevel++;
            this.m_data.chosedPass.push(_loc2_ + param1 - 1);
         }
         else
         {
            this.m_data.complete = true;
         }
         this.closePanel();
         m_inConquer = true;
      }
      
      public function receiveTimeOut() : void
      {
         FightLoadingControl.getInstance().type = 1;
         FightLoadingControl.getInstance().start(null);
         if(this.m_data.conquerLevel == 1)
         {
            this.m_data.chosedPass[this.m_data.conquerLevel - 1] = 0;
         }
         else
         {
            this.m_data.chosedPass[this.m_data.conquerLevel - 1] = this.m_data.chosedPass[this.m_data.conquerLevel - 2] + this.m_data.conquerLevel - 1;
         }
         if(this.m_data.conquerLevel < 5)
         {
            this.m_data.conquerLevel++;
         }
         else
         {
            this.m_data.complete = true;
         }
         this.closePanel();
      }
      
      public function onKillOne() : void
      {
         if(!this.m_data.complete)
         {
            this.openPanel(true);
         }
         else
         {
            this.openPanel(true,false);
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("CLOSE_REVIVAL"));
            Global.g_LocalEvents.addEventListener("CONQUER_KILLING_ANIMATION_END",onKillingAnimationEnd);
         }
      }
      
      public function onKillingAnimationEnd(param1:LocalEvent) : void
      {
         switch(this.m_state)
         {
            case 0:
               this.m_state = 1;
               break;
            case 1:
               break;
            case 2:
               this.showEvaluate();
         }
      }
      
      public function onGetReward(param1:Vector.<PropBaseData>, param2:int) : void
      {
         m_rewardGotNum = 0;
         this.m_hasGetReward = true;
         this.m_rewardVec = param1;
         this.m_data.reset();
      }
      
      public function getEvaluateData(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int, param7:int, param8:int, param9:int, param10:int, param11:int, param12:int, param13:int) : void
      {
         m_evaluateData.setEnergy(param11,param12,param13);
         m_evaluateData.setItem(1,param5,param6);
         m_evaluateData.setItem(2,param7,param8);
         m_evaluateData.setItem(0,param3,param4);
         m_evaluateData.setItem(4,param1,param2);
         if(param10 > 6)
         {
            param10 = 6;
         }
         if(param10 < 1 && param10 != -1)
         {
            param10 = 1;
         }
         m_evaluateData.totalEvaluate = param10;
         this.m_hasGetEvaluate = true;
         switch(this.m_state)
         {
            case 0:
               if(SceneAnimationControl.getInstance().state != 1)
               {
                  this.showEvaluate();
               }
               else
               {
                  this.m_state = 2;
               }
               break;
            case 1:
               this.showEvaluate();
         }
      }
      
      private function showEvaluate() : void
      {
         this.m_state = 0;
         if(this.m_hasGetEvaluate)
         {
            EvaluateControl.getInstance().data = m_evaluateData;
            RewardControl.getInstance().resetItemData();
            RewardControl.getInstance().itemNumber = 8;
            RewardControl.getInstance().showSelfFrame = false;
            Global.g_LocalEvents.addEventListener("EVALUATE_PANEL_CLOSE",evaluateEndAndShowReward);
         }
      }
      
      private function evaluateEndAndShowReward(param1:LocalEvent) : void
      {
         this.m_hasGetEvaluate = false;
         if(this.m_evaluateMask)
         {
            this.m_evaluateMask.hide();
         }
         Global.g_LocalEvents.removeEventListener("EVALUATE_PANEL_CLOSE",evaluateEndAndShowReward);
         if(this.m_hasGetReward && this.m_rewardVec.length > 0)
         {
            RewardControl.getInstance().setRewardType(1);
            this.m_hasGetReward = false;
            RewardControl.getInstance().tryOpenPanel(onRewardPanelOpen);
         }
         else
         {
            net.protocol.conquer.Send.sendExitConquer();
         }
      }
      
      private function onRewardPanelOpen() : void
      {
         RewardControl.getInstance().setSelectCount(this.m_rewardVec.length);
         RewardControl.getInstance().hideConfirm();
         RewardControl.getInstance().hideReselect();
         RewardControl.getInstance().startCountDown(RewardControl.g_rewardTime);
         RewardControl.getInstance().addEventListener("COUNT_DOWN_OVER",onClientRequestReward);
         RewardControl.getInstance().addEventListener("CLICK_CONFIRM",onClickConfirm);
         RewardControl.getInstance().addEventListener("CLICK_ITEM",onClickItem);
      }
      
      private function onClickConfirm(param1:Event) : void
      {
         this.closeReward();
         RewardControl.getInstance().removeEventListener("CLICK_CONFIRM",onClickConfirm);
         RewardControl.getInstance().removeEventListener("CLICK_ITEM",onClickItem);
      }
      
      private function onClickItem(param1:ParameterEvent) : void
      {
         var _loc2_:int = int(param1.Parameter[0]);
         trace("点击到了奖励物品：_index[",_loc2_,"]");
         if(!RewardControl.getInstance().isItemFlip(_loc2_))
         {
            this.flipReward(_loc2_);
         }
      }
      
      private function flipReward(param1:int) : void
      {
         var _loc2_:RewardItemData = null;
         if(this.m_rewardGotNum >= this.m_rewardVec.length)
         {
            return;
         }
         _loc2_ = new RewardItemData();
         _loc2_._propData = this.m_rewardVec[this.m_rewardGotNum];
         this.m_rewardGotNum++;
         _loc2_._index = param1;
         RewardControl.getInstance().pushRewardItemAndFlip(_loc2_);
         var _loc3_:int = this.m_rewardVec.length - this.m_rewardGotNum;
         RewardControl.getInstance().setSelectCount(_loc3_);
         if(_loc3_ == 0)
         {
            RewardControl.getInstance().showConfirm();
            RewardControl.getInstance().stopCountDown();
            RewardControl.getInstance().startConfirmCountDown(10000);
         }
      }
      
      public function onServerRequestReward() : void
      {
         RewardControl.getInstance().clear();
         RewardControl.getInstance().closePanel();
         net.protocol.conquer.Send.sendExitConquer();
      }
      
      public function onClientRequestReward(param1:Event) : void
      {
         var _loc2_:int = 1;
         RewardControl.getInstance().removeEventListener("COUNT_DOWN_OVER",onClientRequestReward);
         while(this.m_rewardGotNum < this.m_rewardVec.length && _loc2_ <= 8)
         {
            _loc2_;
            while(_loc2_ <= 8)
            {
               if(!RewardControl.getInstance().isItemFlip(_loc2_))
               {
                  this.flipReward(_loc2_);
                  _loc2_++;
                  break;
               }
               _loc2_++;
            }
         }
         RewardControl.getInstance().setSelectCount(0);
         RewardControl.getInstance().showConfirm();
         RewardControl.getInstance().startConfirmCountDown(10000);
      }
      
      private function closeReward() : void
      {
         var _loc1_:Timer = new Timer(300,1);
         _loc1_.addEventListener("timerComplete",onTimerComplete);
         _loc1_.start();
         net.protocol.conquer.Send.sendGetReward();
         RewardControl.getInstance().closePanel();
      }
      
      private function onTimerComplete(param1:TimerEvent) : void
      {
         (param1.target as Timer).stop();
         (param1.target as Timer).removeEventListener("timerComplete",onTimerComplete);
         RewardControl.getInstance().removeEventListener("COUNT_DOWN_OVER",onClientRequestReward);
         net.protocol.conquer.Send.sendExitConquer();
      }
      
      public function resetData() : void
      {
         this.m_data.reset();
      }
      
      public function get config() : ConquerConfig
      {
         return this.m_config;
      }
      
      public function getMapId(param1:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:int = 1;
         _loc4_ = 0;
         while(_loc4_ < param1)
         {
            _loc3_ += _loc4_;
            _loc4_++;
         }
         var _loc2_:OneConquerPass = this.m_config.getOneConquerPassBYidAndType(_loc3_,m_type);
         return _loc2_.sceneId;
      }
   }
}

