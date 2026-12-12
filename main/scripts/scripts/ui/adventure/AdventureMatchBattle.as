package ui.adventure
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.room.RoomControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import event.GameEvent;
   import event.ParameterEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.adventure.Send;
   import ui.profile.PKClock;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   
   public class AdventureMatchBattle
   {
      
      private var m_mcView:MovieClip;
      
      private var m_startGameBtn:F_button;
      
      private var m_cancelGameBtn:F_button;
      
      private var m_isMatching:Boolean;
      
      private var m_mcTime:PKClock;
      
      public function AdventureMatchBattle(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initView();
      }
      
      private function initView() : void
      {
         m_startGameBtn = new F_button(m_mcView["fla_txtKaiShiYouXi"]);
         m_startGameBtn.enabled = false;
         m_cancelGameBtn = new F_button(m_mcView["fla_btnCancel"]);
         var _loc1_:MovieClip = m_mcView["fla_mcTime"];
         m_mcTime = new PKClock(_loc1_,"SJ_PK_Number_Count");
         m_mcTime.visible = false;
         _loc1_.mouseChildren = false;
         _loc1_.mouseEnabled = false;
         m_startGameBtn.addEventListener("click",onStartGame);
         m_cancelGameBtn.addEventListener("click",onCancelGame);
         Global.g_LocalEvents.addEventListener("ADVENTURE_MATCH_BATTLE",onTargetChange);
      }
      
      public function setVisible(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         m_mcView.visible = param1;
         if(param1)
         {
            RoomControl.getInstance().requestLeaveRoom();
            this.comeInRoom();
         }
         else
         {
            _loc2_ = AdventureMapContorl.getInstance().isRequestMatch;
            if(_loc2_)
            {
               onCancelGame(null);
            }
         }
      }
      
      public function onCancelGame(param1:MouseEvent = null) : void
      {
         Send.requestCancelMatch();
      }
      
      private function onStartGame(param1:MouseEvent) : void
      {
         var _loc2_:AdventureData = AdventureModel.getInstance().curTarget;
         if(_loc2_.vit > GameData.me.nowVit)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("活力值不足");
            return;
         }
         var _loc3_:int = RoomControl.getInstance().stateData.roomType;
         if(!RoomControl.getInstance().checkLevelEnough(_loc3_,true))
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("等级不足");
            return;
         }
         if(!RoomControl.getInstance().checkGPEnough(_loc3_))
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("GP不足");
            return;
         }
         if(!RoomControl.getInstance().checkTime(_loc3_))
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("开启时间：" + AdventureMapContorl.getInstance().getActivityTimeDesc(_loc3_));
            return;
         }
         Send.requestMatch(_loc3_);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS",exitToWorld);
      }
      
      private function comeInRoom() : void
      {
         var _loc1_:Boolean = AdventureMapContorl.getInstance().isRequestMatch;
         if(_loc1_)
         {
            m_startGameBtn.visible = false;
            m_cancelGameBtn.visible = true;
            Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
         }
         else
         {
            m_startGameBtn.visible = true;
            m_cancelGameBtn.visible = false;
            Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
         }
         this.updateData();
         this.resetView();
      }
      
      private function resetView() : void
      {
         if(AdventureMapContorl.getInstance().isRequestMatch)
         {
            if(!m_isMatching)
            {
               m_mcTime.startCountDown(60);
               m_mcTime.addEventListener("CHANGE_TIME",onClockChangeTime);
            }
            m_isMatching = true;
            m_mcTime.visible = true;
            m_startGameBtn.visible = false;
            m_cancelGameBtn.visible = true;
         }
         else
         {
            if(m_isMatching)
            {
               m_mcTime.stopCountDown();
               m_mcTime.removeEventListener("CHANGE_TIME",onClockChangeTime);
            }
            m_isMatching = false;
            m_mcTime.visible = false;
            m_startGameBtn.visible = true;
            m_cancelGameBtn.visible = false;
         }
      }
      
      private function onClockChangeTime(param1:ParameterEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         if(_loc2_ == 0 || _loc2_ == 1)
         {
            m_mcTime.startCountDown(60);
         }
      }
      
      private function updateData() : void
      {
         if(m_startGameBtn == null)
         {
            return;
         }
         m_startGameBtn.enabled = true;
      }
      
      private function onTargetChange(param1:GameEvent) : void
      {
         this.comeInRoom();
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         AdventureMapContorl.getInstance().isRequestMatch = false;
      }
      
      private function exitToWorld(param1:GameEvent) : void
      {
         var _loc2_:AdventureData = AdventureModel.getInstance().curTarget;
         if(_loc2_ && _loc2_.iAdvenMatch == 1 && staticCFG.currentFightArea == 0)
         {
            RoomControl.getInstance().requestLeaveRoom();
         }
      }
   }
}

