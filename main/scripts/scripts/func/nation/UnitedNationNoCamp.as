package func.nation
{
   import flash.display.DisplayObjectContainer;
   import func.barracks.godCamp.ui.GodCampFuncBtn;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class UnitedNationNoCamp extends CommonSubUI
   {
      
      private var m_btnCreate:GodCampFuncBtn;
      
      private var m_btnJoin:GodCampFuncBtn;
      
      public function UnitedNationNoCamp(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnCreate = new GodCampFuncBtn(m_content["fla_btnCreate"],119);
         m_btnJoin = new GodCampFuncBtn(m_content["fla_btnJoin"],120);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
   }
}

