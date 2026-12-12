package newFunc.miaoStore
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.fishinginsongjiang.FishingInSongJiangControll;
   import newFunc.dessertIsland.DessertIslandControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   import wx.events.ItemClickEvent;
   
   public class MiaoStorePanel extends CommonWindow
   {
      
      private var magnifying:int = 12;
      
      private var m_currentPage:int;
      
      private var m_page1Panel:MiaoStorePage1;
      
      private var m_page2Panel:MiaoStorePage2;
      
      private var m_tabBar:F_tabBar;
      
      private var m_btnCost:F_button;
      
      private var m_btnGet:F_button;
      
      private var m_btnSearchIsland:F_button;
      
      private var m_mcPercentage:TextField;
      
      private var m_mcProgress:MovieClip;
      
      private var m_mcActivity:MovieClip;
      
      private var m_gridCost:F_absGrid;
      
      private var m_txtCost:TextField;
      
      private var m_alert:Boolean = false;
      
      public function MiaoStorePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_page1Panel = new MiaoStorePage1(m_mainView["fla_mcPage1"] as MovieClip);
         m_page2Panel = new MiaoStorePage2(m_mainView["fla_mcPage2"] as MovieClip);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_btnCost = new F_button(m_mainView["fla_mcPage1"]["fla_btnCost"] as SimpleButton);
         m_btnCost.addEventListener("click",onClick);
         m_btnGet = new F_button(m_mainView["fla_mcPage1"]["fla_btnGet"] as SimpleButton);
         m_btnGet.addEventListener("click",onClick1);
         m_btnGet.visible = false;
         m_btnSearchIsland = new F_button(m_mainView["fla_mcPage1"]["fla_btnSearchIsland"] as SimpleButton);
         m_btnSearchIsland.addEventListener("click",onClick2);
         m_btnSearchIsland.visible = false;
         m_mcProgress = m_mainView["fla_mcPage1"]["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_mcPercentage = m_mainView["fla_mcPage1"]["fla_mcProgress"]["fla_mcPercentage"];
         m_mcActivity = m_mainView["fla_mcPage1"]["fla_mcActivity"];
         m_mcActivity.gotoAndStop(1);
         m_gridCost = new F_absGrid(0,m_mainView["fla_mcPage1"]["fla_hadYishi"]);
         m_gridCost.addOrUpdateIconByPropId(30203);
         m_txtCost = m_mainView["fla_mcPage1"]["fla_txtCost"];
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "MiaoStore";
         mainViewClass = "MiaoStorePanel";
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
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_page1Panel.visible = true;
               m_page2Panel.visible = false;
               updateReward();
               break;
            case 1:
               m_page1Panel.visible = false;
               m_page2Panel.visible = true;
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.update();
      }
      
      public function removebtnCost() : void
      {
         m_btnCost.visible = false;
         m_btnGet.visible = false;
         m_btnSearchIsland.visible = true;
      }
      
      public function updateReward() : void
      {
         var _loc3_:int = FishingInSongJiangControll.instance.m_allYishiProgress;
         m_mcActivity.gotoAndStop(_loc3_ + 1);
         m_mcPercentage.htmlText = _loc3_ + "/" + magnifying;
         var _loc1_:int = FishingInSongJiangControll.instance.m_getHuangYueYing;
         m_btnCost.visible = _loc3_ < 12;
         m_btnGet.visible = _loc3_ == 12 && _loc1_ != 1;
         m_btnSearchIsland.visible = _loc1_ == 1;
         var _loc2_:int = _loc3_ * 10;
         m_mcProgress.gotoAndStop(_loc2_);
         m_txtCost.text = FishingInSongJiangControll.instance.m_yishiNum + "/1";
      }
      
      public function update2() : void
      {
         m_page1Panel.update();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var evt:MouseEvent = param1;
         var confirmRequestExchange:* = function():void
         {
            if(!CommonUtils.checkBagEnoughWithNum(1,0))
            {
               PromptControl.getInstance().autoDestroyText("背包格子不够，整理背包再来哦");
               return;
            }
            FishingInSongJiangControll.instance.requestgetProgress();
         };
         var _yishiNum:int = FishingInSongJiangControll.instance.m_yishiNum;
         if(!m_alert)
         {
            if(!_yishiNum)
            {
               PromptControl.getInstance().autoDestroyText("遗石数量不足,请先合成遗石再来解锁遗迹哦");
               return;
            }
            _str = "是否使用1颗遗石解锁冰封遗迹？\n完全解锁遗迹可获得优+夏黄月英";
            _prompt = new PromptMsgCanCallBack(_str,"系统提示",4,confirmRequestExchange);
            _prompt.checkLabel = "本次登录不再提示";
            _prompt.checkBoxCallBack = onCheckBoxCallBack;
            PromptWindowControl.getInstance().prompt(_prompt);
         }
         else
         {
            if(!_yishiNum)
            {
               PromptControl.getInstance().autoDestroyText("遗石数量不足,请先合成遗石再来解锁遗迹哦");
               return;
            }
            FishingInSongJiangControll.instance.requestgetProgress();
         }
         this.updateReward();
      }
      
      private function onClick1(param1:MouseEvent) : void
      {
         FishingInSongJiangControll.instance.requestgetYueYing();
      }
      
      private function onClick2(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(180271,2);
         hide();
         DessertIslandControl.getInstance().closePanel();
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         m_alert = param1;
      }
   }
}

