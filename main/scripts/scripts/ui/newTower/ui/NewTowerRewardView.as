package ui.newTower.ui
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.newTower.NewTowerControl;
   import ui.newTower.data.NewTowerData;
   import utils.CommonUtils;
   import utils.easing.TweenUtil;
   
   public class NewTowerRewardView extends CommonWindow
   {
      
      private var m_towerInnerUI:NewTowerInnerUI;
      
      private var m_btnConfirm:SimpleButton;
      
      private var m_txtFloor:TextField;
      
      private var m_txtTotalTime:TextField;
      
      private var m_funcData:NewTowerData;
      
      private var m_floorFlagUI:FloorFlagUI;
      
      public function NewTowerRewardView()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_funcData = NewTowerControl.getInstance().funcData;
         m_towerInnerUI = new NewTowerInnerUI(m_mainView["fla_mcTowerInner"],this);
         m_txtFloor = m_mainView["fla_txtFloor"];
         m_txtTotalTime = m_mainView["fla_txtTotalTime"];
         m_btnConfirm = m_mainView["fla_btnConfirm"];
         m_btnConfirm.addEventListener("click",onMouseClick);
         m_floorFlagUI = new FloorFlagUI(m_mainView["fla_mcFloorFlag"],this,0);
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         this.windowClose();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "NewTower";
         mainViewClass = "NEW_NSJ_Pata_Reward_Main_Spr";
         exclusiveType = 1;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override public function windowClose() : void
      {
         NewTowerControl.getInstance().openNewTowerPanel();
         TweenUtil.tweenTo(m_mainView,0.5,{
            "alpha":0,
            "onComplete":closePanel
         });
      }
      
      private function closePanel(param1:Object = null) : void
      {
         super.windowClose();
         m_mainView.alpha = 1;
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_towerInnerUI.updateLetterFoot();
         m_towerInnerUI.moveHead(m_funcData.enterPassFloor,m_funcData.justLayer);
         m_towerInnerUI.addEventListener("climbTowerStep",onAvatarMove);
         m_funcData.enterPassFloor = m_funcData.lastFloor;
         m_txtFloor.text = CommonUtils.getChineseNumStr(m_funcData.justLayer);
         m_txtTotalTime.text = CommonUtils.getChangeTimeFormat(m_funcData.justTotalTime,2);
         m_floorFlagUI.update(m_towerInnerUI.curFloor);
      }
      
      protected function onAvatarMove(param1:Event) : void
      {
         m_floorFlagUI.update(m_towerInnerUI.curFloor);
      }
   }
}

