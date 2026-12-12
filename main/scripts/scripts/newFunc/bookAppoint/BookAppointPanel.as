package newFunc.bookAppoint
{
   import animation.ITween;
   import control.TweenControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.newPlayerSave2.NPSGridItem;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.CommonUtils;
   import utils.DateManage;
   import wx.events.ItemClickEvent;
   
   public class BookAppointPanel extends CommonWindow implements ITween
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_mc3:MovieClip;
      
      private var m_mcGridVec:Vector.<F_absGrid>;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_txtBookNum:TextField;
      
      private var m_btnBook:SimpleButton;
      
      private var m_btnBooked:MovieClip;
      
      private var m_btnGetReward:SimpleButton;
      
      private var m_mcGetReward:MovieClip;
      
      private var m_mcBg:MovieClip;
      
      private var m_mcTxt:MovieClip;
      
      private var m_pointVec:Vector.<MovieClip>;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_maxPage:int = 4;
      
      private var m_currentPage:int;
      
      private var m_curPage:int;
      
      private var m_txtLeftTime:TextField;
      
      private var m_txtTotalScore:TextField;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_taskVec1:Vector.<BookAppointTaskItem>;
      
      private var m_gridVec1:Vector.<NPSGridItem>;
      
      private var m_gunziEffVec1:Vector.<MovieClip>;
      
      private var m_mcProgress1:MovieClip;
      
      private var m_txtTotalCount:TextField;
      
      private var m_data:Object;
      
      private var COUNT:Array;
      
      private var PROGRESS:Array = [17,35,55,70,100];
      
      private var m_hole:HolePanel;
      
      private var m_tip:F_itemTip;
      
      private var m_tip1:F_itemTip;
      
      public function BookAppointPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc5_:int = 0;
         var _loc4_:PropBaseData = null;
         var _loc2_:int = 0;
         _loc5_ = 0;
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn3"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_mc1 = m_mainView["fla_mcPage1"];
         m_txtBookNum = m_mc1["fla_txtBookNum"];
         m_btnBook = m_mc1["fla_btnBook"];
         m_btnBook.addEventListener("click",onBook);
         m_btnBooked = m_mc1["fla_btnBooked"];
         m_btnBooked.visible = false;
         m_btnBooked.addEventListener("click",onBook);
         m_btnGetReward = m_mc1["fla_btnGetReward"];
         m_btnGetReward.addEventListener("click",onBook);
         m_mcGetReward = m_mc1["fla_mcHad"];
         m_mcGetReward.visible = false;
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByEvent("FIVE_YEAR_ORDER");
         var _loc3_:Array = CommonUtils.readRewardArrFromXML(_loc1_["Param3"]);
         m_mcGridVec = new Vector.<F_absGrid>();
         _loc5_ = 0;
         while(_loc5_ < 6)
         {
            m_mcGridVec.push(new F_absGrid(_loc5_ + 1,m_mc1["fla_mcGrid" + (_loc5_ + 1)] as MovieClip));
            _loc4_ = _loc3_[_loc5_];
            m_mcGridVec[_loc5_].addOrUpdateIcon(_loc4_);
            _loc5_++;
         }
         m_hole = new HolePanel(m_mc1["fla_mcHole"]);
         m_mcRedPoint = m_mc1["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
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
            _loc2_++;
         }
         m_btnPageUp = m_mc2["fla_btnPrePage"] as SimpleButton;
         m_btnPageDown = m_mc2["fla_btnNextPage"] as SimpleButton;
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
         m_currentPage = 1;
         m_curPage = 1;
         m_tip = new F_itemTip(m_mc1["fla_btnTips"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>活动说明：</font>\n<font color=\'#00FF00\'>1.</font>预约时间持续至器魂系统上线前一天。\n<font color=\'#00FF00\'>2.</font>器魂系统上线后，成功预约的小武将方可领取珍稀器魂奖励。\n<font color=\'#00FF00\'>3.</font>器魂（一代器灵）将于第三季度上线，敬请期待。";
         m_tip.visible = false;
         m_mc3 = m_mainView["fla_mcPage3"];
         m_txtLeftTime = m_mc3["fla_txtLeftTime"];
         m_txtLeftTime.text = "0";
         m_txtTotalScore = m_mc3["fla_txtTotalScore"];
         m_txtTotalScore.text = "0";
         m_btnAdd = m_mc3["fla_btnAdd"];
         m_btnAdd.addEventListener("click",onAdd);
         m_taskVec1 = new Vector.<BookAppointTaskItem>();
         m_gridVec1 = new Vector.<NPSGridItem>();
         m_gunziEffVec1 = new Vector.<MovieClip>();
         _loc5_ = 0;
         while(_loc5_ < 5)
         {
            m_gridVec1.push(new NPSGridItem(m_mc3["fla_mcGrid" + (_loc5_ + 1)],_loc5_ + 1,3));
            m_gunziEffVec1.push(m_mc3["fla_mcEff" + (_loc5_ + 1)]);
            m_gunziEffVec1[_loc5_].gotoAndStop(1);
            if(_loc5_ < 4)
            {
               m_taskVec1.push(new BookAppointTaskItem(m_mc3["fla_mcTaskItem" + (_loc5_ + 1)],_loc5_ + 1));
            }
            _loc5_++;
         }
         m_mcProgress1 = m_mc3["fla_mcProgress"];
         m_mcProgress1.gotoAndStop(1);
         m_txtTotalCount = m_mcProgress1["fla_mcPercentage"];
         m_txtTotalCount.text = "0";
         m_txtTotalCount.visible = false;
         m_tip1 = new F_itemTip(m_mc3["fla_btnTips"]);
         m_tip1.tipWidth = 420;
         m_tip1.tipContent = "<font color=\'#00FF00\'>一代重置活动说明</font>\n<font color=\'#00FF00\'>1.</font>活动任务每日刷新。\n<font color=\'#00FF00\'>2.</font>活动时间截止至9月17日，个人活动时间自登录游戏开始按14天计算。\n<font color=\'#00FF00\'>3.</font>该任务活动仅对未预约器魂的小武将开放。";
         m_data = BookAppointPanelControl.getInstance().getRewardDataById(1);
         COUNT = String(m_data["ProArr"]).split(",");
      }
      
      private function onMouseUpHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         if(param1.target is IMInteractive)
         {
            MouseControl.getInstance().onMouseUp(param1.target as IMInteractive);
         }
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
         if(this.m_tabBar.selectIndex == 3)
         {
            PromptControl.getInstance().autoDestroyText("敬请期待");
            return;
         }
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "BookAppointMent";
         mainViewClass = "SJ_BookAppointment_Main";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         TweenControl.getInstance().removeTween(m_hole);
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
         TweenControl.getInstance().addTween(m_hole);
         TweenControl.getInstance().removeTween(this);
         TweenControl.getInstance().addTween(this);
         update();
      }
      
      private function onBook(param1:MouseEvent) : void
      {
         BookAppointPanelSend.requestGetReward();
      }
      
      private function onAdd(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         _loc2_ = MallDataControl.getInstance().getMallDataByIndex(2806);
         var _loc3_:PropBaseData = GameData.g_propList.getProp(_loc2_.prop.itemId);
         ShopControl.getInstance().openBuyWindow(_loc3_,2,0,_loc2_,true);
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         var _loc1_:int = BookAppointPanelControl.getInstance().m_bookState;
         switch(_loc1_)
         {
            case 0:
               m_mc1.visible = false;
               m_mc3.visible = true;
               this.updateTask();
               break;
            case 1:
               m_mc1.visible = true;
               m_mc3.visible = false;
               this.updateBook();
         }
         m_mc2.visible = false;
      }
      
      private function updateBook() : void
      {
         m_txtBookNum.text = BookAppointPanelControl.getInstance().m_bookNum;
         m_btnBook.visible = !BookAppointPanelControl.getInstance().m_bookState;
         m_btnBooked.visible = BookAppointPanelControl.getInstance().m_bookState;
         m_mcRedPoint.visible = !BookAppointPanelControl.getInstance().m_bookState;
         m_btnGetReward.visible = !BookAppointPanelControl.getInstance().m_bookNum;
         m_mcGetReward.visible = BookAppointPanelControl.getInstance().m_bookNum;
      }
      
      private function updateNews() : void
      {
         m_mcBg.gotoAndStop(m_curPage);
         m_mcTxt.gotoAndStop(m_curPage);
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
      
      private function updateTask() : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         this.m_mcProgress1.gotoAndStop(1);
         var _loc3_:int = BookAppointPanelControl.getInstance().m_progress;
         var _loc1_:Array = BookAppointPanelControl.getInstance().m_rewardList;
         _loc5_ = 0;
         while(_loc5_ < 5)
         {
            m_gunziEffVec1[_loc5_].gotoAndStop(1);
            m_gridVec1[_loc5_].update();
            if(_loc5_ < 4)
            {
               m_taskVec1[_loc5_].update();
            }
            if(_loc3_ >= COUNT[_loc5_])
            {
               m_gunziEffVec1[_loc5_].gotoAndStop(2);
               this.m_mcProgress1.gotoAndStop(PROGRESS[_loc5_]);
               if(_loc1_.length > 0)
               {
                  _loc6_ = 0;
                  while(_loc6_ < _loc1_.length)
                  {
                     if(_loc1_[_loc6_] == _loc5_ + 1)
                     {
                        m_gunziEffVec1[_loc5_].gotoAndStop(1);
                     }
                     _loc6_++;
                  }
               }
            }
            _loc5_++;
         }
         var _loc7_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc2_:int = BookAppointPanelControl.getInstance().m_leftTime - _loc7_;
         var _loc4_:int = _loc2_ < 86400 ? 2 : 2;
         m_txtLeftTime.text = CommonUtils.getChangeTimeFormat(_loc2_,2,_loc4_);
         m_txtTotalScore.text = _loc3_;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         for each(var _loc2_:NPSGridItem in m_gridVec1)
         {
            _loc2_.refresh(param1);
         }
      }
   }
}

