package control
{
   import cfg.*;
   import event.*;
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
         if(Boolean(g_instance))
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
      
      public function addCooTime(param1:int, param2:int) : void
      {
         this.m_dir[param1] = param2;
         if(!this.m_timer.running)
         {
            this.m_timer.reset();
            this.m_timer.start();
            this.m_curTime = getTimer();
            this.m_timer.addEventListener(TimerEvent.TIMER,this.onTimeRush);
         }
      }
      
      public function getCooTime(param1:int) : int
      {
         return this.m_dir[param1];
      }
      
      public function getCooTimeToString(param1:int) : String
      {
         var _loc2_:int = int(this.m_dir[param1]) / 1000;
         if(_loc2_ <= 0)
         {
            return "0";
         }
         if(_loc2_ >= 60)
         {
            return int(_loc2_ / 60) + "分钟";
         }
         return _loc2_ + "秒";
      }
      
      private function onTimeRush(param1:TimerEvent) : void
      {
         var _loc2_:* = undefined;
         var _loc4_:int = 0;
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
      
      public function getTime(param1:Number) : String
      {
         var _loc2_:* = int(param1 / 86400);
         var _loc3_:* = int(param1 % 86400 / 3600);
         var _loc4_:* = int(param1 % 3600 / 60);
         var _loc5_:* = int(param1 % 60);
         var _loc6_:String = "";
         if(_loc2_ > 0)
         {
            _loc6_ = _loc2_ + "天" + _loc3_ + "时" + _loc4_ + "分" + _loc5_ + "秒";
         }
         else if(_loc3_ > 0)
         {
            _loc6_ = _loc3_ + "时" + _loc4_ + "分" + _loc5_ + "秒";
         }
         else if(_loc4_ > 0)
         {
            _loc6_ = _loc4_ + "分" + _loc5_ + "秒";
         }
         else if(_loc5_ > 0)
         {
            _loc6_ = _loc5_ + "秒";
         }
         return _loc6_;
      }
      
      public function getTimePoints(param1:Number) : String
      {
         var _loc2_:* = int(param1 / 86400);
         var _loc3_:* = int(param1 % 86400 / 3600);
         var _loc4_:* = int(param1 % 3600 / 60);
         var _loc5_:String = "";
         if(_loc2_ > 0)
         {
            _loc5_ = _loc2_ + "天" + _loc3_ + "小时" + _loc4_ + "分钟";
         }
         else if(_loc3_ > 0)
         {
            _loc5_ = _loc3_ + "小时" + _loc4_ + "分钟";
         }
         else if(_loc4_ > 0)
         {
            _loc5_ = _loc4_ + "分钟";
         }
         return _loc5_;
      }
      
      public function getTimeHour(param1:int) : String
      {
         var _loc2_:* = int(param1 / 86400);
         var _loc3_:* = int(param1 % 86400 / 3600);
         var _loc4_:String = "";
         if(_loc2_ > 0)
         {
            _loc4_ = _loc2_ + "天" + _loc3_ + "时";
         }
         else if(_loc3_ > 0)
         {
            _loc4_ = _loc3_ + "时";
         }
         return _loc4_;
      }
   }
}

