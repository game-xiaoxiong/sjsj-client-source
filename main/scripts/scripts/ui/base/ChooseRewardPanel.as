package ui.base
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonCheckBox;
   import ui.commonComponent.CommonCheckBoxGroup;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   
   public class ChooseRewardPanel extends CommonWindow
   {
      
      private static var g_instance:ChooseRewardPanel;
      
      private static const GRID_NUM:int = 3;
      
      private var m_mcCheckBoxVec:Vector.<CommonCheckBox>;
      
      private var m_group:CommonCheckBoxGroup;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_btnConfirm:SimpleButton;
      
      private var m_rewardVec:Vector.<PropBaseData>;
      
      private var m_clickFunc:Function;
      
      public function ChooseRewardPanel(param1:MovieClip = null)
      {
         if(!g_instance)
         {
            super(param1);
            return;
         }
         throw Error("单例");
      }
      
      public static function getInstance() : ChooseRewardPanel
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new ChooseRewardPanel();
         return g_instance;
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_gridVec = new Vector.<F_absGrid>();
         m_mcCheckBoxVec = new Vector.<CommonCheckBox>();
         m_group = new CommonCheckBoxGroup();
         m_group.groupType = 0;
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_gridVec.push(new F_absGrid(0,m_mainView["fla_grid" + _loc1_]["fla_grid"]));
            m_group.pushCheckBox(new CommonCheckBox(m_mainView["fla_grid" + _loc1_]));
            _loc1_++;
         }
         m_btnConfirm = m_mainView["fla_btnConfirm"];
         m_btnConfirm.addEventListener("click",onConfirmClick);
      }
      
      private function onConfirmClick(param1:MouseEvent) : void
      {
         if(m_clickFunc != null)
         {
            if(m_group.getSelectedCheckBoxIndex().length > 0)
            {
               m_clickFunc(m_group.getSelectedCheckBoxIndex()[0]);
               this.hide();
            }
            else
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("请点选一个奖励");
            }
         }
      }
      
      override public function readyToUpdateWhenMainData(... rest) : void
      {
         if(rest.length > 0)
         {
            m_rewardVec = rest[0];
            m_clickFunc = rest[1];
         }
         super.readyToUpdateWhenMainData(rest);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ChooseReward";
         mainViewClass = "ChooseReward_MainView_Mc";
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
         var _loc1_:int = 0;
         super.updateWhenMainDataChange();
         _loc1_ = 0;
         while(_loc1_ < m_gridVec.length)
         {
            if(_loc1_ >= m_rewardVec.length)
            {
               m_gridVec[_loc1_].removeIcon();
               (m_mainView["fla_grid" + (_loc1_ + 1)] as MovieClip).visible = false;
            }
            else
            {
               (m_mainView["fla_grid" + (_loc1_ + 1)] as MovieClip).visible = true;
               m_gridVec[_loc1_].addOrUpdateIcon(m_rewardVec[_loc1_]);
            }
            _loc1_++;
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

