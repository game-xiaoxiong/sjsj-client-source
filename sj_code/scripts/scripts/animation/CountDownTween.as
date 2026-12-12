package animation
{
   import flash.events.Event;
   import ui.base.BitmapNumber;
   
   public class CountDownTween extends BitmapNumber implements ITween
   {
      
      protected var m_currentTime:int;
      
      protected var m_totalTime:int;
      
      protected var m_bitmapNumber:int;
      
      protected var m_complete:Boolean;
      
      protected var m_isCountDown:Boolean;
      
      protected var m_align:String;
      
      protected var m_x:int;
      
      protected var m_stop:Boolean;
      
      public function CountDownTween(param1:String, param2:int, param3:int)
      {
         super(param1,m_width);
         this.m_totalTime = param2;
         this.m_bitmapNumber = -1;
         this.m_isCountDown = true;
         this.m_align = "right";
         this.m_stop = false;
      }
      
      public function get complete() : Boolean
      {
         return this.m_complete;
      }
      
      public function set isCountDown(param1:Boolean) : void
      {
         this.m_isCountDown = param1;
      }
      
      public function reset() : void
      {
         this.m_currentTime = 0;
         this.m_complete = false;
         this.m_stop = false;
         this.m_bitmapNumber = -1;
         this.refresh(0);
      }
      
      public function set stop(param1:Boolean) : void
      {
         this.m_stop = param1;
      }
      
      public function move(param1:int, param2:int) : void
      {
         this.m_x = param1;
         x = param1;
         y = param2;
      }
      
      public function setBitmapName(param1:String, param2:int = 0) : void
      {
         m_resName = param1;
         m_number = -1;
         if(param2 != 0)
         {
            m_width = param2;
         }
      }
      
      public function set align(param1:String) : void
      {
         this.m_align = param1;
      }
      
      public function set time(param1:int) : void
      {
         this.m_totalTime = param1;
      }
      
      public function get currTime() : int
      {
         return this.m_currentTime;
      }
      
      public function get totalTime() : int
      {
         return this.m_currentTime;
      }
      
      public function refresh(param1:int) : void
      {
         if(this.m_complete == true)
         {
            return;
         }
         if(this.m_stop)
         {
            return;
         }
         if(this.m_currentTime >= this.m_totalTime)
         {
            this.m_currentTime = this.m_totalTime;
            this.m_complete = true;
            dispatchEvent(new Event(Event.COMPLETE));
            return;
         }
         this.m_currentTime += param1;
         this.resetBitmap();
      }
      
      private function resetBitmap() : void
      {
         if(this.m_isCountDown)
         {
            this.m_bitmapNumber = (this.m_totalTime - this.m_currentTime) / 1000;
         }
         else
         {
            this.m_bitmapNumber = this.m_currentTime / 1000;
         }
         if(this.m_bitmapNumber != m_number)
         {
            number = this.m_bitmapNumber;
            if(this.m_align == "right")
            {
               x = this.m_x - bitmapData.width;
            }
         }
      }
      
      public function destroy() : void
      {
      }
   }
}

