package func.anniversary2.history
{
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.anniversary2.Anniversary2Controller;
   import func.expedTreeman.task.ExpedTreeTaskData;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.LinkUtils;
   
   public class HistoryTaskDetailPanel extends CommonWindow
   {
      
      private var m_txtDesc:F_label;
      
      private var m_btnGo:F_button;
      
      private var m_mcAvatar:MovieClip;
      
      private var m_grid:F_absGrid;
      
      public var m_data:ExpedTreeTaskData;
      
      public function HistoryTaskDetailPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         m_mainView.x = 110;
         m_mainView.y = 55;
         super.abs_initChildrenName();
         m_txtDesc = new F_label(m_mainView["fla_txtDesc"]);
         m_mcAvatar = m_mainView["fla_mcAvatar"];
         m_mcAvatar.gotoAndStop(1);
         m_btnGo = new F_button(m_mainView["fla_btnGo"]);
         m_btnGo.addEventListener("click",onClickGo);
         this.m_grid = new F_absGrid(1,m_mainView["fla_mcGrid"]);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "HistoryTask_Res";
         mainViewClass = "SJ_HistoryTask_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         update();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function update() : void
      {
         var _loc1_:AdventureData = null;
         if(this.m_mainView)
         {
            this.m_grid.addOrUpdateIcon(null);
            if(this.m_data)
            {
               this.m_txtDesc.text = this.m_data.passDescription;
               this.m_mcAvatar.gotoAndStop(this.m_data.index);
               _loc1_ = AdventureModel.getInstance().getDataById(this.m_data.passId);
               if(_loc1_)
               {
                  if(_loc1_.rewardVec && _loc1_.rewardVec.length > 0)
                  {
                     this.m_grid.addOrUpdateIcon(_loc1_.rewardVec[0]);
                  }
               }
            }
         }
      }
      
      private function onClickGo(param1:MouseEvent) : void
      {
         LinkUtils.gotoTask(2,this.m_data.passId);
         Anniversary2Controller.instance.closePanel();
         this.hide();
      }
   }
}

