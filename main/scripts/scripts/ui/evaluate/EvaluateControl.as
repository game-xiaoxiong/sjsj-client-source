package ui.evaluate
{
   import cfg.Global;
   import control.DelayManage;
   import control.load.IProxyMsg;
   import control.load.IResetResourceWithProgress;
   import event.LocalEvent;
   import flash.events.Event;
   import net.protocol.map.Send;
   import ui.newReward.RewardControl;
   import ui.uiLoad.UILoadControl;
   
   public class EvaluateControl implements IResetResourceWithProgress
   {
      
      public static const MODE_NORMAL:int = 0;
      
      public static const MODE_ADVENTURE:int = 1;
      
      private static var g_instance:EvaluateControl;
      
      private var m_loadComplete:Boolean;
      
      private var m_data:EvaluateData;
      
      private var m_panel:EvaluatePanel;
      
      private var m_tobeOpen:Boolean;
      
      private var m_countDownTime:int = 9;
      
      private var m_mode:int;
      
      private var m_waitToOpen:int = 0;
      
      public function EvaluateControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("EvaluateControl是单例");
         }
      }
      
      public static function getInstance() : EvaluateControl
      {
         if(!g_instance)
         {
            g_instance = new EvaluateControl();
         }
         return g_instance;
      }
      
      public function startLoading() : void
      {
         if(!this.m_loadComplete)
         {
            Global.g_ResourcesManager.loadingSwf("EvaluatePanel",this);
            trace("开始加载通关评价模块");
         }
      }
      
      public function get countDownTime() : int
      {
         if(this.m_mode == 0)
         {
            return RewardControl.g_evaluateTime;
         }
         return 5;
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         trace("加载通关评价模块完毕：");
         this.m_loadComplete = true;
         if(this.m_tobeOpen)
         {
            this.openPanel();
         }
      }
      
      public function onProgress(param1:Number) : void
      {
         UILoadControl.getInstance().onProgress(param1,this);
      }
      
      public function openPanel() : void
      {
         if(m_data == null)
         {
            if(m_waitToOpen < 4)
            {
               DelayManage.getInstance().doDelay(1000,openPanel);
               m_waitToOpen = m_waitToOpen + 1;
            }
            else
            {
               Send.leaveInstance();
               m_waitToOpen = 0;
            }
            return;
         }
         if(this.m_loadComplete)
         {
            if(!this.m_panel)
            {
               this.m_panel = new EvaluatePanel();
            }
            this.m_panel.show();
            this.m_panel.play();
            this.m_tobeOpen = false;
            this.m_panel.addEventListener("complete",onConfirm);
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("EVALUATE_PANEL_OPEN"));
         }
         else
         {
            this.m_tobeOpen = true;
            this.startLoading();
         }
      }
      
      public function get loadComplete() : Boolean
      {
         return this.m_loadComplete;
      }
      
      public function get data() : EvaluateData
      {
         return this.m_data;
      }
      
      public function set data(param1:EvaluateData) : void
      {
         this.m_data = param1;
      }
      
      private function onConfirm(param1:Event) : void
      {
         trace("RewardControl的isPopUp：[",RewardControl.getInstance().isPopUp(),"]");
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("EVALUATE_PANEL_CLOSE"));
         this.closePanel();
      }
      
      public function closePanel() : void
      {
         this.m_data = null;
         this.m_mode = 0;
         if(this.m_panel)
         {
            this.m_panel.hide();
            this.m_panel.removeEventListener("complete",onConfirm);
         }
      }
      
      public function clear() : void
      {
         if(this.m_panel)
         {
            this.m_panel.hide();
         }
      }
   }
}

