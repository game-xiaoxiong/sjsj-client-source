package func.LuckyGP.ui
{
   import control.gp.GPControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import func.LuckyGP.LuckyGPControl;
   import func.LuckyGP.data.LuckyGPData;
   import func.hunterHire.ui.RoleFashionUI;
   import func.rewardBubble.RewardBubbleControl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   
   public class LuckyGPPanel extends CommonWindow
   {
      
      private static const REWARD_ARR:Array = [18074,12058,22004];
      
      private var m_txtName:F_label;
      
      private var m_txtLeaveDay:F_label;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_fashionRole:RoleFashionUI;
      
      private var m_btnOpenGP:SimpleButton;
      
      private var m_funcData:LuckyGPData;
      
      private var m_btnReward:F_button;
      
      private var m_mcRewarded:MovieClip;
      
      public function LuckyGPPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_addInit() : void
      {
         super.abs_addInit();
         m_btnOpenGP.addEventListener("click",onOpenGPClick);
         m_btnReward.addEventListener("click",onRewardClick);
      }
      
      protected function onRewardClick(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < REWARD_ARR.length)
         {
            _loc2_.push([REWARD_ARR[_loc3_],1]);
            _loc3_++;
         }
         if(CommonUtils.checkBagEnoughWithId(_loc2_))
         {
            LuckyGPControl.getInstance().requestReward();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("背包已满");
         }
      }
      
      override protected function abs_removeInit() : void
      {
         super.abs_removeInit();
         m_btnOpenGP.removeEventListener("click",onOpenGPClick);
         m_btnReward.removeEventListener("click",onRewardClick);
      }
      
      private function onOpenGPClick(param1:MouseEvent) : void
      {
         GPControl.getInstance().openQuickPayPanel();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_txtLeaveDay = new F_label(m_mainView["fla_txtLeaveDay"]);
         m_txtName = new F_label(m_mainView["fla_txtName"]);
         m_txtName.restrictNum = 6;
         m_gridVec = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_gridVec.push(new F_absGrid(0,m_mainView["fla_grid" + _loc1_]));
            _loc1_++;
         }
         m_fashionRole = new RoleFashionUI(m_mainView["fla_mcRoleHolder"]);
         m_btnOpenGP = m_mainView["fla_btnOpenGP"];
         m_btnReward = new F_button(m_mainView["fla_btnReward"]);
         m_mcRewarded = m_mainView["fla_mcRewarded"];
         m_funcData = LuckyGPControl.getInstance().funcData;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "LuckyGP";
         mainViewClass = "LuckyGP_MainView_Mc";
      }
      
      override public function readyToUpdateWhenMainData(... rest) : void
      {
         super.readyToUpdateWhenMainData();
      }
      
      override protected function updateWhenFirstShow() : void
      {
         var _loc1_:int = 0;
         super.updateWhenFirstShow();
         _loc1_ = 0;
         while(_loc1_ < REWARD_ARR.length)
         {
            m_gridVec[_loc1_].addOrUpdateIcon(GameData.g_propList.getProp(REWARD_ARR[_loc1_]));
            _loc1_++;
         }
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         m_txtName.text = GameData.me.name;
         if(m_funcData.leaveDay <= 0)
         {
            m_txtLeaveDay.text = "0天";
         }
         else
         {
            m_txtLeaveDay.text = m_funcData.leaveDay.toString() + "天";
         }
         switch(m_funcData.rewardStatus)
         {
            case 0:
               m_btnOpenGP.visible = true;
               m_btnReward.visible = false;
               m_mcRewarded.visible = false;
               break;
            case 1:
               m_btnOpenGP.visible = false;
               m_btnReward.visible = true;
               m_mcRewarded.visible = false;
               break;
            case 2:
               m_btnOpenGP.visible = false;
               m_btnReward.enabled = false;
               m_mcRewarded.visible = true;
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         LuckyGPControl.getInstance().requestMainData();
         LuckyGPControl.getInstance().requestStartTick();
      }
      
      public function addRewardBubble() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_gridVec.length)
         {
            RewardBubbleControl.getInstance().addBubble(REWARD_ARR[_loc1_],1,new Point(m_gridVec[_loc1_].x,m_gridVec[_loc1_].y));
            _loc1_++;
         }
      }
   }
}

