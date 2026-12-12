package newFunc.fiveYear
{
   import control.data.DataBackpackControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.StringUtil;
   import wx.events.ItemClickEvent;
   
   public class FiveYearPanel extends CommonWindow
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_mc3:MovieClip;
      
      private var m_txtBookNum:TextField;
      
      private var m_btnBook:SimpleButton;
      
      private var m_btnBooked:MovieClip;
      
      private var m_mcBg:MovieClip;
      
      private var m_mcTxt:MovieClip;
      
      private var m_pointVec:Vector.<MovieClip>;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_maxPage:int = 9;
      
      private var m_currentPage:int;
      
      private var m_curPage:int;
      
      private var m_mcRedPoint1:MovieClip;
      
      private var m_mcRedPoint2:MovieClip;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_mcHad1:MovieClip;
      
      private var m_mcHad2:MovieClip;
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_rewardVex:Vector.<RewardItem>;
      
      private var m_rewardNum:TextField;
      
      private var m_btnQiYuan:SimpleButton;
      
      private var m_btnGetGift:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_aniVec:Vector.<MovieClip>;
      
      private var m_mcDesc:MovieClip;
      
      private var m_pd1:Array;
      
      private var m_pd2:Array;
      
      private var frame:int = 1;
      
      private var frame_index:int = -1;
      
      public function FiveYearPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn3"]);
         m_tabBar.setButtonVisible(1,false);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_mc1 = m_mainView["fla_mcPage1"];
         m_txtBookNum = m_mc1["fla_txtBookNum"];
         m_btnBook = m_mc1["fla_btnBook"];
         m_btnBook.addEventListener("click",onBook);
         m_btnBooked = m_mc1["fla_btnBooked"];
         m_btnBooked.visible = false;
         m_btnBooked.filters = ColorTool.FILTER_GREY_COLOR;
         m_mcRedPoint = m_mc1["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
         m_mcHad1 = m_mc1["fla_mcHad1"];
         m_mcHad1.visible = false;
         m_mcHad2 = m_mc1["fla_mcHad2"];
         m_mcHad2.visible = false;
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByActId(82);
         m_pd1 = StringUtil.extractStringToNumberArray(_loc1_["Param1"]);
         m_pd2 = StringUtil.extractStringToNumberArray(_loc1_["Param2"]);
         var _loc3_:PropBaseData = GameData.g_propList.getProp(m_pd1[0]);
         if(_loc3_ != null)
         {
            _loc3_.curHeapNum = m_pd1[1];
         }
         m_grid1 = new F_absGrid(0,m_mc1["fla_mcGrid1"]);
         m_grid1.addOrUpdateIcon(_loc3_);
         var _loc4_:PropBaseData = GameData.g_propList.getProp(m_pd2[0]);
         if(_loc4_ != null)
         {
            _loc4_.curHeapNum = m_pd2[1];
         }
         m_grid2 = new F_absGrid(0,m_mc1["fla_mcGrid2"]);
         m_grid2.addOrUpdateIcon(_loc4_);
         m_mc2 = m_mainView["fla_mcPage2"];
         m_mcBg = m_mc2["fla_mcBg"];
         m_mcBg.gotoAndStop(1);
         m_mcTxt = m_mc2["fla_mcTxt"];
         m_mcTxt.gotoAndStop(1);
         m_pointVec = new Vector.<MovieClip>();
         _loc2_ = 0;
         while(_loc2_ < m_maxPage)
         {
            m_pointVec.push(m_mc2["fla_mcPoint" + (_loc2_ + 1)]);
            m_pointVec[_loc2_].gotoAndStop(1);
            m_pointVec[_loc2_].addEventListener("click",onClickPoint);
            m_pointVec[_loc2_].buttonMode = true;
            _loc2_++;
         }
         m_btnPageUp = m_mc2["fla_btnPrePage"] as SimpleButton;
         m_btnPageDown = m_mc2["fla_btnNextPage"] as SimpleButton;
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
         m_mc3 = m_mainView["fla_mcPage3"];
         m_rewardVex = new Vector.<RewardItem>();
         m_aniVec = new Vector.<MovieClip>();
         _loc5_ = 0;
         while(_loc5_ < 8)
         {
            m_rewardVex.push(new RewardItem(m_mc3["fla_mcItem" + _loc5_],_loc5_ + 1));
            m_aniVec.push(m_mc3["fla_mcAnimation" + (_loc5_ + 1)]);
            m_aniVec[_loc5_].visible = false;
            m_aniVec[_loc5_].gotoAndStop(1);
            _loc5_++;
         }
         m_btnQiYuan = m_mc3["fla_btnQiYuan"];
         m_btnQiYuan.addEventListener("click",onQiYuan);
         m_btnGetGift = m_mc3["fla_btnGetGift"];
         m_btnGetGift.addEventListener("click",onGetGift);
         m_btnGetGift.visible = false;
         m_rewardNum = m_mc3["fla_txtNum"];
         m_tip = new F_itemTip(m_mc3["Fla_btnTip"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>星河礼赞活动规则：</font>\n<font color=\'#00FF00\'>1.</font>每次祈愿需消耗2个拾光祈愿签，每日最多可祈愿8次，祈愿后可在第二日获取赞礼。\n<font color=\'#00FF00\'>2.</font>抽中周边奖励可前往背包双击周边道具，填写相关的邮寄信息后，将于活动结束后30个工作日内寄出。\n<font color=\'#00FF00\'>3.</font>每位小武将最多仅能概率抽取一件周边奖励（无论抽中什么周边）。\n<font color=\'#00FF00\'>4.</font>本次祈愿时间截止至12月18日，获取赞礼时间截止至12月25日。\n<font color=\'#00FF00\'>5.</font>剩余未使用的拾光祈愿签将在活动结束后自动回收，请小武将及时使用。\n<font color=\'#00FF00\'>6.</font>本次活动的最终解释权归神将世界官方所有。\n<font color=\'#00FF00\'>星河礼赞概率说明：</font>\n" + FiveYearControl.getInstance().getRatioDesc();
         m_mcRedPoint1 = m_mainView["fla_mcRedPoint1"];
         m_mcRedPoint1.visible = false;
         m_mcRedPoint2 = m_mainView["fla_mcRedPoint2"];
         m_mcRedPoint2.visible = false;
         m_mcDesc = m_mc3["fla_mcDesc"];
         m_currentPage = 3;
         m_curPage = 1;
      }
      
      private function onGetGift(param1:MouseEvent) : void
      {
         FiverYearSend.requestLotteryReward();
      }
      
      private function onQiYuan(param1:MouseEvent) : void
      {
         frame = 1;
         frame_index = -1;
         m_btnQiYuan.mouseEnabled = false;
         m_btnQiYuan.enabled = false;
         FiverYearSend.requestLottery();
      }
      
      private function onClickPoint(param1:MouseEvent) : void
      {
         var _loc2_:int = m_pointVec.indexOf(MovieClip(param1.currentTarget));
         m_curPage = _loc2_ + 1;
         update();
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            update();
         }
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            update();
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         if(this.m_tabBar.selectIndex == 2 && FiveYearControl.getInstance().m_redState == 0)
         {
            FiverYearSend.requestAllData(1);
         }
         this.update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "FiveYearPanel";
         mainViewClass = "SJ_FiveYearPanel_Main";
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
      
      private function onBook(param1:MouseEvent) : void
      {
         FiverYearSend.requestBook();
      }
      
      public function AnimationMove(param1:int) : void
      {
         frame_index = param1;
         m_aniVec[param1].addEventListener("enterFrame",onEnterFrame);
      }
      
      public function enableBtnQiYuan() : void
      {
         if(m_btnQiYuan)
         {
            m_btnQiYuan.mouseEnabled = true;
            m_btnQiYuan.enabled = true;
         }
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         if(frame_index == -1)
         {
            return;
         }
         if(frame == 31)
         {
            m_aniVec[frame_index].gotoAndStop(31);
            m_aniVec[frame_index].visible = false;
            this.isShowLotteryResult(frame_index,true);
            m_btnQiYuan.filters = null;
            m_btnQiYuan.mouseEnabled = true;
            m_btnQiYuan.enabled = true;
            m_aniVec[frame_index].removeEventListener("enterFrame",onEnterFrame);
         }
         else
         {
            frame += 1;
            m_aniVec[frame_index].gotoAndStop(frame);
            m_aniVec[frame_index].visible = true;
            this.isShowLotteryResult(frame_index,false);
            m_btnQiYuan.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnQiYuan.mouseEnabled = false;
            m_btnQiYuan.enabled = false;
         }
      }
      
      private function updateButton(param1:Boolean) : void
      {
         if(param1)
         {
            m_btnQiYuan.filters = null;
         }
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
               m_mc3.visible = false;
               this.updateBook();
               break;
            case 1:
               m_mc1.visible = false;
               m_mc2.visible = true;
               m_mc3.visible = false;
               this.updateNews();
               break;
            case 2:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = true;
               this.updateLottery();
         }
         m_mcRedPoint1.visible = this.ifGetGift();
         m_mcRedPoint2.visible = !FiveYearControl.getInstance().m_redState;
         m_rewardNum.text = DataBackpackControl.getInstance().getCountBySubType(23045);
      }
      
      private function updateBook() : void
      {
         m_txtBookNum.text = FiveYearControl.getInstance().m_bookNum;
         m_btnBook.visible = !FiveYearControl.getInstance().m_isGetreward;
         m_btnBooked.visible = FiveYearControl.getInstance().m_isGetreward;
         m_mcRedPoint.visible = !FiveYearControl.getInstance().m_isGetreward;
         m_mcHad1.visible = FiveYearControl.getInstance().m_had1;
         m_mcHad2.visible = FiveYearControl.getInstance().m_had2;
      }
      
      private function updateNews() : void
      {
         var _loc1_:int = 0;
         m_mcBg.gotoAndStop(m_curPage);
         _loc1_ = 0;
         while(_loc1_ < m_maxPage)
         {
            m_pointVec.push(m_mainView["fla_mcPoint" + (_loc1_ + 1)]);
            m_pointVec[_loc1_].gotoAndStop(1);
            _loc1_++;
         }
         m_pointVec[m_curPage - 1].gotoAndStop(2);
         if(m_curPage == 1)
         {
            m_btnPageUp.visible = false;
         }
         else
         {
            m_btnPageUp.visible = true;
         }
         if(m_curPage == m_maxPage)
         {
            m_btnPageDown.visible = false;
         }
         else
         {
            m_btnPageDown.visible = true;
         }
      }
      
      private function updateLottery() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_rewardVex[_loc1_].update();
            _loc1_++;
         }
         m_btnQiYuan.visible = !ifGetGift();
         m_btnGetGift.visible = ifGetGift();
         m_mcDesc.visible = !ifGetGift();
      }
      
      private function isShowLotteryResult(param1:int, param2:Boolean) : void
      {
         m_rewardVex[param1].isShow(param2);
      }
      
      private function ifGetGift() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:Array = FiveYearControl.getInstance().m_lotteryRewardList;
         if(_loc1_.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               if(_loc1_[_loc2_] == 2)
               {
                  return true;
               }
               _loc2_++;
            }
         }
         return false;
      }
   }
}

