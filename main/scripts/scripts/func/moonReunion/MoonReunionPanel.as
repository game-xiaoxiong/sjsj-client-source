package func.moonReunion
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.DateManage;
   import utils.StringUtil;
   import wx.events.ItemClickEvent;
   
   public class MoonReunionPanel extends CommonWindow
   {
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_mc3:MovieClip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_icon:F_absGrid;
      
      private var m_icon1:F_absGrid;
      
      private var m_rewardVec:Vector.<RewardItem>;
      
      private var m_lanternVec:Vector.<LanternItem>;
      
      private var m_exchList:Vector.<MoonReunionExchangeItem>;
      
      private var m_discountVec:Vector.<MRDiscountItem>;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_pingTuVec:Vector.<MovieClip>;
      
      private var m_pTRewardVec:Vector.<F_absGrid>;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      private var page:int = 5;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_textPage:F_label;
      
      private var m_btnSubmit:SimpleButton;
      
      private var m_txtQuestion:F_label;
      
      private var m_txtDesc:F_label;
      
      private var m_mcItem:Array;
      
      private var m_mcList:Array;
      
      private var Num:int = 3;
      
      private var m_txtScore:F_label;
      
      private var m_txtProgress:F_label;
      
      private var m_mcProgress:MovieClip;
      
      private var select:int;
      
      private var m_id:int;
      
      private var m_answer:int;
      
      private var m_judge:int;
      
      private var lastSendTime:Number = 0;
      
      private var filter:Array = [new GlowFilter(16766720,0.4,10,10,6,1,true)];
      
      private var PROGRESS:Array = [0,20,35,50,70,90,100];
      
      private var m_mcRedPoint1:MovieClip;
      
      private var m_txtRedPoint1:TextField;
      
      private var m_tip:F_itemTip;
      
      private var m_txtHadScore:TextField;
      
      private var _curPingTu:int;
      
      private var _pendingRewardIndex:int = -1;
      
      private var frameFilpCard:int = 1;
      
      public function MoonReunionPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn3"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_mc1 = m_mainView["fla_mcPage1"];
         m_mc2 = m_mainView["fla_mcPage2"];
         m_mc3 = m_mainView["fla_mcPage3"];
         m_rewardVec = new Vector.<RewardItem>();
         m_gridVec = new Vector.<F_absGrid>();
         m_exchList = new Vector.<MoonReunionExchangeItem>();
         m_discountVec = new Vector.<MRDiscountItem>();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_rewardVec.push(new RewardItem(m_mc3["fla_mcReward" + (_loc1_ + 1)],_loc1_ + 1));
            if(_loc1_ < 6)
            {
               m_discountVec.push(new MRDiscountItem(m_mc1["fla_mcDiscount" + (_loc1_ + 1)],_loc1_ + 1));
               if(_loc1_ < 5)
               {
                  if(_loc1_ < 3)
                  {
                     m_gridVec.push(new F_absGrid(_loc1_,m_mc1["fla_grid" + (_loc1_ + 1)]));
                  }
                  m_exchList.push(new MoonReunionExchangeItem(m_mc3["fla_MoonExchange"]["fla_exchangeItem" + _loc1_] as MovieClip,_loc1_ + 1));
               }
            }
            _loc1_++;
         }
         m_btnBuy = m_mc1["fla_btnBuy"];
         m_btnBuy.addEventListener("click",onBtnBuy);
         this.initUI2();
         m_icon = new F_absGrid(0,m_mc3["fla_mcIcon"]);
         m_icon1 = new F_absGrid(0,m_mc2["fla_mcIcon"]);
         var _loc3_:PropBaseData = GameData.g_propList.getProp(23030);
         m_icon.addOrUpdateIcon(_loc3_);
         m_icon1.addOrUpdateIcon(_loc3_);
         m_txtHadScore = m_mc3["fla_textHaveScore"];
         m_txtHadScore.text = "0";
         m_tip = new F_itemTip(m_mc3["fla_btnTips"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>活动规则：</font>\n<font color=\'#00FF00\'>1.</font>每日可参与4次猜灯谜活动，答题正确后获得月签*1.（答题错误不扣除答题次数）\n<font color=\'#00FF00\'>2.</font>“月签”可用于兑好礼界面拆礼盒随机获得莲蓉月饼*1、红豆月饼*1、鲜肉月饼*2中的一个。（活动期间一共可获得中秋莲蓉月饼*4、中秋红豆月饼*8、中秋鲜肉月饼*24）\n<font color=\'#00FF00\'>3.</font>月饼获取概率:\n" + MoonReunionControl.getInstance().getRatioDesc();
         m_btnPageUp = m_mc3["fla_MoonExchange"]["fla_btnPrePage"] as SimpleButton;
         m_btnPageDown = m_mc3["fla_MoonExchange"]["fla_btnNextPage"] as SimpleButton;
         m_textPage = new F_label(m_mc3["fla_MoonExchange"]["fla_textPageNum"] as TextField);
         m_textPage.visible = false;
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageUp.visible = false;
         m_btnPageDown.addEventListener("click",onPageDown);
         m_btnPageDown.visible = false;
         m_curPage = 1;
         m_mcProgress = m_mc3["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_pingTuVec = new Vector.<MovieClip>();
         m_pTRewardVec = new Vector.<F_absGrid>();
         _loc2_ = 1;
         while(_loc2_ <= 24)
         {
            m_pingTuVec.push(m_mc3["fla_mcPingTu" + _loc2_]);
            m_pingTuVec[_loc2_ - 1].gotoAndStop(1);
            m_pingTuVec[_loc2_ - 1].addEventListener("click",onOpenBox);
            m_pingTuVec[_loc2_ - 1].addEventListener("mouseOver",onMouseOver);
            m_pingTuVec[_loc2_ - 1].addEventListener("mouseOut",onMouseOut);
            m_pingTuVec[_loc2_ - 1].buttonMode = true;
            m_pTRewardVec.push(new F_absGrid(_loc2_,m_mc3["fla_mcPTReward" + _loc2_]));
            m_pTRewardVec[_loc2_ - 1].visible = false;
            _loc2_++;
         }
         m_mcRedPoint1 = m_mainView["fla_mcRedPoint1"];
         m_txtRedPoint1 = m_mcRedPoint1["fla_txtRedPointCounts"];
         m_mcRedPoint1.visible = false;
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = m_pingTuVec.indexOf(MovieClip(param1.currentTarget));
         _loc3_ = 1;
         while(_loc3_ <= 24)
         {
            m_pingTuVec[_loc3_ - 1].filters = null;
            _loc3_++;
         }
         m_pingTuVec[_loc2_].filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 1;
         while(_loc2_ <= 24)
         {
            m_pingTuVec[_loc2_ - 1].filters = null;
            _loc2_++;
         }
      }
      
      private function onBtnBuy(param1:MouseEvent) : void
      {
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc2_:MallData = null;
         if(MoonReunionControl.getInstance().m_giftBagState)
         {
            _loc3_ = new PromptMsgCanCallBack("团圆礼包每人活动期间限购1个，请下次再来","系统提示",3);
            PromptWindowControl.getInstance().prompt(_loc3_);
         }
         else
         {
            _loc2_ = MallDataControl.getInstance().getMallDataByIndex(1619);
            ShopControl.getInstance().openBuyWindow(_loc2_.prop,2,0,_loc2_,true);
         }
      }
      
      private function onOpenBox(param1:MouseEvent) : void
      {
         var _loc2_:int = m_pingTuVec.indexOf(MovieClip(param1.currentTarget));
         MoonReunionSend.requestOpen(_loc2_ + 1);
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.update();
      }
      
      public function updateRedPoint(param1:int) : void
      {
         if(m_txtRedPoint1 == null || m_mcRedPoint1 == null)
         {
            return;
         }
         m_txtRedPoint1.text = param1;
         m_mcRedPoint1.visible = param1 > 0;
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
               m_mc1.visible = false;
               m_mc2.visible = true;
               m_mc3.visible = false;
               this.updatePage2();
               break;
            case 1:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = true;
               this.updatePage3();
               break;
            case 2:
               m_mc1.visible = true;
               m_mc2.visible = false;
               m_mc3.visible = false;
               this.updatePage1();
         }
         this.refreshTime();
      }
      
      public function refreshTime() : void
      {
      }
      
      private function updatePage1() : void
      {
         var _loc1_:MallData = null;
         var _loc2_:int = 0;
         var _loc4_:PropBaseData = null;
         var _loc3_:int = 0;
         if(MoonReunionControl.getInstance().m_giftBagState)
         {
            m_btnBuy.filters = ColorTool.FILTER_GREY_COLOR;
         }
         _loc1_ = MallDataControl.getInstance().getMallDataByIndex(1619);
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc4_ = GameData.g_propList.getProp(int(String(PropFitData(_loc1_.prop).descString[_loc2_]).split(",")[0]));
            _loc4_.curHeapNum = PropFitData(_loc1_.prop).descString[_loc2_].split(",")[1];
            m_gridVec[_loc2_].addOrUpdateIcon(_loc4_);
            _loc2_++;
         }
         _loc3_ = 0;
         while(_loc3_ < 6)
         {
            m_discountVec[_loc3_].update();
            _loc3_++;
         }
      }
      
      private function updatePage3() : void
      {
         var _loc4_:int = 0;
         _loc4_ = 0;
         var _loc12_:int = 0;
         var _loc1_:Object = null;
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc9_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc7_:PropBaseData = null;
         m_txtHadScore.text = MoonReunionControl.getInstance().m_materialCount1;
         m_mcProgress.gotoAndStop(1);
         var _loc13_:int = MoonReunionControl.getInstance().m_signCount;
         _loc4_ = 0;
         while(_loc4_ < 7)
         {
            m_rewardVec[_loc4_].update();
            if(_loc13_ >= _loc4_ + 1)
            {
               m_mcProgress.gotoAndStop(PROGRESS[_loc4_]);
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < 5)
         {
            _loc12_ = (m_curPage - 1) * 5 + _loc4_ + 1;
            _loc1_ = MoonReunionControl.getInstance().getExchangeDataById(_loc12_);
            if(_loc1_)
            {
               _loc3_ = int(StringUtil.extractStringToArray(_loc1_["ExchangeId"]));
               _loc2_ = StringUtil.extractStringToArray(_loc1_["Cost"]);
               _loc9_ = StringUtil.extractStringToArray(_loc1_["RewardList"]);
            }
            m_exchList[_loc4_].update(_loc1_,_loc12_,_loc2_,_loc9_);
            _loc4_++;
         }
         m_maxPage = (MoonReunionControl.getInstance().getExchangeDataLength() + page - 1) / page;
         if(m_maxPage <= 0)
         {
            m_maxPage = 1;
         }
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         m_textPage.text = m_curPage + "/" + m_maxPage;
         _loc5_ = 1;
         while(_loc5_ <= 24)
         {
            m_pingTuVec[_loc5_ - 1].gotoAndStop(1);
            m_pTRewardVec[_loc5_ - 1].visible = false;
            _loc5_++;
         }
         var _loc8_:Array = MoonReunionControl.getInstance().m_boxList;
         if(_loc8_.length != null)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc8_.length)
            {
               _loc10_ = int(_loc8_[_loc6_][0]);
               _loc11_ = int(_loc8_[_loc6_][1]);
               _loc7_ = GameData.g_propList.getProp(_loc10_);
               if(_loc7_ != null)
               {
                  _loc7_.curHeapNum = _loc11_;
                  m_pTRewardVec[_loc6_].addOrUpdateIcon(_loc7_);
                  m_pingTuVec[_loc6_].gotoAndStop(m_pingTuVec[_loc6_].totalFrames);
                  m_pTRewardVec[_loc6_].visible = _pendingRewardIndex != _loc6_;
               }
               else
               {
                  m_pingTuVec[_loc6_].gotoAndStop(1);
                  m_pTRewardVec[_loc6_].visible = false;
               }
               _loc6_++;
            }
         }
      }
      
      public function Animation(param1:int) : void
      {
         _curPingTu = param1 - 1;
         _pendingRewardIndex = _curPingTu;
         if(_pendingRewardIndex >= 0 && _pendingRewardIndex < m_pTRewardVec.length)
         {
            m_pTRewardVec[_pendingRewardIndex].visible = false;
         }
         m_pingTuVec[_curPingTu].addEventListener("enterFrame",onEnterFrame);
         frameFilpCard = 1;
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         if(frameFilpCard == m_pingTuVec[_curPingTu].totalFrames)
         {
            m_pingTuVec[_curPingTu].gotoAndStop(m_pingTuVec[_curPingTu].totalFrames);
            m_pingTuVec[_curPingTu].removeEventListener("enterFrame",onEnterFrame);
            if(_pendingRewardIndex >= 0 && _pendingRewardIndex < m_pTRewardVec.length)
            {
               m_pTRewardVec[_pendingRewardIndex].visible = true;
            }
            _pendingRewardIndex = -1;
         }
         else
         {
            frameFilpCard += 1;
            m_pingTuVec[_curPingTu].gotoAndStop(frameFilpCard);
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
      
      private function initUI2() : void
      {
         var _loc4_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc3_:MovieClip = null;
         var _loc5_:F_label = null;
         var _loc1_:MovieClip = null;
         m_txtQuestion = new F_label(m_mc2["fla_txtQuestion"]);
         m_txtQuestion.bold = true;
         m_txtDesc = new F_label(m_mc2["fla_txtDesc"]);
         m_btnSubmit = m_mc2["fla_btnSubmit"];
         m_btnSubmit.addEventListener("click",OnSubmit);
         m_mcItem = [];
         m_mcList = [];
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            _loc2_ = m_mc2["fla_mcItem" + _loc4_];
            _loc3_ = m_mc2["fla_mcItem" + _loc4_]["fla_mcBg"];
            _loc3_.gotoAndStop(1);
            _loc5_ = new F_label(m_mc2["fla_mcItem" + _loc4_]["fla_txtAnswer"]);
            _loc1_ = m_mc2["fla_mcItem" + _loc4_]["fla_mc1"];
            _loc1_.visible = false;
            m_mcList.push(_loc2_);
            m_mcItem.push([_loc2_,_loc3_,_loc5_,_loc1_]);
            _loc4_++;
         }
         m_txtScore = new F_label(m_mc2["fla_txtScore"]);
         m_txtScore.text = "0";
         m_txtProgress = new F_label(m_mc2["fla_txtProgress"]);
         m_txtProgress.text = "";
      }
      
      private function updatePage2() : void
      {
         var _loc2_:int = 0;
         m_id = MoonReunionControl.getInstance().m_askId;
         if(m_id != 0)
         {
            m_answer = MoonReunionControl.getInstance().m_answearState;
            m_judge = MoonReunionControl.getInstance().m_judge;
         }
         m_txtScore.text = MoonReunionControl.getInstance().m_materialCount1;
         if(!m_mainView || m_id == 0)
         {
            return;
         }
         var _loc1_:Object = MoonReunionControl.getInstance().getQuestionDataById(m_id);
         m_txtQuestion.text = _loc1_["Question"];
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            m_mcItem[_loc2_][2].text = _loc1_["Choose" + (_loc2_ + 1)];
            m_mcItem[_loc2_][3].visible = false;
            if(m_answer != 0 && m_judge < 3)
            {
               m_mcItem[m_answer - 1][1].gotoAndStop(2);
               m_mcItem[m_answer - 1][3].visible = true;
               if(m_judge == 2)
               {
                  m_mcItem[m_answer - 1][3].gotoAndStop(1);
               }
               else
               {
                  m_mcItem[m_answer - 1][3].gotoAndStop(2);
               }
               if(m_mcList[_loc2_].hasEventListener("click"))
               {
                  m_mcList[_loc2_].removeEventListener("click",OnSelsect);
               }
            }
            else
            {
               m_mcList[_loc2_].addEventListener("click",OnSelsect);
            }
            _loc2_++;
         }
         this.refreshAnswearTime();
         m_txtProgress.text = "答题进度：" + MoonReunionControl.getInstance().m_answearCount + "/4";
         m_btnSubmit.visible = MoonReunionControl.getInstance().m_answearCount < 4;
         if(MoonReunionControl.getInstance().m_answearCount >= 4)
         {
            m_txtProgress.text = "今日灯谜已结束";
         }
      }
      
      public function refreshAnswearTime() : void
      {
         var _loc3_:Boolean = false;
         var _loc1_:Number = Number(DateManage.getInstance().getTime().time);
         var _loc4_:int = _loc1_ / 1000;
         var _loc2_:int = MoonReunionControl.getInstance().m_endTime - _loc4_;
         if(_loc2_ < 0)
         {
            _loc3_ = _loc1_ - lastSendTime > 600;
            if(m_judge == 2 && _loc3_)
            {
               MoonReunionSend.requestAllData();
               lastSendTime = _loc1_;
            }
            this.m_txtDesc.htmlText = "";
            m_btnSubmit.filters = null;
         }
         else
         {
            lastSendTime = 0;
            this.m_txtDesc.htmlText = "等待<font color=\'#ff0000\'>" + _loc2_ + "</font>秒可继续答题";
            m_btnSubmit.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      private function OnSubmit(param1:MouseEvent) : void
      {
         if(this.select < 0)
         {
            PromptControl.getInstance().autoDestroyText("请选择选项");
            return;
         }
         MoonReunionSend.requestAnswear(select + 1);
      }
      
      private function OnSelsect(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         select = m_mcList.indexOf(MovieClip(param1.currentTarget));
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            if(_loc2_ == select)
            {
               m_mcItem[_loc2_][1].gotoAndStop(2);
            }
            else
            {
               m_mcItem[_loc2_][1].gotoAndStop(1);
            }
            _loc2_++;
         }
         this.refreshAnswearTime();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "MoonReunionPanel";
         mainViewClass = "SJ_MoonReunion_Main";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_mcItem[_loc1_][1].gotoAndStop(1);
            _loc1_++;
         }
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
   }
}

