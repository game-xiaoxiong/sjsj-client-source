package newFunc.starNightDance
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.dongzhuoExchange.data.DongzhuoExchangeData;
   import func.dongzhuoExchange.panel.DongzhuoExchangeItem;
   import soundPlayer.BackGroundSound;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import wx.events.ItemClickEvent;
   
   public class StarNightDancePanel extends CommonWindow
   {
      
      private var m_index:int;
      
      private var m_tabBar:F_tabBar;
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_currentPage:int;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 6;
      
      private var m_list:Array;
      
      private var m_itemList:Array;
      
      private var m_gridReward:F_absGrid;
      
      private var m_txtCpNum:TextField;
      
      private var m_txtNeedNum:TextField;
      
      private var m_txtMaterialNum:TextField;
      
      private var m_txtGotReward:TextField;
      
      private var m_getReward:SimpleButton;
      
      private var m_goHitOff:SimpleButton;
      
      private var m_addVecBtns:Vector.<SimpleButton>;
      
      private var m_contanierList:Vector.<StarNightDanceItem>;
      
      private var m_help:F_itemTip;
      
      private var m_btnHelp:F_itemTip;
      
      private var m_danceArr:Array;
      
      public function StarNightDancePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_mc1 = m_mainView["fla_mc1"];
         m_mc2 = m_mainView["fla_mc2"];
         m_help = new F_itemTip(m_mc1["fla_mcHelp"]);
         m_help.tipWidth = 340;
         m_help.tipContent = "<font color=\'#FFFF00\'>织情缘结:</font> 可用于兑换活动商店内的物品，是解锁相会貂蝉的前置条件之一\n<font color=\'#FFFF00\'>获取方式：</font>武魂结缘";
         m_btnhelp = new F_itemTip(m_mc1["fla_btnHelp"]);
         m_btnhelp.tipWidth = 420;
         m_itemList = [];
         _loc2_ = 0;
         while(_loc2_ < m_pageSize)
         {
            m_itemList.push(new DongzhuoExchangeItem(m_mc2["fla_mcExchangeItem" + _loc2_] as MovieClip,DongzhuoExchangeData.getExchangeDataByIndex(_loc2_)));
            _loc2_++;
         }
         var _loc3_:MovieClip = m_mc2["fla_mcPage"];
         m_btnPrePage = _loc3_["fla_btnPrePage"];
         m_btnNextPage = _loc3_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc3_["fla_textPageNum"];
         m_txtPageNum.text = "0/0";
         m_gridReward = new F_absGrid(0,m_mc1["fla_gridReward"]);
         m_gridReward.addOrUpdateIconByNormalId([10073,1,1]);
         m_txtCpNum = m_mc1["fla_txtCpNum"];
         m_txtNeedNum = m_mc1["fla_txtNeedNum"];
         m_txtMaterialNum = m_mc1["fla_txtMaterialNum"];
         m_txtGotReward = m_mc1["fla_txtGotReward"];
         m_getReward = m_mc1["fla_btnGetReward"] as SimpleButton;
         m_getReward.addEventListener("click",onGetRewardClick);
         m_goHitOff = m_mc1["fla_btnGoHitOff"] as SimpleButton;
         m_goHitOff.addEventListener("click",onOpenHitOffClick);
         m_addVecBtns = new Vector.<SimpleButton>();
         m_contanierList = new Vector.<StarNightDanceItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_addVecBtns.push(m_mc1["fla_btnAdd" + _loc1_]);
            m_addVecBtns[_loc1_].addEventListener("click",onAddClick);
            m_contanierList.push(new StarNightDanceItem(m_mc1["fla_mcContainer" + _loc1_],_loc1_));
            _loc1_++;
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         update();
      }
      
      private function onGetRewardClick(param1:MouseEvent) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         if(StarNightDanceControl.getInstance().cpNums >= 4 && StarNightDanceControl.getInstance().jieyuanNums >= 1100)
         {
            _loc2_ = new PromptMsgCanCallBack("你确认消耗<font color=\'#ff0063\'>织情缘结*1100</font>领取大奖<font color=\'#CC00FF\'>极貂蝉武魂</font>吗?","系统提示",2,onRequest);
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("需要满足条件才可解锁【相会貂蝉】");
         }
      }
      
      private function onRequest() : void
      {
         StarNightDanceSend.requestGetReward();
      }
      
      private function onOpenHitOffClick(param1:MouseEvent) : void
      {
         StarNightDanceControl.getInstance().selectPosition = 0;
         StarNightDanceControl.getInstance().openHitOffPanel();
      }
      
      private function onAddClick(param1:MouseEvent) : void
      {
         m_index = m_addVecBtns.indexOf(SimpleButton(param1.currentTarget)) + 1;
         StarNightDanceControl.getInstance().selectPosition = m_index;
         trace("我选择把情缘放在" + m_index + "号位置的舞池中");
         StarNightDanceControl.getInstance().openHitOffPanel();
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(this.m_curPage > 1)
         {
            this.m_curPage--;
            refreshPage();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(this.m_curPage < this.m_maxPage)
         {
            this.m_curPage++;
            refreshPage();
         }
      }
      
      public function refreshPage() : void
      {
         m_txtPageNum.text = this.m_curPage + "/" + this.m_maxPage;
         this.refreshView();
      }
      
      private function refreshView() : void
      {
         var _loc4_:DongzhuoExchangeItem = null;
         var _loc1_:DongzhuoExchangeData = null;
         var _loc3_:int = 0;
         var _loc2_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc3_ = 0;
         while(_loc3_ < this.m_pageSize)
         {
            _loc4_ = m_itemList[_loc3_];
            _loc1_ = m_list[_loc3_ + _loc2_];
            _loc4_.setData(_loc1_);
            _loc3_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "StarNightDance";
         mainViewClass = "StarNightDancePanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         BackGroundSound.getInstance().stopMusic(GameData.g_musicList[3]);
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
               m_mc1.visible = true;
               m_mc2.visible = false;
               updateActivity();
               break;
            case 1:
               m_mc1.visible = false;
               m_mc2.visible = true;
               updateExchange();
         }
      }
      
      private function updateActivity() : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         m_txtCpNum.text = "结缘共舞:" + StarNightDanceControl.getInstance().cpNums + "/4";
         m_txtNeedNum.text = "织情缘结:" + StarNightDanceControl.getInstance().jieyuanNums + "/1100";
         m_txtMaterialNum.text = StarNightDanceControl.getInstance().jieyuanNums;
         m_danceArr = StarNightDanceControl.getInstance().danceArr;
         _loc2_ = 1;
         while(_loc2_ < 5)
         {
            if(m_danceArr && m_danceArr[_loc2_])
            {
               _loc4_ = _loc2_ - 1;
               this.m_addVecBtns[_loc4_].visible = false;
               this.m_contanierList[_loc4_].updateAnimation(m_danceArr[_loc2_],_loc4_);
            }
            _loc2_++;
         }
         var _loc1_:int = StarNightDanceControl.getInstance().m_matchTimes;
         var _loc3_:int = StarNightDanceControl.getInstance().nextKeyTimes() - _loc1_;
         m_btnhelp.tipContent = "<font color=\'#00FF00\'> 活动说明：</font>\n 需要满足以下条件才可解锁相会貂蝉\n 前提条件（1）结缘共舞：在武魂结缘连到过4对官方情缘（例如孙策x大乔、孙尚香x刘备）；\n 前提条件（2）织情缘结：活动道具织情缘结数量满足1100个；\n 解锁相会貂蝉后，提交织情缘结1100个即可领取大奖<font color=\'#CC00FF\'>【极貂蝉武魂】</font>。\n <font color=\'#00FF00\'>武魂结缘玩法：</font>\n 1.点击武魂结缘或者【+】号按钮，前往武魂结缘界面；\n 2.将武魂两两相连，可获得织情缘结（不同的组合获得的织情缘结数量不同哦!如果连到官方情缘，情缘武魂们会进入舞池跳舞）；\n 3.页面上的四个武魂完成六次相连后才可进入下一轮，目前你已经完成了<font color=\'#00FF00\'>" + _loc1_ + "</font>轮；" + "\n 4.连到的官方情缘会出现在你选择进入的【+】对应舞池内跳舞，若未选择则随机进入舞池，是否选择舞池不影响最终共舞人数。" + "\n " + "<font color=\'#00FF00\'>活动道具：</font>" + "\n 织情缘结：武魂结缘中获取" + "\n 传讯飞星：活动副本虚空梦寐和致终末地中获取、商城购买";
         if(StarNightDanceControl.getInstance().cpNums >= 4 && StarNightDanceControl.getInstance().jieyuanNums >= 1100)
         {
            m_getReward.filters = [];
         }
         else
         {
            m_getReward.filters = F_button.FILTER_GREY_COLOR;
         }
         m_getReward.visible = !StarNightDanceControl.getInstance().m_getBigReward;
         m_txtCpNum.visible = !StarNightDanceControl.getInstance().m_getBigReward;
         m_txtNeedNum.visible = !StarNightDanceControl.getInstance().m_getBigReward;
         m_txtGotReward.visible = StarNightDanceControl.getInstance().m_getBigReward;
      }
      
      private function updateExchange() : void
      {
         var _loc1_:int = 0;
         this.m_list = DongzhuoExchangeData.getExchangeList();
         if(this.m_mainView)
         {
            _loc1_ = int(m_list.length);
            this.m_maxPage = 0;
            if(_loc1_ % this.m_pageSize == 0)
            {
               this.m_maxPage = _loc1_ / this.m_pageSize;
            }
            else
            {
               this.m_maxPage = int(_loc1_ / this.m_pageSize) + 1;
            }
            if(this.m_maxPage == 0)
            {
               this.m_curPage = 0;
            }
            this.refreshPage();
         }
      }
   }
}

