package func.delayMsg
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.DelayManage;
   import control.prompt.PromptWindowControl;
   import control.prompt.message.AbsPromptMessage;
   import event.GameEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import ui.prompt.PromptControl;
   
   public class DelayMsgControl
   {
      
      private static var g_instance:DelayMsgControl;
      
      private static const DELAY_TIME:int = 5;
      
      private var m_onlineNameArr:Array = [];
      
      private var m_offLineNameArr:Array = [];
      
      private var m_outSceneArr:Array = [];
      
      private var m_outSceneCallBack:Array = [];
      
      private var m_outSceneDelayCallBack:Array = [];
      
      private var m_timer:Timer;
      
      public function DelayMsgControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("DelayMsgControl");
         }
      }
      
      public static function getInstance() : DelayMsgControl
      {
         if(g_instance == null)
         {
            g_instance = new DelayMsgControl();
         }
         return g_instance;
      }
      
      private function setTimer() : void
      {
         if(!m_timer)
         {
            m_timer = new Timer(1000);
            m_timer.addEventListener("timer",onTimer);
            m_timer.start();
         }
      }
      
      private function removeTimer() : void
      {
         if(m_timer)
         {
            m_timer.stop();
            m_timer.removeEventListener("timer",onTimer);
            m_timer = null;
         }
      }
      
      private function onTimer(param1:TimerEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:int = 0;
         for(_loc3_ in this.m_offLineNameArr)
         {
            if(this.m_offLineNameArr[_loc3_])
            {
               this.m_offLineNameArr[_loc3_] = int(this.m_offLineNameArr[_loc3_]) - 1;
               if(this.m_offLineNameArr[_loc3_] <= 0)
               {
                  this.m_offLineNameArr[_loc3_] = null;
               }
               else
               {
                  _loc2_++;
               }
            }
         }
         for(_loc3_ in this.m_onlineNameArr)
         {
            if(this.m_onlineNameArr[_loc3_])
            {
               this.m_onlineNameArr[_loc3_] = int(this.m_onlineNameArr[_loc3_]) - 1;
               if(this.m_onlineNameArr[_loc3_] <= 0)
               {
                  this.m_onlineNameArr[_loc3_] = null;
                  PromptControl.getInstance().autoDestroyText("你的好友" + _loc3_ + "上线了");
               }
               else
               {
                  _loc2_++;
               }
            }
         }
         if(_loc2_ == 0)
         {
            this.removeTimer();
         }
      }
      
      public function pushOnlineMsg(param1:String) : void
      {
         trace("好友上线:",param1);
         if(m_offLineNameArr[param1])
         {
            trace("中和下线好友:",param1);
            m_offLineNameArr[param1] = null;
            return;
         }
         if(m_onlineNameArr[param1])
         {
            return;
         }
         m_onlineNameArr[param1] = 5;
         this.setTimer();
      }
      
      public function pushOfflineMsg(param1:String) : void
      {
         trace("好友下线:",param1);
         if(m_onlineNameArr[param1])
         {
            trace("中和上线好友:",param1);
            m_onlineNameArr[param1] = null;
            return;
         }
         if(m_offLineNameArr[param1])
         {
            return;
         }
         m_offLineNameArr[param1] = 5;
         this.setTimer();
      }
      
      public function pushOutSceneArr(param1:AbsPromptMessage) : void
      {
         if(staticCFG.currentFightArea == 0 && param1)
         {
            PromptWindowControl.getInstance().prompt(param1);
            return;
         }
         m_outSceneArr.push(param1);
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
      }
      
      public function pushOutSceneCallback(param1:Function, param2:Boolean = false) : void
      {
         if(staticCFG.currentFightArea == 0 && param1 != null && param2 == false)
         {
            param1();
            return;
         }
         m_outSceneCallBack.push(param1);
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
      }
      
      public function pushCallbackWhenSceneOut(param1:Function, param2:Boolean = false, param3:int = 0) : void
      {
         if(staticCFG.currentFightArea == 0 && param1 != null && param2 == false)
         {
            DelayManage.getInstance().doDelay(param3,param1);
            return;
         }
         m_outSceneDelayCallBack[param1] = param1;
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
      }
      
      public function pushOutSceneDelayCallBack(param1:Function) : void
      {
         if(staticCFG.currentFightArea == 0 && param1 != null)
         {
            DelayManage.getInstance().doDelay(2000,param1);
            return;
         }
         m_outSceneDelayCallBack[param1] = param1;
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         var _loc3_:AbsPromptMessage = null;
         if(staticCFG.currentFightArea == 0)
         {
            for each(_loc3_ in m_outSceneArr)
            {
               PromptWindowControl.getInstance().prompt(_loc3_);
            }
            for each(var _loc2_:Function in m_outSceneCallBack)
            {
               _loc2_();
            }
            for each(_loc2_ in m_outSceneDelayCallBack)
            {
               DelayManage.getInstance().doDelay(2000,_loc2_);
            }
            m_outSceneArr = [];
            m_outSceneCallBack = [];
            m_outSceneDelayCallBack = [];
            Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
         }
      }
   }
}

