package uiComponent.text
{
   import animation.ITween;
   import control.TweenControl;
   import flash.events.Event;
   import flash.text.TextField;
   
   public class F_dialogTextField extends F_label implements ITween
   {
      
      private var m_speed:int = 15;
      
      private var m_htmlText:String;
      
      private var m_realText:String;
      
      private var m_timeCout:int;
      
      private var m_lastCount:int;
      
      private var m_lastLength:int;
      
      public function F_dialogTextField(param1:TextField)
      {
         super(param1);
      }
      
      public function set speed(param1:int) : void
      {
         this.m_speed = param1;
      }
      
      public function addText(param1:String) : void
      {
         this.m_htmlText = param1;
         this.m_text.htmlText = param1;
         this.m_realText = this.m_text.text;
         this.m_timeCout = 0;
         this.m_lastCount = -1;
         this.m_lastLength = 0;
         this.refresh(0);
         TweenControl.getInstance().addTween(this);
      }
      
      public function skip(param1:int) : void
      {
         this.refresh(param1);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:String = null;
         var _loc6_:int = 0;
         this.m_timeCout += param1;
         var _loc3_:int = this.m_timeCout * 30 / 1000;
         var _loc4_:String = this.m_htmlText.substring(this.m_lastCount + 1,this.m_htmlText.length);
         var _loc5_:int = 0;
         while(_loc5_ < this.m_htmlText.length - this.m_lastCount)
         {
            if(this.m_lastLength >= _loc3_)
            {
               break;
            }
            if(_loc4_.charAt(_loc5_) == "<")
            {
               _loc6_ = _loc4_.search(">");
               if(_loc6_ == -1)
               {
                  this.m_lastCount = this.m_htmlText.length;
                  break;
               }
               _loc5_ = 0;
               _loc4_ = _loc4_.substr(_loc6_ + 1,_loc4_.length);
               this.m_lastCount += _loc6_ + 1;
            }
            else
            {
               ++this.m_lastLength;
            }
            _loc5_++;
         }
         this.m_lastCount += _loc5_;
         if(this.m_lastCount >= this.m_htmlText.length)
         {
            this.m_lastCount = this.m_htmlText.length;
            this.over();
         }
         _loc2_ = this.m_htmlText.substring(0,this.m_lastCount);
         this.m_text.htmlText = _loc2_;
      }
      
      private function over() : void
      {
         TweenControl.getInstance().removeTween(this);
         dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

