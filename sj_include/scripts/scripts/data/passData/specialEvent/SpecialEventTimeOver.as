package data.passData.specialEvent
{
   import data.passData.PassData;
   
   public class SpecialEventTimeOver implements IPassSpecialEventData
   {
      
      private var m_limitTime:int;
      
      public function SpecialEventTimeOver(param1:int)
      {
         super();
         this.m_limitTime = param1;
      }
      
      public function get limitTime() : int
      {
         return this.m_limitTime;
      }
      
      public function receiveParam(param1:Array) : void
      {
      }
      
      public function get type() : int
      {
         return PassData.SPECIAL_EVENT_TIMELIMIT;
      }
   }
}

