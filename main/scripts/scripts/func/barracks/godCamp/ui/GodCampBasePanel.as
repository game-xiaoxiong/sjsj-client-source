package func.barracks.godCamp.ui
{
   import flash.display.MovieClip;
   import func.barracks.godCamp.GodCampBuildingData;
   import func.barracks.godCamp.GodCampControl;
   import ui.commonComponent.CommonWindow;
   
   public class GodCampBasePanel extends CommonWindow
   {
      
      protected var m_funcData:GodCampBuildingData;
      
      protected var m_refreshType:int = 0;
      
      public function GodCampBasePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      public function get refreshType() : int
      {
         return m_refreshType;
      }
      
      public function set refreshType(param1:int) : void
      {
         m_refreshType = param1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_funcData = GodCampControl.getInstance().godCampFuncData;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         moveable = true;
      }
   }
}

