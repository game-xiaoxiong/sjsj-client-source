package ui.tanabata
{
   import module.ActivityState;
   
   public class DrumsState extends ActivityState
   {
      
      public function DrumsState()
      {
         super();
      }
      
      public function resetDate(param1:Number, param2:Number, param3:Number) : void
      {
         m_prepareTime = new Date(param1 * 1000);
         m_startTime = new Date(param2 * 1000);
         m_endTime = new Date(param3 * 1000);
         init();
      }
   }
}

