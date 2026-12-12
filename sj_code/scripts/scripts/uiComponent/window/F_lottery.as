package uiComponent.window
{
   import animation.ITween;
   import control.TweenControl;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   
   public class F_lottery extends Sprite implements ITween
   {
      
      private var m_items:Vector.<Object>;
      
      private var m_status:int;
      
      private var m_curIndex:int;
      
      private var m_srcIndex:int;
      
      private var m_dstIndex:int;
      
      private var m_curRound:int;
      
      private var m_dstRound:int;
      
      private var m_counter:int;
      
      private var m_moveTime:int;
      
      private var m_originTime:int;
      
      private var m_deltaTime:int;
      
      public function F_lottery()
      {
         super();
         this.m_items = new Vector.<Object>();
         this.m_dstRound = 2;
         this.m_originTime = 33;
         this.m_deltaTime = 20;
      }
      
      public function set dstRound(param1:int) : void
      {
         this.m_dstRound = param1;
      }
      
      public function set originTime(param1:int) : void
      {
         this.m_originTime = param1;
      }
      
      public function set deltaTime(param1:int) : void
      {
         this.m_deltaTime = param1;
      }
      
      public function set curIndex(param1:int) : void
      {
         if(param1 < this.m_items.length)
         {
            (this.m_items[this.m_curIndex]["select"] as MovieClip).visible = false;
            this.m_curIndex = param1;
         }
      }
      
      public function pushItem(param1:MovieClip) : void
      {
         var _loc2_:MovieClip = param1["select"] as MovieClip;
         if(Boolean(_loc2_))
         {
            _loc2_.mouseChildren = false;
            _loc2_.mouseEnabled = false;
            _loc2_.visible = false;
            this.m_items.push({
               "select":_loc2_,
               "lock":false
            });
            return;
         }
         throw Error("不能传入一个没有选中效果的MovieClip");
      }
      
      public function setLock(param1:int, param2:Boolean) : void
      {
         if(param1 >= 0 && param1 < this.m_items.length)
         {
            this.m_items[param1]["lock"] = param2;
         }
      }
      
      public function moveStart() : void
      {
         if(this.m_status == 0)
         {
            this.m_moveTime = this.m_originTime;
            this.m_curRound = 0;
            this.m_srcIndex = this.m_curIndex;
            TweenControl.getInstance().addTween(this);
         }
      }
      
      public function moveStop(param1:int) : void
      {
         this.m_dstIndex = param1;
         this.m_status = 1;
         if(param1 < 0 || param1 > this.m_items.length || Boolean(this.m_items[param1]["lock"]))
         {
            this.moveEnd();
         }
      }
      
      private function moveEnd() : void
      {
         this.m_status = 0;
         TweenControl.getInstance().removeTween(this);
         dispatchEvent(new Event(Event.COMPLETE));
      }
      
      private function moveToNext() : void
      {
         ++this.m_curIndex;
         if(this.m_curIndex >= this.m_items.length)
         {
            this.m_curIndex = 0;
         }
         if(this.m_curIndex == this.m_srcIndex)
         {
            ++this.m_curRound;
         }
         if(Boolean(this.m_items[this.m_curIndex]["lock"]))
         {
            this.moveToNext();
         }
         else
         {
            (this.m_items[this.m_curIndex]["select"] as MovieClip).visible = true;
         }
      }
      
      public function refresh(param1:int) : void
      {
         this.m_counter += param1;
         if(this.m_counter < this.m_moveTime)
         {
            return;
         }
         this.m_counter = 0;
         if(this.m_status == 2)
         {
            this.m_moveTime += this.m_deltaTime;
            if(this.m_curIndex == this.m_dstIndex)
            {
               this.moveEnd();
               return;
            }
         }
         else if(this.m_status == 1 && this.m_curRound >= this.m_dstRound && this.m_dstIndex == this.m_curIndex)
         {
            this.m_status = 2;
         }
         (this.m_items[this.m_curIndex]["select"] as MovieClip).visible = false;
         this.moveToNext();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
   }
}

