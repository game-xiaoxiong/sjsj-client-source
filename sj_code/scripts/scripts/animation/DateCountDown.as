package animation
{
   import control.TweenControl;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class DateCountDown extends EventDispatcher implements ITween
   {
      
      private var m_currDate:Date;
      
      private var m_toDate:Date;
      
      private var m_isCompleted:Boolean;
      
      private var m_years:int;
      
      private var m_months:int;
      
      private var m_days:int;
      
      private var m_hours:int;
      
      private var m_minutes:int;
      
      private var m_seconds:int;
      
      private var m_countTime:int;
      
      public function DateCountDown(param1:Date = null, param2:Date = null)
      {
         super();
         this.resetTime(param1,param2);
      }
      
      public function get seconds() : int
      {
         return this.m_seconds;
      }
      
      public function get minutes() : int
      {
         return this.m_minutes;
      }
      
      public function get hours() : int
      {
         return this.m_hours;
      }
      
      public function get days() : int
      {
         return this.m_days;
      }
      
      public function get months() : int
      {
         return this.m_months;
      }
      
      public function get years() : int
      {
         return this.m_years;
      }
      
      public function get complete() : Boolean
      {
         if(this.m_currDate >= this.m_toDate)
         {
            return true;
         }
         return false;
      }
      
      public function resetTime(param1:Date, param2:Date) : void
      {
         if(param1 == null || param2 == null)
         {
            return;
         }
         this.m_toDate = param2;
         this.m_currDate = param1;
         this.m_countTime = 1000;
         TweenControl.getInstance().addTween(this);
      }
      
      private function onCompleted() : void
      {
         this.m_years = 0;
         this.m_months = 0;
         this.m_days = 0;
         this.m_hours = 0;
         this.m_minutes = 0;
         this.m_seconds = 0;
         dispatchEvent(new Event(Event.COMPLETE));
         TweenControl.getInstance().removeTween(this);
      }
      
      public function refresh(param1:int) : void
      {
         if(this.complete == true)
         {
            this.onCompleted();
            return;
         }
         this.m_countTime += param1;
         if(this.m_countTime < 300)
         {
            return;
         }
         this.m_countTime = 0;
         this.m_seconds = this.m_toDate.seconds - this.m_currDate.seconds;
         this.m_minutes = this.m_toDate.minutes - this.m_currDate.minutes;
         this.m_hours = this.m_toDate.hours - this.m_currDate.hours;
         this.m_days = this.m_toDate.date - this.m_currDate.date;
         this.m_months = this.m_toDate.month - this.m_currDate.month;
         this.m_years = this.m_toDate.fullYear - this.m_currDate.fullYear;
         this.resetSeconds();
         this.resetMinutes();
         this.resetHours();
         this.resetDays();
         this.resetMonths();
      }
      
      private function resetSeconds() : void
      {
         if(this.m_seconds < 0)
         {
            this.m_seconds += 60;
            --this.m_minutes;
         }
      }
      
      private function resetMinutes() : void
      {
         if(this.m_minutes < 0)
         {
            this.m_minutes += 60;
            --this.m_hours;
         }
      }
      
      private function resetHours() : void
      {
         if(this.m_hours < 0)
         {
            this.m_hours += 24;
            --this.m_days;
         }
      }
      
      private function resetDays() : void
      {
         if(this.m_days < 0)
         {
            --this.m_months;
            switch(this.m_currDate.month)
            {
               case 2:
                  if(this.m_currDate.fullYear % 400 == 0)
                  {
                     this.m_days += 29;
                  }
                  else if(this.m_currDate.fullYear % 4 == 0 && this.m_currDate.fullYear % 100 > 0)
                  {
                     this.m_days += 29;
                  }
                  else
                  {
                     this.m_days += 28;
                  }
                  break;
               case 1:
               case 3:
               case 5:
               case 7:
               case 8:
               case 10:
               case 12:
                  this.m_days += 31;
                  break;
               default:
                  this.m_days += 30;
            }
         }
      }
      
      private function resetMonths() : void
      {
         if(this.m_months < 0)
         {
            this.m_months += 12;
            --this.m_years;
         }
      }
      
      public function destroy() : void
      {
      }
   }
}

