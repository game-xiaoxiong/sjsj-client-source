package render.effect
{
   public class AddUpDownEffect
   {
      
      private var m_currentTime:int;
      
      private var m_totalTime:int;
      
      private var m_destValue:int;
      
      private var m_complete:Boolean;
      
      private var m_baseNum:int;
      
      public function AddUpDownEffect(param1:int, param2:int, param3:int)
      {
         super();
         this.m_totalTime = param2;
         this.m_destValue = param3;
         this.m_baseNum = param1;
      }
      
      public function get complete() : Boolean
      {
         return this.m_complete;
      }
      
      public function refresh(param1:int) : void
      {
         this.m_currentTime += param1;
         if(this.m_currentTime >= this.m_totalTime)
         {
            this.m_complete = true;
         }
      }
      
      public function currentValue() : int
      {
         if(this.m_currentTime > this.m_totalTime)
         {
            return this.m_destValue;
         }
         var _loc1_:int = this.m_baseNum + (this.m_destValue - this.m_baseNum) * this.m_currentTime / this.m_totalTime;
         if(_loc1_ < 0)
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      public function destroy() : void
      {
         this.m_complete = false;
         this.m_currentTime = 0;
      }
   }
}

