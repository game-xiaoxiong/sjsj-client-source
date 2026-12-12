package func.sportGameThird.ui
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.utils.Dictionary;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportTorchData;
   import func.sportGameThird.protocal.SportSend;
   import func.yecha.protocal.YechaExchangeSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonAnnounceTabPage;
   import ui.commonComponent.CommonWindow;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import wx.events.ItemClickEvent;
   
   public class SportGameAnnouncePanel extends CommonWindow
   {
      
      public static const PARAM_SELECT_INDEX:String = "PARAM_SELECT_INDEX";
      
      public static const PARAM_SUB_INDEX:String = "PARAM_SUB_INDEX";
      
      public static const SUB_PAGE_ATTEND:int = 1;
      
      public static const SUB_PAGE_SCORE:int = 3;
      
      public static const SUB_PAGE_NATION:int = 5;
      
      public static const SUB_EXCHANGE:int = 6;
      
      public static const SUB_REWARD:int = 7;
      
      public static const SUB_PROGRESS:int = 2;
      
      public static const SUB_SOUL_STAR:int = 8;
      
      public static const SUB_PASS_TITTLE:int = 9;
      
      public static const SUB_DETECTIVE:int = 4;
      
      private var m_announcePage:CommonAnnounceTabPage;
      
      private var m_subPageHolder:SportGameAnnonceContainer;
      
      private var m_tip:F_itemTip;
      
      private var m_redPoint:MovieClip;
      
      private var m_subPageDic:Dictionary = new Dictionary();
      
      private var m_selectTabIndex:int = -1;
      
      private var m_updateTabIndex:int = -1;
      
      public function SportGameAnnouncePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      public function set selectTabIndex(param1:int) : void
      {
         m_selectTabIndex = param1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_subPageHolder = new SportGameAnnonceContainer(m_mainView,this,0);
         m_subPageHolder.addEventListener("itemClick",onIndexChange);
         if(SportGameThirdControl.getInstance().nowStep != 4)
         {
            m_subPageHolder.showSubPage(1);
         }
         else
         {
            m_subPageHolder.showSubPage(2);
         }
         m_announcePage = new CommonAnnounceTabPage(m_mainView,this,0);
         _loc1_ = 0;
         while(_loc1_ < m_announcePage.mcVec.length)
         {
            getSubPage(_loc1_ + 1);
            _loc1_++;
         }
         m_tip = new F_itemTip(m_mainView["fla_btnTips"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>说明：</font>\n<font color=\'#00FF00\'>1.</font>本届武运会报名采取随机分配阵营方式，进入阵营后可领取武币*10\n<font color=\'#00FF00\'>2.</font>赛程安排如下：7.10-7.23为初赛阶段，7.24-7.30为决赛阶段，7.31-8.6为颁奖阶段\n<font color=\'#00FF00\'>3.</font>个人积分可以从每天对应的赛程活动和额外项目中获取，个人积分按比例兑换为武币\n<font color=\'#00FF00\'>4.</font>开通武运亨通特权后，除享有600%的武币返利和专属称号外，还额外享有活动积分加成(每日额外项目除外)，初赛和决赛的活动积分加成只对初赛战绩生效\n<font color=\'#00FF00\'>5.</font>进入决赛阶段后，个人初赛战绩计算入决赛战绩上限为2500积分\n<font color=\'#00FF00\'>6.</font>武币兑换截止时间为7月30日23时，请各位小武将注意兑换时间\n<font color=\'#00FF00\'>7.</font>在竞技场、决斗王日程中，只取每天前5局(包括第5局)的积分计算战绩(注意：决斗王日程积分只对100级生效)\n<font color=\'#00FF00\'>8.</font>武运会期间，如发生网络掉线，网络延迟等情况导致失分的情况，不进行额外的补分操作";
         m_redPoint = m_mainView["fla_mcRedPoint"];
         m_redPoint.visible = false;
      }
      
      private function onIndexChange(param1:ItemClickEvent) : void
      {
         m_selectTabIndex = param1.index;
         SportGameThirdControl.getInstance()._clip = false;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SportGameThird";
         mainViewClass = "SportGameThird_MainView_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         YechaExchangeSend.request_yecha_echange_data();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override public function readyToUpdateWhenMainData(... rest) : void
      {
         var _loc2_:Object = null;
         if(rest.length > 0 && rest[0] != null)
         {
            _loc2_ = rest[0];
            for(var _loc3_ in _loc2_)
            {
               switch(_loc3_)
               {
                  case "PARAM_SELECT_INDEX":
                     m_selectTabIndex = _loc2_[_loc3_];
                     break;
                  case "PARAM_SUB_INDEX":
                     m_updateTabIndex = _loc2_[_loc3_];
               }
            }
         }
         super.readyToUpdateWhenMainData(rest);
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         var _loc2_:int = 0;
         var _loc1_:Boolean = SportGameThirdControl.getInstance().m_selectGuo > 0;
         if(!_loc1_)
         {
            _loc3_ = 3;
            while(_loc3_ <= 9)
            {
               (m_mainView["fla_btn" + _loc3_] as SimpleButton).visible = false;
               _loc3_++;
            }
         }
         else
         {
            _loc3_ = 3;
            while(_loc3_ <= 9)
            {
               (m_mainView["fla_btn" + _loc3_] as SimpleButton).visible = true;
               _loc3_++;
            }
         }
         _loc2_ = 1;
         while(_loc2_ <= 9)
         {
            if(SportGameThirdControl.getInstance().nowStep == 4 && (_loc2_ == 1 || _loc2_ == 4))
            {
               (m_mainView["fla_btn" + _loc2_] as SimpleButton).filters = ColorTool.FILTER_RED_COLOR;
               (m_mainView["fla_btn" + _loc2_] as SimpleButton).mouseEnabled = false;
            }
            else
            {
               (m_mainView["fla_btn" + _loc2_] as SimpleButton).filters = [];
               (m_mainView["fla_btn" + _loc2_] as SimpleButton).mouseEnabled = true;
            }
            _loc2_++;
         }
         super.updateWhenMainDataChange();
         if(m_updateTabIndex == -1)
         {
            m_subPageHolder.updateSubPage();
         }
         else
         {
            m_subPageHolder.updateSubPage(m_updateTabIndex);
         }
         if(m_selectTabIndex != -1)
         {
            m_subPageHolder.setTabPageIndex(m_selectTabIndex);
         }
         m_redPoint.visible = SportGameThirdControl.getInstance().m_isGetFree == 0 && SportGameThirdControl.getInstance().m_selectGuo != 0;
      }
      
      override protected function updateWhenShow() : void
      {
         var _torchData:SportTorchData;
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var gotoTorch:* = function():void
         {
            m_selectTabIndex = 3;
            readyToUpdateWhenMainData();
         };
         super.updateWhenShow();
         _torchData = SportGameThirdControl.getInstance().dataTorch;
         if(_torchData.isFirst && _torchData.isHaveTorch == false)
         {
            _str = "恭喜你成为第三届神将武运会首发火炬手，请尽快前往领取火炬。";
            _prompt = new PromptMsgCanCallBack(_str,"系统提示",4);
            _prompt.yesLabel = "现在就去";
            _prompt.noLabel = "取消";
            _prompt.yesCallBack = gotoTorch;
            PromptWindowControl.getInstance().prompt(_prompt);
         }
         m_subPageHolder.updateSubPage(3);
         SportSend.requestNationScore();
         SportSend.requestSelfScore();
         YechaExchangeSend.request_yecha_echange_data();
         SportSend.requestRank();
         SportSend.getSpyBaseData();
         SportSend.requestSportsAttendInfo();
         SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":6});
      }
   }
}

