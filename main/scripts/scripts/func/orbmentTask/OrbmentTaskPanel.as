package func.orbmentTask
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   
   public class OrbmentTaskPanel extends CommonWindow
   {
      
      private var m_countryList:OrbmentTaskList;
      
      public function OrbmentTaskPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initName();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "OrbmentTaskPanel";
         mainViewClass = "OrbmentTaskPanel_OrbmentTask_Mc";
         exclusiveType = 4;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         if(this.m_loadCompleted)
         {
            if(OrbmentTaskModule.getInstance().currentSelectedCountry == 0)
            {
               this.m_countryList.visible = true;
               this.m_countryList.refresh();
            }
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.x = 70;
         this.y = 16;
         openInit();
      }
      
      private function initName() : void
      {
         m_countryList = new OrbmentTaskList(m_mainView["fla_mcTaskList"] as MovieClip);
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      private function openInit() : void
      {
         this.refresh();
      }
      
      private function refresh() : void
      {
      }
      
      override public function windowClose() : void
      {
         OrbmentTaskModule.getInstance().closePanel();
      }
   }
}

