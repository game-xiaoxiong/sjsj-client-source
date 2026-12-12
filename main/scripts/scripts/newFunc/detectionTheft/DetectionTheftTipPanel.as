package newFunc.detectionTheft
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.grid.F_absGrid;
   
   public class DetectionTheftTipPanel extends CommonWindow
   {
      
      private var rewardArr:Array = [[30398,10],[12236,1],[30398,20],[12236,1],[30398,30],[12236,2],[30398,50],[12236,3]];
      
      private var m_mc1:MovieClip;
      
      private var gridList:Vector.<F_absGrid>;
      
      private var rewardList:Vector.<F_button>;
      
      private var m_mc2:MovieClip;
      
      private var m_btnGO:SimpleButton;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_selectIndex:int;
      
      private var m_mcTip:MovieClip;
      
      private var m_mc3:MovieClip;
      
      private var m_txtArticle:TextField;
      
      private var m_mcTips:MovieClip;
      
      private var m_btnArray:SimpleButton;
      
      private var m_btnUnArray:SimpleButton;
      
      private var m_mc4:MovieClip;
      
      private var m_btn4Reward:SimpleButton;
      
      private var m_mc5:MovieClip;
      
      private var m_grid:F_absGrid;
      
      private var m_btn5Reward:SimpleButton;
      
      private var m_mc6:MovieClip;
      
      private var m_txtContent:TextField;
      
      private var m_btn6Reward:SimpleButton;
      
      public function DetectionTheftTipPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:PropBaseData = null;
         _loc1_ = 0;
         _loc2_ = null;
         super.abs_initChildrenName();
         m_mc1 = m_mainView["fla_mc1"];
         gridList = new Vector.<F_absGrid>();
         rewardList = new Vector.<F_button>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            if(_loc1_ < 4)
            {
               rewardList.push(new F_button(m_mc1["fla_btnReward" + _loc1_]));
               rewardList[_loc1_].addEventListener("click",onRewardItem);
            }
            gridList.push(new F_absGrid(0,m_mc1["fla_grid" + _loc1_]));
            _loc2_ = GameData.g_propList.getProp(rewardArr[_loc1_][0]);
            _loc2_.curHeapNum = rewardArr[_loc1_][1];
            gridList[_loc1_].addOrUpdateIcon(_loc2_);
            _loc1_++;
         }
         m_mc2 = m_mainView["fla_mc2"];
         m_mcTip = m_mc2["fla_mcTip"];
         m_btnGO = m_mc2["fla_btnGO"];
         m_btnGO.addEventListener("click",onUIClick);
         m_checkboxGroup = new F_checkBoxGroup();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_checkboxGroup.pushCheckBoxMc(m_mc2["fla_checkBox" + _loc1_] as MovieClip);
            _loc1_++;
         }
         m_checkboxGroup.unEnableSelectItem(GameData.me.country);
         m_checkboxGroup.selectLimit = 1;
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
         m_mc3 = m_mainView["fla_mc3"];
         m_txtArticle = m_mc3["fla_txtContent"];
         m_mcTips = m_mc3["fla_mcTips"];
         m_btnArray = m_mc3["fla_btnArray"];
         m_btnArray.addEventListener("click",onUIClick);
         m_btnUnArray = m_mc3["fla_btnUnArray"];
         m_btnUnArray.addEventListener("click",onUIClick);
         m_mc4 = m_mainView["fla_mc4"];
         m_btn4Reward = m_mc4["fla_btnReward"];
         m_btn4Reward.addEventListener("click",onUIClick);
         m_mc5 = m_mainView["fla_mc5"];
         m_grid = new F_absGrid(0,m_mc5["fla_grid"]);
         m_btn5Reward = m_mc5["fla_btnReward"];
         _loc2_ = GameData.g_propList.getProp(30398);
         _loc2_.curHeapNum = 50;
         m_grid.addOrUpdateIcon(_loc2_);
         m_btn5Reward.addEventListener("click",onUIClick);
         m_mc6 = m_mainView["fla_mc6"];
         m_btn6Reward = m_mc6["fla_btnReward"];
         m_txtContent = m_mc6["fla_txtContent"];
         m_btn6Reward.addEventListener("click",onUIClick);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DetectionTheft";
         mainViewClass = "DetectionTheftTip_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      private function onUIClick(param1:MouseEvent) : void
      {
         switch(param1.currentTarget)
         {
            case m_btnGO:
               DetectionTheftSend.getSpySetSpy(DetectionTheftControl.getInstance().setSypId,m_selectIndex);
               break;
            case m_btnArray:
            case m_btnUnArray:
               break;
            case m_btn4Reward:
            case m_btn6Reward:
               hide();
               break;
            case m_btn5Reward:
               DetectionTheftSend.getSpyCommitReward();
         }
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_checkboxGroup.firstSelectedItem());
         if(m_selectIndex != _loc2_)
         {
            m_selectIndex = _loc2_;
         }
      }
      
      private function onRewardItem(param1:MouseEvent) : void
      {
         var _loc2_:int = rewardList.indexOf(F_button(param1.currentTarget));
         DetectionTheftSend.getCatchReward(_loc2_ + 1);
      }
      
      private function initData() : void
      {
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            rewardList[_loc3_].visible = false;
            _loc3_++;
         }
         var _loc1_:int = DetectionTheftControl.getInstance().getRewardId(DetectionTheftControl.getInstance().catchNum);
         if(_loc1_ > 0)
         {
            rewardList[_loc1_ - 1].visible = true;
         }
         var _loc2_:Array = DetectionTheftControl.getInstance().rewardArray;
         if(_loc2_ && _loc2_[0])
         {
            rewardList[_loc2_[0] - 1].enabled = false;
         }
         if(DetectionTheftControl.getInstance().clueContent)
         {
            m_txtContent.text = DetectionTheftControl.getInstance().clueContent;
         }
         m_mc1.visible = false;
         m_mc2.visible = false;
         m_mc3.visible = false;
         m_mc4.visible = false;
         m_mc5.visible = false;
         m_mc6.visible = false;
         switch(DetectionTheftControl.getInstance().curPanelTip - 1)
         {
            case 0:
               m_mc1.visible = true;
               break;
            case 1:
               m_mc2.visible = true;
               break;
            case 2:
               m_mc3.visible = true;
               break;
            case 3:
               m_mc4.visible = true;
               break;
            case 4:
               m_mc5.visible = true;
               break;
            case 5:
               m_mc6.visible = true;
         }
      }
   }
}

