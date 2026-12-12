package func.OldPlayerBack.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.OldPlayerBack.OldPlayerBackControl;
   import func.OldPlayerBack.protocal.OldPlayerBackSend;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   
   public class OldPlayerBackXunyuPanel extends CommonWindow
   {
      
      private var m_grid:F_absGrid;
      
      private var m_btn:SimpleButton;
      
      private var m_mcGot:MovieClip;
      
      public function OldPlayerBackXunyuPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_grid = new F_absGrid(0,m_mainView["fla_grid"]);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(10151);
         _loc1_.soulBallLv = 100;
         m_grid.addOrUpdateIcon(_loc1_);
         m_btn = m_mainView["fla_btn"];
         m_btn.addEventListener("click",onMouseClick);
         m_mcGot = m_mainView["fla_mcGot"];
         m_mcGot.visible = false;
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         OldPlayerBackSend.request_recurrence_reward();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "OldPlayerBackXunyu";
         mainViewClass = "OldPlayerBackXunyu_Mainview_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
         var _loc1_:int = OldPlayerBackControl.getInstance().funcData.xunyuStatus;
         if(_loc1_ == 1)
         {
            OldPlayerBackSend.request_recurrence_reward();
         }
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         var _loc1_:int = OldPlayerBackControl.getInstance().funcData.xunyuStatus;
         switch(_loc1_ - 1)
         {
            case 0:
               m_btn.visible = true;
               m_mcGot.visible = false;
               break;
            case 1:
               m_btn.visible = false;
               m_mcGot.visible = true;
               break;
            default:
               m_btn.visible = false;
               m_mcGot.visible = false;
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         readyToUpdateWhenMainData();
      }
   }
}

