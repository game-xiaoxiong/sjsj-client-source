package control.load
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.preLoad.PreLoadControl;
   import event.GameEvent;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   
   public final class ProxyLoadControl
   {
      
      private static var g_instance:ProxyLoadControl;
      
      private static const MAX_LOADERS:int = 6;
      
      private var m_loaders:Array;
      
      private var m_loadStack:Array;
      
      private var m_checkInterval:int = 1000;
      
      private var m_currentInterval:int;
      
      private var m_linkDic:Dictionary;
      
      private var m_preLoadTimer:Timer;
      
      public function ProxyLoadControl()
      {
         super();
         this.m_linkDic = new Dictionary();
         if(Boolean(g_instance))
         {
            throw Error("单例");
         }
         Global.g_LocalEvents.addEventListener(GameEvent.STORY_SWITCH_MAP,this.onSwitchMap);
         this.init();
      }
      
      public static function getInstance() : ProxyLoadControl
      {
         if(g_instance == null)
         {
            g_instance = new ProxyLoadControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         this.m_currentInterval = this.m_checkInterval;
         this.initLoaders();
      }
      
      private function initLoaders() : void
      {
         var _loc1_:RemoteLoader = null;
         this.m_loaders = new Array();
         this.m_loadStack = new Array();
         var _loc2_:int = 0;
         while(_loc2_ < MAX_LOADERS)
         {
            _loc1_ = new RemoteLoader(_loc2_);
            _loc1_.addEventListener(Event.COMPLETE,this.onLoaderComplete);
            this.m_loaders.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function onLoaderComplete(param1:Event) : void
      {
         this.checkLoadStack();
         this.addPreLoadTimer();
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:RemoteLoader = null;
         for each(_loc2_ in this.m_loaders)
         {
            _loc2_.refresh(param1);
         }
         this.m_currentInterval -= param1;
         if(this.m_currentInterval <= 0)
         {
            this.m_currentInterval = this.m_checkInterval;
            this.checkLoadStack();
         }
      }
      
      public function addProxyMsg(param1:IProxyMsg) : void
      {
         if(Boolean(this.m_linkDic[param1.url]))
         {
            throw Error("repeat");
         }
         this.m_linkDic[param1.url] = param1;
         this.m_loadStack.push(param1);
         this.checkLoadStack();
      }
      
      public function removeProxyMsg(param1:IProxyMsg) : void
      {
         delete this.m_linkDic[param1.url];
      }
      
      public function checkLoadStack() : void
      {
         var _loc1_:RemoteLoader = null;
         if(this.m_loadStack.length <= 0)
         {
            return;
         }
         for each(_loc1_ in this.m_loaders)
         {
            if(_loc1_.isIdle)
            {
               _loc1_.loadProxyResource(this.m_loadStack.shift());
               if(this.m_loadStack.length <= 0)
               {
                  return;
               }
            }
         }
      }
      
      public function addPreLoadTimer() : void
      {
         if(!this.m_preLoadTimer)
         {
            this.m_preLoadTimer = new Timer(200,1);
            this.m_preLoadTimer.addEventListener(TimerEvent.TIMER_COMPLETE,this.checkPreLoad);
            this.m_preLoadTimer.start();
         }
      }
      
      private function removeLoadTimer() : void
      {
         if(Boolean(this.m_preLoadTimer))
         {
            this.m_preLoadTimer.stop();
            this.m_preLoadTimer.removeEventListener(TimerEvent.TIMER_COMPLETE,this.checkPreLoad);
            this.m_preLoadTimer = null;
         }
      }
      
      public function checkPreLoad(param1:TimerEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:RemoteLoader = null;
         this.removeLoadTimer();
         if(this.m_loadStack.length <= 0)
         {
            for each(_loc3_ in this.m_loaders)
            {
               if(_loc3_.isIdle)
               {
                  _loc2_++;
               }
            }
            if(_loc2_ > this.m_loaders.length - 1)
            {
               PreLoadControl.getInstance().startLoadNext();
            }
         }
      }
      
      public function onSwitchMap(param1:GameEvent) : void
      {
         if(staticCFG.currentFightArea == staticCFG.NULL_MODE)
         {
            this.checkPreLoad(null);
         }
      }
   }
}

