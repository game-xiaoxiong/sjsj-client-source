package ui.profile
{
   import animation.ITween;
   import control.TweenControl;
   import control.room.RoomControl;
   import event.ParameterEvent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.EventDispatcher;
   import func.PKRace.PKRaceControl;
   import ui.base.BitmapNumber;
   import utils.SWFUtils;
   
   public class PKClock extends EventDispatcher implements ITween
   {
      
      public static const CHANGE_TIME:String = "CHANGE_TIME";
      
      private var m_content:MovieClip;
      
      private var m_mcClockHit:MovieClip;
      
      private var m_timer:int;
      
      private var m_countBitmap:BitmapNumber;
      
      private var m_origionX:Number;
      
      private var m_curShowTime:int;
      
      private var m_resName:String = "fla_number";
      
      private var m_numWidth:int = 35;
      
      public function PKClock(param1:MovieClip, param2:String = "fla_number", param3:int = 35)
      {
         super();
         m_content = param1;
         m_resName = param2;
         m_numWidth = param3;
         initName();
      }
      
      private function initName() : void
      {
         m_mcClockHit = m_content["fla_mcClockHit"] as MovieClip;
         m_mcClockHit.stop();
         m_countBitmap = new BitmapNumber(m_resName,m_numWidth);
         m_countBitmap.length = 2;
         SWFUtils.replaceDisplayObject(m_content["fla_mcNumber"],m_countBitmap);
         m_origionX = m_countBitmap.x;
      }
      
      public function startCountDown(param1:int) : void
      {
         TweenControl.getInstance().addTween(this);
         this.m_timer = param1 * 1000 + 999;
         this.countTime = this.m_timer / 1000;
      }
      
      public function setCountDown(param1:int) : void
      {
         TweenControl.getInstance().removeTween(this);
         this.m_timer = param1 * 1000 + 999;
         this.countTime = this.m_timer / 1000;
      }
      
      public function setState(param1:int) : void
      {
         if(param1 == 0)
         {
            m_mcClockHit.gotoAndStop(2);
         }
         else
         {
            m_mcClockHit.gotoAndStop(1);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         this.m_timer -= param1;
         if(this.m_timer > 0)
         {
            _loc2_ = this.m_timer / 1000;
            if(_loc2_ != this.m_curShowTime)
            {
               this.countTime = _loc2_;
               if(RoomControl.getInstance().checkInWheelRoom())
               {
                  PKRaceControl.getInstance().setWarTime(_loc2_);
               }
            }
         }
         else
         {
            this.countTime = 0;
            TweenControl.getInstance().removeTween(this);
         }
      }
      
      public function stopCountDown() : void
      {
         TweenControl.getInstance().removeTween(this);
      }
      
      public function destroy() : void
      {
         TweenControl.getInstance().removeTween(this);
      }
      
      public function set countTime(param1:int) : void
      {
         m_curShowTime = param1;
         this.dispatchEvent(new ParameterEvent("CHANGE_TIME",param1));
         m_countBitmap.number = param1;
         m_countBitmap.x = m_origionX + 48 - m_countBitmap.width / 2;
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function get self() : DisplayObject
      {
         return this.m_content;
      }
   }
}

