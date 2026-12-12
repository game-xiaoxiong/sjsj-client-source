package funcFreshMan72.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import funcFreshMan72.FreshMan72Control;
   import funcFreshMan72.data.FreshMan72Data;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class FreshMan72Panel extends CommonWindow
   {
      
      private var m_txtTickCount:F_label;
      
      private var m_gridBigReward:F_absGrid;
      
      private var m_btnReward:SimpleButton;
      
      private var m_rewardItemVec:Vector.<FreshManRewardItem>;
      
      private var m_mcGot:MovieClip;
      
      private var m_funcData:FreshMan72Data;
      
      public function FreshMan72Panel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_funcData = FreshMan72Control.getInstance().funcData;
         m_txtTickCount = new F_label(m_mainView["fla_txtTickCount"]);
         m_txtTickCount.bold = true;
         m_gridBigReward = new F_absGrid(0,m_mainView["fla_gridBigReward"]);
         var _loc2_:PropBaseData = GameData.g_propList.getProp(10068);
         m_gridBigReward.addOrUpdateIcon(_loc2_);
         m_btnReward = m_mainView["fla_btnBigReward"];
         m_btnReward.addEventListener("click",onBigRewardClick);
         m_mcGot = m_mainView["fla_mcGot"];
         m_rewardItemVec = new Vector.<FreshManRewardItem>();
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            m_rewardItemVec.push(new FreshManRewardItem(m_mainView["fla_mcRewardItem" + _loc1_],this,_loc1_));
            _loc1_++;
         }
      }
      
      private function onBigRewardClick(param1:MouseEvent) : void
      {
         switch(m_funcData.finalRewardStatus)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("完成以下5个任务才可以领奖");
               break;
            case 1:
               if(CommonUtils.checkBagEnoughWithNum(1,0))
               {
                  FreshMan72Control.getInstance().requestFinalReward();
               }
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("你已经领过奖咯");
         }
      }
      
      public function updateTickCount() : void
      {
         if(m_loadCompleted)
         {
            m_txtTickCount.text = FreshMan72Control.getInstance().getTickCountStr();
         }
      }
      
      private function updateRewardItems() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_rewardItemVec.length)
         {
            m_rewardItemVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "FreshMan72";
         mainViewClass = "FreshMan72_MainView_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         updateRewardItems();
         updateBigReward();
      }
      
      private function updateBigReward() : void
      {
         switch(m_funcData.finalRewardStatus)
         {
            case 0:
               m_btnReward.filters = ColorTool.FILTER_GREY_COLOR;
               m_mcGot.visible = false;
               break;
            case 1:
               m_btnReward.filters = [];
               m_mcGot.visible = false;
               break;
            case 2:
               m_btnReward.filters = ColorTool.FILTER_GREY_COLOR;
               m_mcGot.visible = true;
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

