package ui.story
{
   import cfg.Global;
   import control.map.MapTransportControl;
   import control.player.RoleMonsterControl;
   import control.sceneAnimation.SceneAnimationControl;
   import data.GameData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import net.protocol.adventure.Send;
   import ui.map.BossPointArrow;
   import ui.prompt.PromptControl;
   
   public class NewStoryCondition extends EventDispatcher
   {
      
      private var m_listenerIndex:int;
      
      private var m_data:NewStoryDialogData;
      
      private var m_conditionData:NewStoryDialogData;
      
      private var m_specialArr:Array;
      
      private var m_timer:Timer;
      
      public function NewStoryCondition()
      {
         super();
      }
      
      public function set data(param1:NewStoryDialogData) : void
      {
         if(param1.type != 2)
         {
            throw new Error("故事剧情Condition中，Data类型不正确");
         }
         this.m_data = param1;
         this.clear();
         this.initSpecial();
         this.initHideArrow();
         this.initListener(param1.tipType);
      }
      
      private function initSpecial() : void
      {
         var _loc3_:String = null;
         var _loc2_:Array = null;
         m_specialArr = [];
         var _loc1_:Array = this.m_data.special.split(";");
         for each(_loc3_ in _loc1_)
         {
            _loc2_ = _loc3_.split(":");
            m_specialArr[_loc2_[0]] = _loc2_[1];
         }
         if(int(this.m_specialArr["AIOpen"]) != 0)
         {
            Send.requestAIStart();
         }
      }
      
      private function initHideArrow() : void
      {
         if(this.m_data.tipType != 1)
         {
            MapTransportControl.getInstance().storyShowSwitch = false;
            BossPointArrow.getBossPointArrow().storyShowArrow = false;
         }
      }
      
      private function initListener(param1:int) : void
      {
         switch(param1 - 1)
         {
            case 0:
               if(!this.m_specialArr["sceneId"])
               {
                  throw new Error("跳转场景事件没有指定场景ID！");
               }
               if(GameData.me.mapID == this.m_specialArr["sceneId"])
               {
                  this.complete();
                  return;
               }
               Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
               break;
            case 1:
               if(RoleMonsterControl.getInstance().allMonsterBeKilled())
               {
                  this.complete();
                  return;
               }
               Global.g_LocalEvents.addEventListener("STORY_MONSTER_DIE",onKillMonster);
               Global.g_LocalEvents.addEventListener("SLOW_DOWN_ANIMATION_OVER",onSlowDownAnimationOver);
               break;
            case 2:
               if(this.m_specialArr["timer"])
               {
                  m_timer = new Timer(int(this.m_specialArr["timer"]),1);
                  m_timer.start();
                  m_timer.addEventListener("timerComplete",onTimerComplete);
                  break;
               }
               throw new Error("故事剧情指定Timer监听器却没有指定timer时间");
            case 3:
               Global.g_LocalEvents.addEventListener("STORY_CLOSE_REWARD",onEventCase);
               break;
            default:
               this.complete();
               return;
         }
         this.m_listenerIndex = param1;
      }
      
      private function removeListener() : void
      {
         if(this.m_listenerIndex == 0)
         {
            return;
         }
         switch(this.m_listenerIndex - 1)
         {
            case 0:
               Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
               break;
            case 1:
               Global.g_LocalEvents.removeEventListener("STORY_MONSTER_DIE",onKillMonster);
               Global.g_LocalEvents.removeEventListener("SLOW_DOWN_ANIMATION_OVER",onSlowDownAnimationOver);
               break;
            case 2:
               if(this.m_timer)
               {
                  this.m_timer.stop();
                  this.m_timer.removeEventListener("timerComplete",onTimerComplete);
               }
               break;
            case 3:
               Global.g_LocalEvents.removeEventListener("STORY_CLOSE_REWARD",onEventCase);
               break;
            default:
               throw new Error("移除事件监听时出现未知事件！");
         }
         this.m_listenerIndex = 0;
      }
      
      public function clear() : void
      {
         this.removeListener();
         if(this.m_timer)
         {
            this.m_timer.stop();
            this.m_timer.removeEventListener("timerComplete",onTimerComplete);
         }
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         if(GameData.me.mapID == int(this.m_specialArr["sceneId"]))
         {
            this.complete();
         }
         else
         {
            PromptControl.getInstance().debugText("跳转场景，但是Id不对,要求的ID" + this.m_specialArr["sceneId"] + "地图ID" + GameData.me.mapID);
         }
      }
      
      private function onKillMonster(param1:GameEvent) : void
      {
         trace("此时怪物数量:",GameData.g_monsterList.size);
         if(this.m_specialArr["sceneId"] && GameData.me.mapID != int(this.m_specialArr["sceneId"]))
         {
            trace("场景ID不对啊！");
            return;
         }
         if(RoleMonsterControl.getInstance().allMonsterBeKilled())
         {
            if(SceneAnimationControl.getInstance().state == 1)
            {
               return;
            }
            this.complete();
         }
      }
      
      private function onSlowDownAnimationOver(param1:LocalEvent) : void
      {
         if(this.m_specialArr["sceneId"] && GameData.me.mapID != int(this.m_specialArr["sceneId"]))
         {
            trace("场景ID不对啊！");
            return;
         }
         this.complete();
      }
      
      private function onTimerComplete(param1:TimerEvent) : void
      {
         if(this.m_timer)
         {
            this.m_timer.stop();
            this.m_timer.removeEventListener("timerComplete",onTimerComplete);
         }
         if(this.m_specialArr["sceneId"] && GameData.me.mapID != int(this.m_specialArr["sceneId"]))
         {
            trace("场景ID不对啊！");
            return;
         }
         this.complete();
      }
      
      private function onEventCase(param1:Event) : void
      {
         if(this.m_specialArr["sceneId"] && GameData.me.mapID != int(this.m_specialArr["sceneId"]))
         {
            trace("场景ID不对啊！");
            return;
         }
         this.complete();
      }
      
      private function complete() : void
      {
         this.clear();
         MapTransportControl.getInstance().storyShowSwitch = true;
         BossPointArrow.getBossPointArrow().storyShowArrow = true;
         this.dispatchEvent(new Event("complete"));
      }
   }
}

