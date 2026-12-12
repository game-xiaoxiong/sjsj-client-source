package newFunc.autumnHarvestFruit
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.sportGameThird.SportGameThirdControl;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import utils.StringUtil;
   import wx.events.ItemClickEvent;
   
   public class ShenliubeiActivityPanel extends CommonWindow
   {
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_currentPage:int;
      
      private var m_btnGo1:SimpleButton;
      
      private var m_btnGo2:SimpleButton;
      
      private var m_btnGo3:SimpleButton;
      
      private var m_tabBar:F_tabBar;
      
      private var m_itemList:Array;
      
      private var m_gridCost:F_absGrid;
      
      private var m_txtCost:TextField;
      
      private var m_btnCost:SimpleButton;
      
      private var m_btnBigReward:F_button;
      
      private var m_mcProgress:MovieClip;
      
      private var m_mcActivity:MovieClip;
      
      private var m_tageList:Array;
      
      private var m_gridList:Array;
      
      private var m_mcHadList:Array;
      
      private var rewardIdList:Array;
      
      private var costId:int = 18578;
      
      private var m_arr:Array;
      
      private var rewardTageList:Array = [250,500,750,1000];
      
      private var magnifying:int = 10;
      
      private var m_mcPercentage:TextField;
      
      private var m_actArr:Object;
      
      private var m_passArr:Array;
      
      private var m_btnList:Array;
      
      public function ShenliubeiActivityPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:PropBaseData = null;
         super.abs_initChildrenName();
         m_actArr = TopButtonControl.getInstance().getActitiyDataByActId(44);
         rewardIdList = StringUtil.extractStringToNumberInArray(m_actArr["Param1"]);
         m_passArr = StringUtil.extractStringToNumberArray(m_actArr["Param3"]);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_mc1 = m_mainView["fla_mc1"];
         m_mc2 = m_mainView["fla_mc2"];
         m_btnGo1 = m_mainView["fla_mc2"]["fla_btnGo1"];
         m_btnGo2 = m_mainView["fla_mc1"]["fla_btnGo2"];
         m_btnGo3 = m_mainView["fla_mc1"]["fla_btnGo3"];
         m_btnList = [];
         m_btnList.push(m_btnGo1,m_btnGo2,m_btnGo3);
         m_itemList = [];
         m_tageList = [];
         m_gridList = [];
         m_mcHadList = [];
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            if(_loc1_ < 4)
            {
               if(m_btnList[_loc1_])
               {
                  m_btnList[_loc1_].addEventListener("click",onGo);
                  m_btnList[_loc1_].visible = false;
                  if(m_passArr[_loc1_])
                  {
                     m_btnList[_loc1_].visible = true;
                  }
               }
               m_tageList.push(m_mainView["fla_mc2"]["fla_mcTage" + _loc1_]);
               m_tageList[_loc1_].gotoAndStop(1);
               m_gridList.push(new F_absGrid(_loc1_,m_mainView["fla_mc2"]["fla_grid" + _loc1_]));
               m_mcHadList.push(m_mainView["fla_mc2"]["fla_mcHad" + _loc1_]);
               m_mcHadList[_loc1_].visible = false;
               _loc2_ = GameData.g_propList.getProp(rewardIdList[_loc1_][0]);
               _loc2_.curHeapNum = rewardIdList[_loc1_][1];
               m_gridList[_loc1_].addOrUpdateIcon(_loc2_);
               m_gridList[_loc1_].addEventListener("click",onReward);
            }
            m_itemList.push(new ExchItem(m_mainView["fla_mc1"]["fla_mcExchangeItem" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_gridCost = new F_absGrid(0,m_mainView["fla_mc2"]["fla_gridCost"]);
         m_gridCost.addOrUpdateIconByPropId(int(m_actArr["Param2"]));
         m_txtCost = m_mainView["fla_mc2"]["fla_txtCost"];
         m_btnCost = m_mainView["fla_mc2"]["fla_btnCost"];
         m_btnCost.addEventListener("click",onCost);
         m_mcProgress = m_mainView["fla_mc2"]["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_mcPercentage = m_mainView["fla_mc2"]["fla_mcProgress"]["fla_mcPercentage"];
         m_mcActivity = m_mainView["fla_mc2"]["fla_mcActivity"];
         m_mcActivity.gotoAndStop(1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "AutumnHarvestFruit";
         mainViewClass = "ShenliubeiActivityPanel";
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
      
      public function showPage(param1:int) : void
      {
         m_currentPage = param1;
         update();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_arr = AutumnHarvestFruitControl.getInstance().m_timesArr;
         m_tabBar.setButtonGrey(2,true);
         if(m_arr)
         {
            if(m_arr.indexOf(rewardTageList[3]) != -1)
            {
               m_tabBar.setButtonGrey(2,false);
            }
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_mc1.visible = false;
               m_mc2.visible = true;
               updateReward();
               break;
            case 1:
               _loc1_ = m_arr.indexOf(rewardTageList[3]);
               if(_loc1_ == -1)
               {
                  m_currentPage = 1;
                  this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
                  PromptControl.getInstance().autoDestroyText("请先完成第一章（领取突破双股剑)");
                  return;
               }
               m_mc1.visible = true;
               m_mc2.visible = false;
               updateExchange();
         }
      }
      
      private function getReward(param1:int) : int
      {
         if(m_arr)
         {
            return m_arr[param1];
         }
         return 0;
      }
      
      private function updateReward() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         m_txtCost.text = AutumnHarvestFruitControl.getInstance().num + "/1";
         var _loc1_:Number = AutumnHarvestFruitControl.getInstance().progress;
         if(_loc1_ < rewardTageList[1])
         {
            m_mcPercentage.htmlText = "<font color=\'#000000\'>" + _loc1_ / magnifying + "%</font>";
         }
         else
         {
            m_mcPercentage.htmlText = "<font color=\'#000000\'>" + _loc1_ / magnifying + "%</font>";
         }
         m_mcActivity.visible = false;
         m_mcProgress.gotoAndStop(int(_loc1_ / magnifying));
         if(int(_loc1_ / 250))
         {
            m_mcActivity.gotoAndStop(int(_loc1_ / 250));
            m_mcActivity.visible = true;
         }
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            if(rewardTageList[_loc3_] > _loc1_)
            {
               m_gridList[_loc3_].enabled = false;
               m_tageList[_loc3_].gotoAndStop(1);
            }
            else
            {
               m_gridList[_loc3_].enabled = true;
               m_tageList[_loc3_].gotoAndStop(2);
            }
            _loc2_ = rewardTageList.indexOf(getReward(_loc3_));
            if(_loc2_ >= 0)
            {
               m_mcHadList[_loc2_].visible = true;
            }
            _loc3_++;
         }
      }
      
      private function updateExchange() : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc5_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < 5)
         {
            _loc6_ = _loc4_ + 1;
            _loc1_ = AutumnHarvestFruitControl.getInstance().getExchangeDataById(_loc6_);
            if(_loc1_)
            {
               _loc2_ = AutumnHarvestFruitControl.getInstance().getExchangeTimes(_loc6_);
               _loc3_ = StringUtil.extractStringToArray(_loc1_["Cost"]);
               _loc5_[0] = AutumnHarvestFruitControl.getInstance().getResNum(_loc3_[0]);
            }
            m_itemList[_loc4_].update(_loc1_,_loc6_,_loc2_,_loc3_,_loc5_);
            _loc4_++;
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         update();
      }
      
      private function openShow(param1:int) : void
      {
         if(param1 == -1)
         {
            SportGameThirdControl.getInstance().openPanel(5);
         }
         else
         {
            AdventureMapContorl.getInstance().openToPass(param1);
         }
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         hide();
         var _loc2_:int = m_btnList.indexOf(SimpleButton(param1.currentTarget));
         openShow(m_passArr[_loc2_]);
      }
      
      private function onCost(param1:MouseEvent) : void
      {
         AutumnHarvestFruitSend.requestAutumnHarvestFruit();
      }
      
      private function onReward(param1:MouseEvent) : void
      {
         var _loc2_:int = m_gridList.indexOf(F_absGrid(param1.currentTarget));
         AutumnHarvestFruitSend.requestAutumnHarvestFruitReward(rewardTageList[_loc2_]);
      }
   }
}

