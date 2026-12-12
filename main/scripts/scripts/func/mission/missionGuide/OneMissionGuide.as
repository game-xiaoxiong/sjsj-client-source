package func.mission.missionGuide
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import ui.newGuide.NewGuideDataControl;
   import ui.newGuide.OneGuide;
   import ui.newGuide.OneGuideData;
   
   public class OneMissionGuide extends EventDispatcher
   {
      
      private var m_guideIndex:int;
      
      private var m_data:OneGuideData;
      
      private var m_myGuide:OneGuide;
      
      private var m_curIndex:int;
      
      public function OneMissionGuide(param1:int)
      {
         super();
         m_myGuide = new OneGuide();
      }
      
      public function get guideIndex() : int
      {
         return m_guideIndex;
      }
      
      private function startGuide() : void
      {
         if(m_data != null)
         {
            m_myGuide.addEventListener("complete",onOneGuideComplete);
            m_myGuide.resetData(m_data);
         }
         else
         {
            m_myGuide.resetData(null);
         }
      }
      
      public function showGuide(param1:int) : void
      {
         m_curIndex = param1 + 2000;
         m_data = NewGuideDataControl.getInstance().getTaskData(m_curIndex);
         startGuide();
      }
      
      private function onOneGuideComplete(param1:Event) : void
      {
         if(this.m_data.nextStep == 0)
         {
            this.m_curIndex++;
         }
         else
         {
            this.m_curIndex = this.m_data.nextStep;
         }
         m_data = NewGuideDataControl.getInstance().getTaskData(m_curIndex);
         if(!m_data)
         {
            this.m_myGuide.resetData(null);
            this.m_myGuide.removeEventListener("complete",onOneGuideComplete);
            this.dispatchEvent(new Event("complete"));
         }
         else
         {
            this.m_myGuide.resetData(m_data);
         }
      }
      
      public function destroy() : void
      {
         if(this.m_myGuide)
         {
            this.m_myGuide.clear();
            this.m_myGuide = null;
         }
         if(this.m_data)
         {
            this.m_data = null;
         }
      }
   }
}

