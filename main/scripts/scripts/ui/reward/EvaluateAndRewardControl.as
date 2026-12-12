package ui.reward
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.sceneAnimation.SceneAnimationControl;
   import data.GameData;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import data.reward.REWARD_DATA;
   import event.GameEvent;
   import event.LocalEvent;
   import event.ParameterEvent;
   import event.RewardEvent;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import net.protocol.map.Send;
   import net.protocol.pass.Send;
   import ui.PopUpControl;
   import ui.adventure.AdventureMapContorl;
   import ui.evaluate.EvaluateControl;
   import ui.evaluate.EvaluateData;
   import ui.newReward.RewardControl;
   import ui.newReward.RewardItemData;
   
   public final class EvaluateAndRewardControl extends EventDispatcher
   {
      
      private static var g_instance:EvaluateAndRewardControl;
      
      private var m_complete:Boolean = true;
      
      private var m_rewardData:REWARD_DATA;
      
      private var m_itemReward:NewItemRewardPanel;
      
      private var m_buyGamePoint:PanelBuyGamePoint;
      
      public var m_teamProDataMap:Object = {};
      
      public function EvaluateAndRewardControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例获取");
         }
      }
      
      public static function getInstance() : EvaluateAndRewardControl
      {
         if(!g_instance)
         {
            g_instance = new EvaluateAndRewardControl();
         }
         return g_instance;
      }
      
      public function OpenOrCloseBuyGamePoint() : void
      {
         if(this.m_buyGamePoint == null || this.m_buyGamePoint.isPopUp == false)
         {
            this.OpenBuyGamePoint();
         }
         else
         {
            this.CloseBuyGamePoint();
         }
      }
      
      public function OpenBuyGamePoint() : void
      {
         if(this.m_buyGamePoint == null)
         {
            this.m_buyGamePoint = new PanelBuyGamePoint();
         }
         m_buyGamePoint.layer = 9;
         m_buyGamePoint.refreshText();
         this.m_buyGamePoint.x = (1000 - this.m_buyGamePoint.width) / 2;
         this.m_buyGamePoint.y = (560 - this.m_buyGamePoint.height) / 2;
         PopUpControl.addPopUp(this.m_buyGamePoint,null,true);
      }
      
      public function refreshCard() : void
      {
         if(this.m_itemReward)
         {
            this.m_itemReward.refreshCard();
         }
      }
      
      public function CloseBuyGamePoint() : void
      {
         if(this.m_buyGamePoint)
         {
            PopUpControl.removePopUp(m_buyGamePoint);
         }
      }
      
      public function CloseItemReward() : void
      {
         if(this.m_itemReward && this.m_itemReward.isPopUp == true)
         {
            m_itemReward.isPopUp = false;
            Global.g_LocalEvents.dispatchEvent(new GameEvent("GUIDE_CLOSE_REWARD_PANEL"));
            this.m_complete = true;
            Global.g_SceneManager.removeChildFromScene(m_itemReward,8);
            m_itemReward.destroy();
            m_itemReward = null;
            this.CloseBuyGamePoint();
            net.protocol.pass.Send.sendGetPassReward();
         }
      }
      
      public function showNewRewardPanel(param1:REWARD_DATA) : void
      {
         m_rewardData = param1;
         if(SceneAnimationControl.getInstance().state != 2)
         {
            Global.g_LocalEvents.addEventListener("SLOW_DOWN_ANIMATION_OVER",onAnimationOver);
         }
         else
         {
            onAnimationOver(null);
         }
      }
      
      private function onAnimationOver(param1:LocalEvent) : void
      {
         var _loc2_:EvaluateData = null;
         Global.g_LocalEvents.removeEventListener("SLOW_DOWN_ANIMATION_OVER",onAnimationOver);
         var _loc4_:Array = [1,0,2,3];
         var _loc5_:Boolean = false;
         var _loc3_:Boolean = false;
         if(m_rewardData.wineNum > 0)
         {
            _loc5_ = true;
         }
         if(m_rewardData.newHunterSoulName != "")
         {
            _loc3_ = true;
         }
         if(staticCFG.currentFightArea == 3)
         {
            _loc2_ = new EvaluateData(_loc4_,_loc5_,_loc3_,false);
         }
         else
         {
            _loc2_ = new EvaluateData(_loc4_,_loc5_,_loc3_,true);
         }
         _loc2_.modeDescribe = "<font color=\'#ffff00\' size=\'20\'><b>" + m_rewardData.newHunterSoulName + "</b></font>猎魂模式开启";
         _loc2_.itemNum = m_rewardData.wineNum;
         _loc2_.itemId = 6;
         _loc2_.setItem(1,m_rewardData.passTime,m_rewardData.score_time);
         _loc2_.setItem(0,m_rewardData.hurtNum,m_rewardData.score_hit);
         _loc2_.setItem(2,m_rewardData.hitNum,m_rewardData.score_hitnum);
         _loc2_.setItem(3,m_rewardData.deathNum,m_rewardData.score_death);
         _loc2_.setEnergy(m_rewardData.base_exp,m_rewardData.evaluate_exp,m_rewardData.team_exp);
         _loc2_.totalEvaluate = m_rewardData.score_sum;
         EvaluateControl.getInstance().data = _loc2_;
         Global.g_LocalEvents.addEventListener("EVALUATE_PANEL_CLOSE",onEvaluateClose);
         m_rewardData.resetNewHunterScene();
      }
      
      private function onEvaluateClose(param1:LocalEvent) : void
      {
         AdventureMapContorl.ADVENTURE_MAP_TYPE = 0;
         RewardControl.getInstance().resetItemData();
         RewardControl.getInstance().itemNumber = 4;
         RewardControl.getInstance().setRewardType(2);
         Global.g_LocalEvents.removeEventListener("EVALUATE_PANEL_CLOSE",onEvaluateClose);
         if(GameData.g_rewardData.hasSelected)
         {
            RewardControl.getInstance().closePanel();
            return;
         }
         RewardControl.getInstance().tryOpenPanel(onRewardPanelOpen);
      }
      
      private function onRewardPanelOpen() : void
      {
         if(GameData.g_rewardData.hasSelected)
         {
            RewardControl.getInstance().closePanel();
            return;
         }
         RewardControl.getInstance().setSelectCount(1);
         RewardControl.getInstance().setReselectCount(GameData.me.gamePoint + GameData.me.vipReward);
         RewardControl.getInstance().hideConfirm();
         RewardControl.getInstance().hideReselect();
         RewardControl.getInstance().startCountDown(RewardControl.g_rewardTime);
         RewardControl.getInstance().addEventListener("COUNT_DOWN_OVER",onCountDownOver);
         RewardControl.getInstance().addEventListener("CLICK_CONFIRM",onClickConfirm);
         RewardControl.getInstance().addEventListener("CLICK_RESELECT",onClickReselect);
         RewardControl.getInstance().addEventListener("CLICK_ITEM",onClickItem);
         Global.g_LocalEvents.addEventListener(RewardEvent.openRewardBox,openRewardBox);
      }
      
      public function onCountDownOver(param1:Event) : void
      {
         RewardControl.getInstance().removeEventListener("COUNT_DOWN_OVER",onCountDownOver);
         RewardControl.getInstance().stopCountDown();
         net.protocol.pass.Send.sendPassReward(0);
      }
      
      private function onClickReselect(param1:Event) : void
      {
         if(GameData.me.gamePoint + GameData.me.vipReward > 0)
         {
            net.protocol.pass.Send.sendReqRepick();
            RewardControl.getInstance().shuffle();
            RewardControl.getInstance().setStepCount(0);
            RewardControl.getInstance().setSelectCount(1);
            RewardControl.getInstance().setReselectCount(GameData.me.gamePoint + GameData.me.vipReward - 1);
         }
      }
      
      private function openRewardBox(param1:RewardEvent) : void
      {
         var _loc2_:PropBaseData = null;
         var _loc3_:RewardItemData = null;
         var _loc5_:int = 0;
         var _loc4_:Array = GameData.g_rewardData.itemList;
         trace("奖励盒中一共有",_loc4_.length,"个物品！！");
         RewardControl.getInstance().resetItemData();
         RewardControl.getInstance().showSelfFrame = true;
         _loc5_ = 0;
         while(_loc5_ < GameData.g_rewardData.itemFlag.length)
         {
            _loc3_ = new RewardItemData();
            _loc2_ = _loc4_[_loc5_];
            _loc3_._propData = _loc2_;
            _loc3_._index = _loc5_ + 1;
            if(GameData.g_rewardData.itemFlag[_loc5_] == 1)
            {
               _loc3_._playerName = GameData.me.name;
               RewardControl.getInstance().pushRewardItemAndFlip(_loc3_);
               RewardControl.getInstance().delayFlipAll();
               RewardControl.getInstance().setSelectCount(0);
            }
            else
            {
               _loc3_._playerName = "";
               RewardControl.getInstance().pushRewardItem(_loc3_);
            }
            _loc5_++;
         }
      }
      
      private function onClickConfirm(param1:Event) : void
      {
         RewardControl.getInstance().removeEventListener("COUNT_DOWN_OVER",onCountDownOver);
         Global.g_LocalEvents.removeEventListener(RewardEvent.openRewardBox,openRewardBox);
         RewardControl.getInstance().removeEventListener("CLICK_CONFIRM",onClickConfirm);
         RewardControl.getInstance().removeEventListener("CLICK_ITEM",onClickItem);
         RewardControl.getInstance().removeEventListener("CLICK_RESELECT",onClickReselect);
         net.protocol.pass.Send.sendGetPassReward();
         RewardControl.getInstance().closePanel();
         trace("领奖之后请求离开副本");
         if(staticCFG.currentFightArea == 3 || staticCFG.currentFightArea == 8)
         {
            net.protocol.map.Send.leaveInstance();
         }
      }
      
      private function onClickItem(param1:ParameterEvent) : void
      {
         RewardControl.getInstance().stopCountDown();
         net.protocol.pass.Send.sendPassReward(param1.Parameter - 1);
      }
      
      public function setDamageInfo(param1:Array) : void
      {
      }
      
      public function get rewardData() : REWARD_DATA
      {
         return this.m_rewardData;
      }
      
      public function get complete() : Boolean
      {
         return this.m_complete;
      }
      
      public function clear() : void
      {
         if(staticCFG.GameArea != 1)
         {
            return;
         }
      }
      
      public function destroy() : void
      {
         this.clear();
      }
      
      public function cacheTeamData(param1:REWARD_DATA) : void
      {
         var _loc2_:PlayerData = null;
         var _loc3_:int = 0;
         m_teamProDataMap = {};
         _loc3_ = 0;
         while(_loc3_ < param1.memberDamageOutput.length)
         {
            _loc2_ = GameData.g_playerList.getPlayer(m_rewardData.memberDamageOutput[_loc3_]["playerId"]);
            m_teamProDataMap[_loc2_.id] = {
               "soulID":_loc2_.soulID,
               "name":_loc2_.name
            };
            _loc3_++;
         }
      }
   }
}

