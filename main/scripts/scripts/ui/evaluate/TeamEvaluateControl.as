package ui.evaluate
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.pass.PassControl;
   import control.room.RoomControl;
   import event.LocalEvent;
   import event.ParameterEvent;
   import flash.events.Event;
   import flash.utils.getTimer;
   import func.kingdom.kingdomAttack.KingdomAttackControl;
   import module.ModuleWithProgressBar;
   import net.protocol.adventure.Send;
   import net.protocol.map.Send;
   import newFunc.qiHunPass.QiHunPassControl;
   import ui.newReward.RewardControl;
   import ui.room.prepareFight.PrepareFightControl;
   
   public class TeamEvaluateControl extends ModuleWithProgressBar
   {
      
      public static const TIME_REWARD_TOTAL:int = 16000;
      
      public static const TIME_REWARD_END:int = 3000;
      
      public static const TIME_STATE_HURTCOUNT:int = 0;
      
      public static const TIME_STATE_PASSTIME:int = 1;
      
      public static const TIME_STATE_DOUBLEHIT:int = 2;
      
      public static const TIME_STATE_PLAYER:int = 3;
      
      public static const TIME_STATE_TOTALEVALUATE:int = 4;
      
      public static const TIME_STATE_COUNTDOWN:int = 5;
      
      public static const TIME_STATE_TOTALCOUNT:int = 6;
      
      private static var g_instance:TeamEvaluateControl;
      
      public static const TIME_ARR:Array = [2400,500,2200,4000];
      
      public static const SCORE_ARR:Array = ["","evaluate1","evaluate2","evaluate3","evaluate4","evaluate5","evaluate6","evaluate7"];
      
      private var m_data:TeamEvaluateData;
      
      private var m_panel:TeamEvaluatePanel;
      
      private var m_tobeOpen:Boolean;
      
      private var m_adventureStartTime:int;
      
      public var showReward:Boolean = true;
      
      public var memberRelationMarkData:Array;
      
      public function TeamEvaluateControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("TeamEvaluateControl是单例");
         }
      }
      
      public static function getInstance() : TeamEvaluateControl
      {
         if(!g_instance)
         {
            g_instance = new TeamEvaluateControl();
         }
         return g_instance;
      }
      
      public function get evaluateData() : TeamEvaluateData
      {
         return this.m_data;
      }
      
      public function set evaluateData(param1:TeamEvaluateData) : void
      {
         this.m_data = param1;
      }
      
      public function startLoading() : void
      {
         this.loadSwf("TeamEvaluatePanel",true);
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         initName();
         if(this.m_tobeOpen)
         {
            this.openPanel();
         }
      }
      
      private function initName() : void
      {
         this.m_panel = new TeamEvaluatePanel();
      }
      
      override public function openPanel() : void
      {
         if(this.m_isComplete)
         {
            this.m_panel.show();
            this.m_panel.play();
            if(this.memberRelationMarkData)
            {
               this.m_panel.refreshPlayerMark();
            }
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("EVALUATE_PANEL_OPEN"));
         }
         else
         {
            this.m_tobeOpen = true;
            if(!this.m_isLoading)
            {
               this.startLoading();
            }
         }
      }
      
      public function refreshMemberRelationMark(param1:Array) : void
      {
         this.memberRelationMarkData = param1;
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.refreshPlayerMark();
         }
      }
      
      public function initData(param1:TeamEvaluateData) : void
      {
         this.m_data = param1;
      }
      
      public function showAdventureEvaluate() : void
      {
         if(PassControl.getInstance().cachePassData.id == 117501)
         {
            KingdomAttackControl.getInstance().showEvaluate(net.protocol.map.Send.leaveInstance);
            return;
         }
         if(PassControl.getInstance().cachePassData.id == 181852 || PassControl.getInstance().cachePassData.id == 182342 || QiHunPassControl.getInstance().isQiHunPassId(PassControl.getInstance().cachePassData.id))
         {
            return;
         }
         this.openPanel();
         Global.g_LocalEvents.addEventListener("EVALUATE_PANEL_CLOSE",onAdventureEvaluateClose);
         Global.g_LocalEvents.addEventListener("TEAM_EVALUATE_PANEL_CLOSE",onAdventureEvaluateClose);
         m_adventureStartTime = getTimer();
         RewardControl.getInstance().resetItemData();
      }
      
      private function onAdventureEvaluateClose(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("TEAM_EVALUATE_PANEL_CLOSE",onAdventureEvaluateClose);
         if(staticCFG.currentFightArea == 0)
         {
            return;
         }
         if(staticCFG.currentFightArea == 9)
         {
            trace("请求离开兵贵神速");
            net.protocol.map.Send.leaveInstance();
            return;
         }
         if(staticCFG.currentFightArea == 10)
         {
            PrepareFightControl.getInstance().openEvaluatePanel();
            return;
         }
         if(!this.showReward)
         {
            trace("请求离开副本");
            net.protocol.map.Send.leaveInstance();
            return;
         }
         RewardControl.getInstance().itemNumber = 8;
         RewardControl.getInstance().showPlayerName = true;
         RewardControl.getInstance().tryOpenPanel(onRewardPanelOpen);
      }
      
      private function onRewardPanelOpen() : void
      {
         var _loc1_:int = 0;
         RewardControl.getInstance().setSelectCount(1);
         RewardControl.getInstance().hideConfirm();
         RewardControl.getInstance().hideReselect();
         if(RoomControl.getInstance().checkCurrentType() == 1)
         {
            RewardControl.getInstance().setRewardType(4);
         }
         else
         {
            RewardControl.getInstance().setRewardType(3);
            _loc1_ = 16000 - getTimer() + this.m_adventureStartTime;
            if(_loc1_ > 16000)
            {
               _loc1_ = 16000;
            }
            else if(_loc1_ < 3000)
            {
               _loc1_ = 3000;
            }
            RewardControl.getInstance().startCountDown(_loc1_);
            RewardControl.getInstance().addEventListener("COUNT_DOWN_OVER",onShowConfirm);
         }
         RewardControl.getInstance().addEventListener("CLICK_ITEM",onClickItem);
      }
      
      private function onClickItem(param1:ParameterEvent) : void
      {
         var _loc2_:int = int(param1.Parameter[0]);
         trace("点击到了奖励物品：_index[",_loc2_,"]");
         if(!RewardControl.getInstance().isItemFlip(_loc2_))
         {
            net.protocol.adventure.Send.requestFlipReward(_loc2_);
         }
      }
      
      private function onShowConfirm(param1:Event) : void
      {
         RewardControl.getInstance().showConfirm();
         RewardControl.getInstance().removeEventListener("CLICK_ITEM",onClickItem);
         RewardControl.getInstance().removeEventListener("COUNT_DOWN_OVER",onShowConfirm);
      }
      
      public function clear() : void
      {
         if(this.m_panel)
         {
            this.m_panel.hide();
            this.memberRelationMarkData = null;
            RewardControl.getInstance().removeEventListener("COUNT_DOWN_OVER",onShowConfirm);
            Global.g_LocalEvents.removeEventListener("EVALUATE_PANEL_CLOSE",onAdventureEvaluateClose);
            RewardControl.getInstance().removeEventListener("CLICK_ITEM",onClickItem);
         }
      }
   }
}

