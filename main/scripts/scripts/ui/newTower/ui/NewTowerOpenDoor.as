package ui.newTower.ui
{
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import ui.newTower.NewTowerControl;
   import ui.newTower.data.NewTowerConfigData;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class NewTowerOpenDoor extends CommonWindow
   {
      
      private var m_txtKeyNum:F_label;
      
      private var m_nextFloor:int;
      
      private var m_txtTip:F_label;
      
      private var m_grid:F_absGrid;
      
      private var m_btnChallenge:SimpleButton;
      
      private var m_btnNext:SimpleButton;
      
      private var m_btnOpen:SimpleButton;
      
      public function NewTowerOpenDoor()
      {
         super();
      }
      
      public function get nextFloor() : int
      {
         return m_nextFloor;
      }
      
      public function set nextFloor(param1:int) : void
      {
         m_nextFloor = param1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtKeyNum = new F_label(m_mainView["fla_txtKeyNum"]);
         m_txtKeyNum.bold = true;
         m_txtTip = new F_label(m_mainView["fla_txtTip"]);
         m_grid = new F_absGrid(0,m_mainView["fla_grid"]);
         m_btnNext = m_mainView["fla_btnNext"];
         m_btnChallenge = m_mainView["fla_btnChallenge"];
         m_btnNext.addEventListener("click",onMouseClick);
         m_btnChallenge.addEventListener("click",onChallengeClick);
         m_btnOpen = m_mainView["fla_btnOpen"];
         m_btnOpen.addEventListener("click",onMouseClick);
      }
      
      private function onChallengeClick(param1:MouseEvent) : void
      {
         NewTowerControl.getInstance().enterNewTower();
         this.hide();
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = NewTowerControl.getInstance().funcData.isGetSoul == 1;
         var _loc3_:int = _loc2_ ? 1 : 2;
         NewTowerControl.getInstance().requestOpenDoor(_loc3_);
         this.hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "NewTowerOpenDoor";
         mainViewClass = "NewTowerOpenDoor_Mc";
         m_layer = 10;
         closeByEsc = false;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_btnNext.visible = false;
         m_btnChallenge.visible = false;
         m_btnOpen.visible = false;
         var _loc1_:int = NewTowerControl.getInstance().funcData.keyNum;
         if(m_nextFloor == 1)
         {
            m_txtTip.text = "欢迎来到卧龙塔\n每通关十层即可用1把钥匙开启奖励";
            m_btnChallenge.visible = true;
            m_txtKeyNum.htmlText = "<b><font color=\'#ffffff\'>" + _loc1_ + "</font></b>";
            m_grid.removeIcon();
            return;
         }
         var _loc2_:int = Math.floor((m_nextFloor - 1) / 10) * 10;
         var _loc3_:Vector.<PropBaseData> = NewTowerConfigData.getInstance().getLayerDataItem(_loc2_).bigRewardVec;
         if(_loc2_ != m_nextFloor - 1)
         {
            PromptControl.getInstance().debugText("请勿使用ns指令跨过整十层",1);
         }
         if(NewTowerControl.getInstance().funcData.isGetSoul == 0)
         {
            m_grid.addOrUpdateIcon(_loc3_[1]);
         }
         else
         {
            m_grid.addOrUpdateIcon(_loc3_[0]);
         }
         if(m_nextFloor <= 70)
         {
            m_txtTip.text = StringUtil.format("当前已通关{0}~{1}层\n消耗1把钥匙获得以下奖励：",_loc2_ - 10 + 1,_loc2_);
            m_btnNext.visible = true;
         }
         else
         {
            m_btnOpen.visible = true;
            m_txtTip.text = StringUtil.format("你已经通关了最顶层\n消耗钥匙获得以下奖励：",_loc2_ - 10 + 1,_loc2_);
         }
         if(_loc1_ > 0)
         {
            m_txtKeyNum.htmlText = "<b><font color=\'#00cc00\'>" + _loc1_ + "</font></b>";
         }
         else
         {
            m_txtKeyNum.htmlText = "<b><font color=\'#ff0000\'>" + _loc1_ + "</font></b>";
         }
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         NewTowerControl.getInstance().exitPass();
      }
   }
}

