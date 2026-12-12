package control.skill
{
   import animation.ITween;
   import cfg.Global;
   import control.events.DamageDelayEvent;
   import control.vibrate.VibrateControl;
   import data.ShootData;
   import flash.events.EventDispatcher;
   
   public class SkiilShootDamageDelayTimer extends EventDispatcher implements ITween
   {
      
      private var m_delayTime:int;
      
      private var m_isArrive:Boolean;
      
      private var m_isMissArrive:Boolean = false;
      
      private var m_skillShootData:ShootData;
      
      private var m_index:int;
      
      private var m_timeOut:int = 30000;
      
      private var m_complete:Boolean;
      
      private var m_hasReportMiss:Boolean = false;
      
      public function SkiilShootDamageDelayTimer(param1:ShootData)
      {
         super();
         m_skillShootData = param1;
         if(m_skillShootData.damageDelay != null)
         {
            m_delayTime = m_skillShootData.damageDelay[m_index];
         }
      }
      
      public function get index() : int
      {
         return m_index;
      }
      
      public function get target() : Object
      {
         return m_skillShootData;
      }
      
      public function get complete() : Boolean
      {
         return m_complete;
      }
      
      public function get duration() : int
      {
         return m_delayTime;
      }
      
      public function set duration(param1:int) : void
      {
         m_delayTime = param1;
      }
      
      public function setarrive() : void
      {
         m_isArrive = true;
      }
      
      public function setMissArrive() : void
      {
         m_isMissArrive = true;
      }
      
      public function get Arrived() : Boolean
      {
         return m_isArrive;
      }
      
      public function get missArrived() : Boolean
      {
         return m_isMissArrive;
      }
      
      public function refresh(param1:int) : void
      {
         m_delayTime -= param1;
         if(m_isMissArrive && !m_hasReportMiss)
         {
            m_hasReportMiss = true;
            dispatchEvent(new DamageDelayEvent(DamageDelayEvent.HAS_MISS));
         }
         if(m_index == 0 && m_isArrive == false)
         {
            m_timeOut -= param1;
            if(m_timeOut <= 0)
            {
               dispatchEvent(new DamageDelayEvent(DamageDelayEvent.TIME_OUT));
               dispatchEvent(new DamageDelayEvent(DamageDelayEvent.COMPLETE));
            }
            return;
         }
         if(m_isArrive)
         {
            if(m_delayTime <= 0)
            {
               dispatchEvent(new DamageDelayEvent(DamageDelayEvent.START_HURTSTOP));
               actVibrate();
               m_index = m_index + 1;
               if(m_skillShootData.damageDelay == null)
               {
                  return;
               }
               if(m_index >= m_skillShootData.damageDelay.length)
               {
                  dispatchEvent(new DamageDelayEvent(DamageDelayEvent.COMPLETE));
               }
               else
               {
                  if(m_index <= 1)
                  {
                     m_delayTime = m_skillShootData.damageDelay[m_index];
                  }
                  else
                  {
                     m_delayTime = m_skillShootData.damageDelay[m_index] + m_delayTime;
                  }
                  trace("m_delayTimeCC:" + m_delayTime);
               }
            }
         }
      }
      
      private function actVibrate() : void
      {
         if(m_skillShootData.quiverTime == 0 && m_skillShootData.quiverID != 0)
         {
            VibrateControl.getInstance().addVibrateByCFGID(-1,Global.g_SceneManager,m_skillShootData.quiverID,m_skillShootData.quiverTime);
         }
      }
      
      public function destroy() : void
      {
         m_skillShootData = null;
      }
   }
}

