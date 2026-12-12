package module
{
   import animation.ITween;
   import control.TweenControl;
   import event.ActivityEvent;
   import flash.events.EventDispatcher;
   import utils.DateManage;
   
   public class ActivityState extends EventDispatcher implements ITween
   {
      
      public static var stateNone:int = 0;
      
      public static var statePrepare:int = 1;
      
      public static var stateStart:int = 2;
      
      public static var stateEnd:int = 3;
      
      protected var m_startDate:Date;
      
      protected var m_endDate:Date;
      
      protected var m_prepareTime:Date;
      
      protected var m_startTime:Date;
      
      protected var m_endTime:Date;
      
      protected var m_nextStateTime:Date;
      
      protected var m_nowTime:Date;
      
      protected var m_countDown:int;
      
      protected var m_refreshFun:Function;
      
      protected var m_currstate:int = -1;
      
      protected var m_nextState:int = 0;
      
      protected var m_stop:Boolean;
      
      public function ActivityState()
      {
         super();
         this.m_nowTime = DateManage.getInstance().getTime();
      }
      
      protected function isInitActivity() : Boolean
      {
         if(Boolean(this.m_startDate) && this.m_startDate > this.m_nowTime)
         {
            return false;
         }
         if(Boolean(this.m_endDate) && this.m_nowTime >= this.m_endDate)
         {
            return false;
         }
         return true;
      }
      
      public function init() : void
      {
         if(this.isInitActivity() == false)
         {
            return;
         }
         this.m_stop = false;
         TweenControl.getInstance().addTween(this);
         this.m_currstate = -1;
         this.m_nextState = this.getStateByTime();
         this.switchState();
      }
      
      public function set state(param1:int) : void
      {
         this.m_nextState = param1;
         this.switchState();
      }
      
      public function get state() : int
      {
         return this.m_currstate;
      }
      
      protected function switchState() : void
      {
         if(this.m_nextState <= this.m_currstate)
         {
            return;
         }
         this.m_currstate = this.m_nextState;
         switch(this.m_currstate)
         {
            case stateNone:
               this.waitting();
               break;
            case statePrepare:
               this.prepare();
               break;
            case stateStart:
               this.start();
               break;
            case stateEnd:
               this.end();
         }
      }
      
      public function get complete() : Boolean
      {
         if(this.m_currstate == stateEnd)
         {
            return true;
         }
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         if(this.m_stop)
         {
            return;
         }
         this.m_countDown = this.m_nextStateTime.getTime() - this.m_nowTime.getTime();
         if(this.m_countDown < 0)
         {
            this.m_nextState = this.getStateByTime();
            this.switchState();
         }
         if(this.m_refreshFun != null)
         {
            this.m_refreshFun();
         }
      }
      
      public function get countDownNum() : int
      {
         return this.m_countDown;
      }
      
      public function set refreshFunction(param1:Function) : void
      {
         this.m_refreshFun = param1;
      }
      
      public function waitting() : void
      {
         if(Boolean(this.m_prepareTime))
         {
            this.m_nextStateTime = this.m_prepareTime;
            this.m_countDown = this.m_prepareTime.getTime() - this.m_nowTime.getTime();
            return;
         }
      }
      
      public function prepare() : void
      {
         dispatchEvent(new ActivityEvent(ActivityEvent.ActivityPrepare));
         if(Boolean(this.m_startTime))
         {
            this.m_nextStateTime = this.m_startTime;
            this.m_countDown = this.m_startTime.getTime() - this.m_nowTime.getTime();
            return;
         }
      }
      
      public function start() : void
      {
         dispatchEvent(new ActivityEvent(ActivityEvent.ActivityStart));
         if(Boolean(this.m_endTime))
         {
            this.m_nextStateTime = this.m_endTime;
            this.m_countDown = this.m_endTime.getTime() - this.m_nowTime.getTime();
            return;
         }
         this.m_stop = true;
      }
      
      public function end() : void
      {
         dispatchEvent(new ActivityEvent(ActivityEvent.ActivityEnd));
         this.m_stop = false;
         this.destroy();
      }
      
      public function destroy() : void
      {
         TweenControl.getInstance().removeTween(this);
      }
      
      public function getStateByTime() : int
      {
         if(this.isInitActivity() == false)
         {
            return stateEnd;
         }
         if(this.isPrepare())
         {
            return statePrepare;
         }
         if(this.isStart())
         {
            return stateStart;
         }
         if(this.isEnd())
         {
            return stateEnd;
         }
         return stateNone;
      }
      
      protected function isStart() : Boolean
      {
         if(Boolean(this.m_startTime) && this.m_nowTime < this.m_startTime)
         {
            return false;
         }
         if(this.isEnd() == true)
         {
            return false;
         }
         return true;
      }
      
      protected function isPrepare() : Boolean
      {
         if(Boolean(this.m_prepareTime) && this.m_nowTime < this.m_prepareTime)
         {
            return false;
         }
         if(this.isStart())
         {
            return false;
         }
         if(this.isEnd())
         {
            return false;
         }
         return true;
      }
      
      protected function isEnd() : Boolean
      {
         if(Boolean(this.m_endTime) && this.m_nowTime >= this.m_endTime)
         {
            return true;
         }
         return false;
      }
   }
}

