package ui.newTower.ui
{
   import control.MoneyControl;
   import control.data.DataBackpackControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.newTower.NewTowerControl;
   import ui.newTower.data.NewTowerConfigData;
   import ui.newTower.data.NewTowerData;
   import ui.newTower.protocal.NewTowerSend;
   import ui.pata.PaTaControl;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class NewTowerMainView extends CommonWindow
   {
      
      private var m_funcData:NewTowerData;
      
      private var m_btnStart:SimpleButton;
      
      private var m_txtClueNum:TextField;
      
      private var m_mcLittleTower:NewLittleTower;
      
      private var m_selectFloor:int;
      
      private var m_gridSoul:F_absGrid;
      
      private var m_newTowerInnerUI:NewTowerInnerUI;
      
      private var m_mcMaskVec:Vector.<NewTowerSecretMask> = new Vector.<NewTowerSecretMask>();
      
      private var m_txtCurFloor:TextField;
      
      private var m_txtYestFloor:TextField;
      
      private var m_btnGetSoul:SimpleButton;
      
      private var m_btnGetFloorReward:SimpleButton;
      
      private var m_btnHeroBoard:SimpleButton;
      
      private var m_mcRewarded:MovieClip;
      
      private var m_txtKeyNum:TextField;
      
      private var m_mcMoveTip:MoveTip;
      
      private var m_floorFlagUI:FloorFlagUI;
      
      private var m_gridBreadSoul:F_absGrid;
      
      private var m_btnRestart:SimpleButton;
      
      private var m_btnGPClear:SimpleButton;
      
      private var m_mcGetSoul:MovieClip;
      
      private var m_mcGetEnergy:MovieClip;
      
      public function NewTowerMainView()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:NewTowerSecretMask = null;
         super.abs_initChildrenName();
         m_mcGetEnergy = m_mainView["fla_mcGetEnergy"];
         m_mcGetSoul = m_mainView["fla_mcGetSoul"];
         m_mcGetEnergy.visible = false;
         m_mcGetSoul.visible = false;
         m_btnStart = m_mainView["fla_btnStart"];
         m_btnStart.addEventListener("click",onStartClick);
         m_funcData = NewTowerControl.getInstance().funcData;
         m_newTowerInnerUI = new NewTowerInnerUI(m_mainView["fla_mcTowerInner"],this);
         m_newTowerInnerUI.addEventListener("climbTowerEnd",onHeadMoveEnd);
         m_gridSoul = new F_absGrid(0,m_mcGetSoul["fla_gridSoulReward"]);
         var _loc3_:PropBaseData = GameData.g_propList.getProp(10049);
         m_gridSoul.addOrUpdateIcon(_loc3_);
         m_txtClueNum = m_mcGetSoul["fla_txtClueNum"];
         m_txtCurFloor = m_mainView["fla_txtCurFloor"];
         m_txtYestFloor = m_mainView["fla_txtYestRecord"];
         m_btnGPClear = m_mainView["fla_btnGpStart"];
         m_btnGetSoul = m_mcGetSoul["fla_btnGetSoul"];
         m_btnGetFloorReward = m_mainView["fla_btnGetReward"];
         m_btnHeroBoard = m_mainView["fla_btnHeroBoard"];
         m_mcRewarded = m_mainView["fla_mcRewarded"];
         m_txtKeyNum = m_mainView["fla_txtKeyNum"];
         m_btnRestart = m_mainView["fla_btnRestart"];
         m_btnRestart.addEventListener("click",onRestartClick);
         m_mcMoveTip = new MoveTip(m_mainView["fla_mcMoveTip"],this,0);
         m_mcLittleTower = new NewLittleTower(m_mainView["fla_mcLittleTower"],this);
         m_floorFlagUI = new FloorFlagUI(m_mainView["fla_mcFloorFlag"],this,0);
         m_gridBreadSoul = new F_absGrid(0,m_mcGetSoul["fla_gridBreakSoul"]);
         m_gridBreadSoul.addOrUpdateIcon(GameData.g_propList.getProp(30097));
         m_newTowerInnerUI.addEventListener("climbTowerStep",onAvatarMove);
         m_btnGPClear.addEventListener("click",onGpClearClick);
         _loc2_ = 1;
         while(_loc2_ <= 12)
         {
            _loc1_ = new NewTowerSecretMask(m_mcGetSoul["fla_mcMask" + _loc2_],this,_loc2_);
            m_mcMaskVec.push(_loc1_);
            _loc1_.update();
            _loc2_++;
         }
      }
      
      private function onGpClearClick(param1:MouseEvent) : void
      {
         NewTowerControl.getInstance().openClearPanel();
      }
      
      private function onRestartClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         var _loc4_:String = null;
         if(m_funcData.lastFloor <= 1)
         {
            PromptControl.getInstance().autoDestroyText("海拔太低了，无法使用降落伞");
            return;
         }
         if(m_funcData.restartTime < 1)
         {
            _loc3_ = "每日首次使用降落伞<font color=\'#009900\'>免费</font>\n使用后将回到<font color=\'#ff0000\'>底层</font>";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",4);
            _loc2_.yesLabel = "立即使用";
            _loc2_.noLabel = "取消";
            _loc2_.yesCallBack = restartNow;
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            if(MoneyControl.getInstance().gold >= 10)
            {
               _loc4_ = "\'#009900\'";
            }
            else
            {
               _loc4_ = "\'#ff0000\'";
            }
            _loc3_ = "本日免费跳伞机会用完\n本次需要消耗<font color=" + _loc4_ + ">10元宝</font>\n使用后将回到<font color=\'#ff0000\'>底层</font>";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",4);
            _loc2_.yesLabel = "立即使用";
            _loc2_.noLabel = "取消";
            _loc2_.tipContent = "拥有的元宝数量:" + MoneyControl.getInstance().gold.toString();
            _loc2_.yesCallBack = restartNow;
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         PromptControl.getInstance().autoDestroyText("快使用降落伞，哼哼哈嘻");
      }
      
      private function restartNow() : void
      {
         NewTowerSend.requestRestart();
      }
      
      protected function onAvatarMove(param1:Event) : void
      {
         m_floorFlagUI.update(m_newTowerInnerUI.curFloor);
      }
      
      public function showMoveTip(param1:int, param2:int, param3:int) : void
      {
         m_mcMoveTip.show(param1,647,param3 - 83);
      }
      
      public function hideMoveTip() : void
      {
         m_mcMoveTip.hide();
      }
      
      protected function onHeadMoveEnd(param1:Event) : void
      {
         PromptControl.getInstance().debugText("头像移动完毕");
      }
      
      protected function onStartClick(param1:MouseEvent) : void
      {
         if(m_funcData.lastFloor == 0)
         {
            NewTowerControl.getInstance().openDoorPanel(1);
            return;
         }
         NewTowerControl.getInstance().enterNewTower();
      }
      
      private function onLoadingFightResCompleted() : void
      {
      }
      
      protected function onHeroBoardClick(param1:MouseEvent) : void
      {
         PaTaControl.getInstance().showHeroBoard();
      }
      
      protected function onChangeBtn(param1:MouseEvent) : void
      {
         var _loc2_:int = int(String(param1.target.name).substring(7));
         m_selectFloor = _loc2_;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "NewTower";
         mainViewClass = "NEW_NSJ_Pata_Main_Spr";
         exclusiveType = 1;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         NewTowerControl.getInstance().startToLoadUI();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         m_floorFlagUI.update(m_funcData.lastFloor);
         updateFloorByCurFloor();
         updateMask();
         m_txtCurFloor.text = m_funcData.lastFloor.toString() + "层";
         m_txtKeyNum.text = "x" + m_funcData.keyNum.toString();
         updateSoulRewardItem();
         updateYestRewardItem();
      }
      
      private function updateSoulRewardItem() : void
      {
         m_txtClueNum.text = m_funcData.clueNum.toString();
         if(m_funcData.checkClueEnough())
         {
            m_btnGetSoul.filters = [];
            m_btnGetSoul.addEventListener("click",onGetSoulClick);
         }
         else
         {
            m_btnGetSoul.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnGetSoul.removeEventListener("click",onGetSoulClick);
         }
      }
      
      private function updateYestRewardItem() : void
      {
         m_txtYestFloor.text = m_funcData.yestMaxFloor.toString() + "层";
         m_mcRewarded.visible = !m_funcData.yestRewardEnable;
         if(m_funcData.yestMaxFloor > 0 && m_funcData.yestRewardEnable)
         {
            m_btnGetFloorReward.filters = [];
            m_btnGetFloorReward.addEventListener("click",onGetYestReward);
         }
         else
         {
            m_btnGetFloorReward.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnGetFloorReward.removeEventListener("click",onGetYestReward);
         }
      }
      
      private function onGetYestReward(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Vector.<PropBaseData> = NewTowerConfigData.getInstance().getLayerDataItem(m_funcData.yestMaxFloor).yestRewardVec;
         var _loc4_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_.push([_loc2_[_loc3_].itemId,_loc2_[_loc3_].curHeapNum]);
            _loc3_++;
         }
         if(DataBackpackControl.getInstance().checkBagEnoughWithItemList(_loc4_))
         {
            NewTowerSend.requestYestReward();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("背包满，无法领取奖励");
         }
      }
      
      protected function onGetSoulClick(param1:MouseEvent) : void
      {
         if(CommonUtils.checkBagEnoughWithNum(1,0))
         {
            NewTowerControl.getInstance().requestClueReward();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("背包满，无法领取奖励");
         }
      }
      
      private function updateMask() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_mcMaskVec.length)
         {
            m_mcMaskVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      private function updateFloorByCurFloor() : void
      {
         if(m_funcData.lastFloor <= 28)
         {
            m_newTowerInnerUI.y = -690;
         }
         else if(m_funcData.lastFloor <= 56)
         {
            m_newTowerInnerUI.y = -300;
         }
         else
         {
            m_newTowerInnerUI.y = 22;
         }
         m_newTowerInnerUI.moveHead(m_funcData.lastFloor,m_funcData.lastFloor + 1);
         m_newTowerInnerUI.updateLetterFoot();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         if(m_funcData.isGetSoul == 0)
         {
            m_mcGetSoul.visible = true;
            m_mcGetEnergy.visible = false;
         }
         else
         {
            m_mcGetEnergy.visible = true;
            m_mcGetSoul.visible = false;
         }
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      public function testAvatar() : void
      {
         m_newTowerInnerUI.moveHead(1,80);
      }
   }
}

