package control
{
   import flash.events.*;
   import flash.utils.*;
   
   public class TimeManage
   {
      
      private static var g_instance:TimeManage;
      
      private var m_curTime:int = 0;
      
      private var m_dir:Dictionary;
      
      private var m_timer:Timer;
      
      private var timerDic:Dictionary;
      
      private var funcToTimerDic:Dictionary;
      
      private var funcListDic:Dictionary;
      
      public function TimeManage()
      {
         this.init();
         this.m_dir = new Dictionary();
         this.m_timer = new Timer(1000,0);
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
      }
      
      public static function getInstance() : TimeManage
      {
         if(g_instance == null)
         {
            g_instance = new TimeManage();
         }
         return g_instance;
      }
      
      private function onTimeRush(param1:TimerEvent) : void
      {
         var _loc2_:* = undefined;
         var _loc4_:* = 0;
         var _loc3_:int = getTimer() - this.m_curTime;
         this.m_curTime = getTimer();
         for(_loc2_ in this.m_dir)
         {
            this.m_dir[_loc2_] -= _loc3_;
            _loc4_++;
            if(this.m_dir[_loc2_] <= 0)
            {
               delete this.m_dir[_loc2_];
               _loc4_--;
            }
         }
         if(_loc4_ <= 0)
         {
            this.m_dir = new Dictionary();
            this.m_timer.stop();
            this.m_timer.removeEventListener(TimerEvent.TIMER,this.onTimeRush);
         }
      }
      
      private function init() : void
      {
         this.timerDic = new Dictionary();
         this.funcToTimerDic = new Dictionary();
         this.funcListDic = new Dictionary();
      }
      
      public function add(param1:int, param2:Function) : void
      {
         if(this.funcToTimerDic[param2] != undefined)
         {
            return;
         }
         this.funcToTimerDic[param2] = this.createTimer(param1);
         this.funcListDic[param1].push(param2);
      }
      
      public function remove(param1:Function) : void
      {
         if(this.funcToTimerDic[param1] == undefined)
         {
            return;
         }
         var _loc2_:Timer = this.funcToTimerDic[param1];
         delete this.funcToTimerDic[param1];
         var _loc3_:Array = this.funcListDic[_loc2_.delay];
         if(_loc3_.indexOf(param1) > -1)
         {
            _loc3_.splice(_loc3_.indexOf(param1),1);
         }
         if(_loc3_.length == 0)
         {
            _loc2_.stop();
            _loc2_.removeEventListener(TimerEvent.TIMER,this.timerHandler);
            delete this.funcListDic[_loc2_.delay];
            delete this.timerDic[_loc2_.delay];
         }
      }
      
      private function createTimer(param1:int) : Timer
      {
         var _loc2_:Timer = null;
         if(this.timerDic[param1] == undefined)
         {
            _loc2_ = new Timer(param1);
            _loc2_.addEventListener(TimerEvent.TIMER,this.timerHandler);
            _loc2_.start();
            this.timerDic[param1] = _loc2_;
         }
         if(this.funcListDic[param1] == undefined)
         {
            this.funcListDic[param1] = new Array();
         }
         return this.timerDic[param1];
      }
      
      private function timerHandler(param1:TimerEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:Array = this.funcListDic[Timer(param1.target).delay];
         for(_loc3_ in _loc2_)
         {
            _loc2_[_loc3_]();
         }
      }
   }
}

