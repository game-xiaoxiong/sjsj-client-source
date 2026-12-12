package newFunc.deityWeaponLottery
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import utils.baseAnimation.AnimationFactory;
   import utils.baseAnimation.flow.AnimationFlowItem;
   import wx.events.ItemClickEvent;
   
   public class DeityWeaponLotteryPanel extends CommonWindow
   {
      
      private var m_mcShow:MovieClip;
      
      private var m_btnShow:SimpleButton;
      
      private var m_mcShowClose:SimpleButton;
      
      private var m_btnSelect:SimpleButton;
      
      private var m_btnExch:SimpleButton;
      
      private var m_tabBar:F_tabBar;
      
      private var m_mcRewardDesc:MovieClip;
      
      private var m_txtDesc:TextField;
      
      private var m_currentPage:int = 1;
      
      private var m_grid:F_absGrid;
      
      private var m_gridList:Array;
      
      private var m_txtRatioList:Vector.<TextField>;
      
      private var m_txtGold:TextField;
      
      private var m_txtProp:TextField;
      
      private var m_txtProgress:TextField;
      
      private var m_txtExch:TextField;
      
      private var m_mcProgress:MovieClip;
      
      private var m_btnList:Array;
      
      private var m_index:int;
      
      private var m_mcList:Array;
      
      private var m_priceArr:Array = [10,5,2];
      
      private var m_btnList1:Array;
      
      private var m_priceArr1:Array = [100,50,20];
      
      private var m_tage:int;
      
      private var canLottery:Boolean = true;
      
      public function DeityWeaponLotteryPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc3_:int = 0;
         var _loc1_:TextField = null;
         var _loc2_:SimpleButton = null;
         var _loc4_:SimpleButton = null;
         super.abs_initChildrenName();
         m_mcShow = m_mainView["fla_mcShow"];
         m_mcShow.visible = false;
         m_mcShowClose = m_mainView["fla_mcShow"]["fla_btnClose"];
         m_mcShowClose.addEventListener("click",onShowClose);
         m_btnShow = m_mainView["fla_btnTip"];
         m_btnShow.addEventListener("click",onShow);
         m_btnSelect = m_mainView["fla_btnSelect"];
         m_btnSelect.addEventListener("click",onSelect);
         m_mcRewardDesc = m_mcShow["fla_mcReward"];
         m_txtDesc = m_mcShow["fla_textDesc"];
         m_txtDesc.visible = false;
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mcShow["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mcShow["fla_btnPage2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_tabBar.selectIndex = 1;
         m_grid = new F_absGrid(0,m_mainView["fla_grid"]);
         m_gridList = [];
         m_txtRatioList = new Vector.<TextField>();
         m_btnList = [];
         m_mcList = [];
         m_btnList1 = [];
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            m_gridList.push(new F_absGrid(0,m_mcRewardDesc["fla_mc" + _loc3_]["fla_grid"]));
            _loc1_ = m_mcRewardDesc["fla_mc" + _loc3_]["fla_txtRatio"];
            m_txtRatioList.push(_loc1_);
            _loc2_ = m_mainView["fla_btnBuy" + _loc3_];
            _loc4_ = m_mainView["fla_btnBuy0" + _loc3_];
            _loc4_.addEventListener("click",onBuy1);
            m_mcList.push(m_mainView["fla_mc" + _loc3_]);
            _loc2_.addEventListener("click",onBuy);
            m_btnList1.push(_loc4_);
            m_btnList.push(_loc2_);
            _loc3_++;
         }
         m_txtGold = m_mainView["fla_textGold"];
         m_txtProp = m_mainView["fla_textProp"];
         m_txtExch = m_mainView["fla_textExch"];
         m_txtProgress = m_mainView["fla_textProgress"];
         m_mcProgress = m_mainView["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_btnExch = m_mainView["fla_btnExch"];
         m_btnExch.addEventListener("click",onExch);
      }
      
      private function onExch(param1:MouseEvent) : void
      {
         DeityWeaponLotteryControl.getInstance().openExchPanel();
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         var _loc2_:int = m_btnList.indexOf(SimpleButton(param1.currentTarget));
         m_tage = 1;
         if(DeityWeaponLotteryControl.getInstance().m_energy < m_priceArr[_loc2_])
         {
            PromptControl.getInstance().autoDestroyText("能源不足");
         }
         else if(canLottery)
         {
            m_index = _loc2_;
            canLottery = false;
            showAnimation();
            m_btnList[m_index].visible = false;
            m_btnList1[m_index].visible = false;
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("抽奖中");
         }
      }
      
      private function onBuy1(param1:MouseEvent) : void
      {
         var _loc2_:int = m_btnList1.indexOf(SimpleButton(param1.currentTarget));
         m_tage = 10;
         if(DeityWeaponLotteryControl.getInstance().m_energy < m_priceArr1[_loc2_])
         {
            PromptControl.getInstance().autoDestroyText("能源不足");
         }
         else if(canLottery)
         {
            m_index = _loc2_;
            canLottery = false;
            showAnimation();
            m_btnList[m_index].visible = false;
            m_btnList1[m_index].visible = false;
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("抽奖中");
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_txtDesc.visible = false;
               m_mcRewardDesc.visible = true;
               break;
            default:
               m_txtDesc.visible = true;
               m_mcRewardDesc.visible = false;
         }
      }
      
      private function onShow(param1:MouseEvent) : void
      {
         m_mcShow.visible = true;
         showCloseButton = false;
      }
      
      private function onShowClose(param1:MouseEvent) : void
      {
         m_mcShow.visible = false;
         showCloseButton = true;
      }
      
      private function onSelect(param1:MouseEvent) : void
      {
         DeityWeaponLotteryControl.getInstance().openSelectPanel();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DeityWeaponLottery";
         mainViewClass = "DeityWeaponLotteryPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         var _loc6_:F_absGrid = null;
         var _loc4_:TextField = null;
         var _loc2_:int = 0;
         var _loc7_:Array = null;
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         var _loc5_:PropBaseData = null;
         super.updateWhenFirstShow();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc7_ = DeityWeaponLotteryControl.getInstance().getPropArray(_loc2_ + 1);
            _loc1_ = DeityWeaponLotteryControl.getInstance().getRatio(_loc2_ + 1);
            _loc3_ = 0;
            while(_loc3_ < 5)
            {
               _loc6_ = new F_absGrid(0,m_mcRewardDesc["fla_mc" + _loc2_]["fla_grid" + _loc3_]);
               _loc4_ = m_mcRewardDesc["fla_mc" + _loc2_]["fla_txtRatio" + _loc3_];
               if(_loc7_ && _loc7_[_loc3_])
               {
                  _loc5_ = GameData.g_propList.getProp(_loc7_[_loc3_][0]);
                  _loc5_.curHeapNum = _loc7_[_loc3_][1];
                  _loc6_.addOrUpdateIcon(_loc5_);
               }
               if(_loc1_ && _loc1_[_loc3_])
               {
                  if(_loc2_ == 0)
                  {
                     m_txtRatioList[_loc2_].text = _loc1_[0] / 10 + "%";
                     _loc4_.text = _loc1_[_loc3_ + 1] / 10 + "%";
                  }
                  else
                  {
                     m_txtRatioList[_loc2_].text = _loc1_[0] / 100 + "%";
                     _loc4_.text = _loc1_[_loc3_ + 1] / 100 + "%";
                  }
               }
               _loc3_++;
            }
            _loc2_++;
         }
      }
      
      override public function hide() : void
      {
         super.hide();
         m_btnList[m_index].visible = true;
         m_btnList1[m_index].visible = true;
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         update();
         super.updateWhenShow();
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc3_:Number = NaN;
         var _loc4_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc1_:Array = DeityWeaponLotteryControl.getInstance().getSelectArray();
         m_grid.addOrUpdateIconByNormalId(_loc1_[DeityWeaponLotteryControl.getInstance().m_bigReward - 1]);
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            m_gridList[_loc5_].addOrUpdateIconByNormalId(_loc1_[DeityWeaponLotteryControl.getInstance().m_bigReward - 1]);
            _loc5_++;
         }
         var _loc2_:int = DeityWeaponLotteryControl.getInstance().m_bigReward - 1;
         _loc4_ = int(_loc1_[_loc2_][int(_loc1_[_loc2_].length - 1)]);
         m_txtGold.text = DeityWeaponLotteryControl.getInstance().m_buyCut;
         m_txtProp.text = DeityWeaponLotteryControl.getInstance().m_energy;
         m_txtExch.text = DeityWeaponLotteryControl.getInstance().m_exchNum;
         m_txtProgress.text = DeityWeaponLotteryControl.getInstance().m_luckValue + "/" + _loc4_;
         if(DeityWeaponLotteryControl.getInstance().m_luckValue >= _loc4_)
         {
            _loc3_ = 100;
         }
         else
         {
            _loc3_ = (DeityWeaponLotteryControl.getInstance().m_luckValue + 1) / (_loc4_ / 100);
         }
         m_mcProgress.gotoAndStop(Math.floor(_loc3_));
      }
      
      public function showAnimation() : void
      {
         m_mcList[m_index].stop();
         var _loc1_:AnimationFlowItem = AnimationFactory.getMcAnimation("DeityWeaponLottery_Animation_" + m_index,new Point(0,0),Global.g_SceneManager.getLayer(9));
         _loc1_.start();
         _loc1_.addEventListener("COMPLETE",onComplete);
      }
      
      protected function onComplete(param1:Event) : void
      {
         DeityWeaponLotterySend.requestDeityWeaponLottery(m_index + 1,m_tage);
         m_mcList[m_index].visible = true;
         m_mcList[m_index].play();
         m_btnList[m_index].visible = true;
         m_btnList1[m_index].visible = true;
         canLottery = true;
      }
   }
}

