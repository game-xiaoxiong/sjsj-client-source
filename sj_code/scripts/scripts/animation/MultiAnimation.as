package animation
{
   import flash.events.Event;
   
   public class MultiAnimation extends BaseTween
   {
      
      private var m_toValueArr:Array;
      
      private var m_durationArr:Array;
      
      private var m_startDelayTimeArr:Array;
      
      private var m_firValue:int;
      
      private var m_keyFrame:int;
      
      private var m_isAllComplete:Boolean;
      
      private var m_isCenter:Boolean;
      
      public function MultiAnimation()
      {
         super();
         this.addEventListener(Event.COMPLETE,this.nextKeyFrame);
      }
      
      public function setTweenValue(param1:Object, param2:String, param3:int, param4:Array, param5:Array, param6:Array) : void
      {
         this.m_keyFrame = 0;
         this.m_firValue = param3;
         this.m_toValueArr = param4;
         this.m_durationArr = param5;
         this.m_startDelayTimeArr = param6;
         m_currentTime = 0;
         m_complete = false;
         start(param1,param2,param3,this.m_toValueArr[this.m_keyFrame],this.m_durationArr[this.m_keyFrame],this.m_startDelayTimeArr[this.m_keyFrame]);
      }
      
      private function nextKeyFrame(param1:Event) : void
      {
         ++this.m_keyFrame;
         var _loc2_:int = this.m_keyFrame + 1;
         if(_loc2_ > this.m_toValueArr.length || _loc2_ > this.m_durationArr.length || _loc2_ > this.m_startDelayTimeArr.length)
         {
            this.m_isAllComplete = true;
            dispatchEvent(new Event("AllComplete"));
            return;
         }
         m_currentTime = 0;
         m_complete = false;
         start(m_target,m_property,this.m_toValueArr[this.m_keyFrame - 1],this.m_toValueArr[this.m_keyFrame],this.m_durationArr[this.m_keyFrame],this.m_startDelayTimeArr[this.m_keyFrame]);
      }
      
      public function reset() : void
      {
         this.m_keyFrame = 0;
         m_currentTime = 0;
         m_complete = false;
         this.m_isAllComplete = false;
         start(m_target,m_property,this.m_firValue,this.m_toValueArr[this.m_keyFrame],this.m_durationArr[this.m_keyFrame],this.m_startDelayTimeArr[this.m_keyFrame]);
      }
      
      override public function refresh(param1:int) : void
      {
         super.refresh(param1);
         if(m_complete)
         {
            return;
         }
         if(m_isStop)
         {
            return;
         }
         if(m_startDelayTime > m_currentTime)
         {
            return;
         }
         if(this.m_isAllComplete == false && this.m_isCenter == true)
         {
            if(m_property == "x")
            {
               m_target.x -= m_target.width / 2;
            }
            if(m_property == "y")
            {
               m_target.y -= m_target.height / 2;
            }
         }
      }
      
      override public function forceToValue() : void
      {
         super.forceToValue();
         if(this.m_isAllComplete == false && m_complete == false && this.m_isCenter == true)
         {
            if(m_property == "x")
            {
               m_target.x -= m_target.width / 2;
            }
            if(m_property == "y")
            {
               m_target.y -= m_target.height / 2;
            }
         }
      }
      
      public function isCenterXY(param1:Boolean) : void
      {
         this.m_isCenter = param1;
      }
      
      public function isAllCompleted() : Boolean
      {
         return this.m_isAllComplete;
      }
   }
}

