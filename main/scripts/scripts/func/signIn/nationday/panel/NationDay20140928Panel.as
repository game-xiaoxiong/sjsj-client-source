package func.signIn.nationday.panel
{
   import cfg.Global;
   import control.HintTextControl;
   import control.MoneyControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.signIn.nationday.NationDay20140928Control;
   import func.signIn.nationday.NationDay20140928Data;
   import func.signIn.nationday.protocal.NationDay20140928Send;
   import func.specialReward.SpecialRewardControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_txtTimer;
   import uiComponent.window.F_window;
   import utils.DateManage;
   
   public class NationDay20140928Panel extends CommonWindow
   {
      
      private static const STAR_NUM:int = 14;
      
      private static const CARD_NUM:int = 5;
      
      private static const REWARD_NUM:int = 7;
      
      private var m_starList:Array;
      
      private var m_cardList:Array;
      
      private var m_rewardList:Array;
      
      private var m_animation:MovieClip;
      
      private var m_mcHasGot:MovieClip;
      
      private var m_btnGetReward:F_button;
      
      private var m_btnBuyStar:F_button;
      
      private var m_btnIntroduction:F_button;
      
      private var m_btnSubmit:F_button;
      
      private var m_describe1:F_label;
      
      private var m_describe2:F_label;
      
      private var m_timer:F_txtTimer;
      
      private var m_descList:Array;
      
      private var m_panelHint:F_window;
      
      private var m_funcData:NationDay20140928Data;
      
      public function NationDay20140928Panel()
      {
         super();
      }
      
      override protected function abs_initClassName() : void
      {
         resourceName = "SignActivity";
         mainViewClass = "SJ_SignActivity_MainView";
         m_isNeedUpdate = true;
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc11_:MovieClip = null;
         var _loc1_:NationDay20140928CardItem = null;
         var _loc7_:TextField = null;
         var _loc5_:TextField = null;
         var _loc10_:TextField = null;
         var _loc9_:TextField = null;
         var _loc13_:TextField = null;
         var _loc12_:TextField = null;
         var _loc8_:F_absGrid = null;
         var _loc6_:F_absGrid = null;
         var _loc3_:PropBaseData = null;
         m_mainView.x = -20;
         m_starList = [];
         _loc2_ = 1;
         while(_loc2_ <= 14)
         {
            _loc11_ = m_mainView["fla_mcStar" + _loc2_] as MovieClip;
            _loc11_.stop();
            m_starList[_loc2_] = _loc11_;
            _loc2_++;
         }
         m_cardList = [];
         _loc2_ = 1;
         while(_loc2_ <= 5)
         {
            _loc1_ = new NationDay20140928CardItem(m_mainView["fla_mcCardItem" + _loc2_] as MovieClip);
            _loc1_.addEventListener("click",onClickCard);
            m_cardList[_loc2_] = _loc1_;
            _loc2_++;
         }
         m_rewardList = [];
         m_descList = [];
         _loc2_ = 1;
         while(_loc2_ <= 7)
         {
            _loc11_ = m_mainView["fla_mcRewardItem" + _loc2_] as MovieClip;
            _loc11_.stop();
            m_rewardList[_loc2_] = _loc11_;
            _loc7_ = _loc11_["txtComboName"];
            _loc5_ = _loc11_["fla_txtSuitName"];
            _loc10_ = _loc11_["fla_txt1"];
            _loc9_ = _loc11_["txtExp"];
            _loc13_ = _loc11_["fla_txt2"];
            _loc12_ = _loc11_["txtShell"];
            _loc8_ = new F_absGrid(0,_loc11_["fla_grid1"]);
            _loc6_ = new F_absGrid(0,_loc11_["fla_grid2"]);
            m_descList.push([_loc7_,_loc5_,_loc10_,_loc9_,_loc13_,_loc12_,_loc8_,_loc6_]);
            _loc2_++;
         }
         m_animation = m_mainView["fla_mcAnimation"] as MovieClip;
         m_animation.stop();
         m_animation.buttonMode = true;
         m_animation.addEventListener("complete",onAnimationEnd);
         m_animation.addEventListener("click",onStartGame);
         var _loc4_:F_absGrid = new F_absGrid(0,m_mainView["fla_mcIcon"] as MovieClip);
         _loc4_.addOrUpdateIconByPropId(30485);
         m_mcHasGot = m_mainView["fla_mcHasGet"] as MovieClip;
         m_mcHasGot.visible = false;
         m_btnGetReward = new F_button(m_mainView["fla_btnGetReward"] as SimpleButton);
         m_btnGetReward.addEventListener("click",onGetReward);
         m_btnBuyStar = new F_button(m_mainView["fla_btnBuyStar"] as SimpleButton);
         m_btnBuyStar.addEventListener("click",onBuyStar);
         m_btnIntroduction = new F_button(m_mainView["fla_btnIntroduction"] as SimpleButton);
         m_btnIntroduction.addEventListener("click",onIntroduce);
         m_btnSubmit = new F_button(m_mainView["fla_btnSubmit"] as SimpleButton);
         m_btnSubmit.addEventListener("click",onSubmit);
         m_describe1 = new F_label(m_mainView["fla_txtDescribe1"] as TextField);
         m_describe2 = new F_label(m_mainView["fla_txtDescribe2"] as TextField);
         m_describe1.bold = true;
         m_describe2.bold = true;
         m_timer = new F_txtTimer(m_mainView["fla_txtDescribe2"] as TextField);
         m_timer.stopDescribe = "开始游戏";
         m_timer.addEventListener("complete",onCoolDown);
         m_funcData = NationDay20140928Control.getInstance().funcData;
         _loc2_ = 1;
         while(_loc2_ <= 7)
         {
            m_descList[_loc2_ - 1][0].text = m_funcData.m_decsArr[_loc2_][0];
            m_descList[_loc2_ - 1][1].text = m_funcData.m_decsArr[_loc2_][1];
            _loc3_ = GameData.g_propList.getProp(m_funcData.m_decsArr[_loc2_][2][0][0]);
            m_descList[_loc2_ - 1][6].addOrUpdateIcon(_loc3_);
            m_descList[_loc2_ - 1][2].text = _loc3_.name + "：";
            m_descList[_loc2_ - 1][3].text = m_funcData.m_decsArr[_loc2_][2][0][1];
            _loc3_ = GameData.g_propList.getProp(m_funcData.m_decsArr[_loc2_][2][1][0]);
            m_descList[_loc2_ - 1][4].text = _loc3_.name + "：";
            m_descList[_loc2_ - 1][5].text = m_funcData.m_decsArr[_loc2_][2][1][1];
            m_descList[_loc2_ - 1][7].addOrUpdateIcon(_loc3_);
            _loc2_++;
         }
      }
      
      private function startTimer() : void
      {
         m_funcData = NationDay20140928Control.getInstance().funcData;
         var _loc2_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc1_:int = m_funcData.timeStamp;
         if(_loc1_ > _loc2_)
         {
            m_timer.start(_loc1_);
            m_describe1.text = "倒计时";
         }
         else if(m_funcData.gameStatus != 1)
         {
            m_describe2.text = "开始游戏";
            onCoolDown();
         }
      }
      
      private function onCoolDown(param1:Event = null) : void
      {
         m_describe1.text = "点击卡牌";
         m_funcData = NationDay20140928Control.getInstance().funcData;
         if(m_funcData.checkActivityStatus() == 1)
         {
            SpecialRewardControl.getInstance().updateCount(33,1);
         }
      }
      
      private function onSubmit(param1:MouseEvent) : void
      {
         var _loc6_:String = null;
         var _loc5_:PromptMsgCanCallBack = null;
         var _loc3_:int = 0;
         m_funcData = NationDay20140928Control.getInstance().funcData;
         var _loc4_:int = m_funcData.checkActivityStatus();
         if(_loc4_ == 0)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("活动未开始");
            return;
         }
         if(_loc4_ == 2)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("活动已结束");
            return;
         }
         if(m_funcData.checkTodayFinished())
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("今天没有次数了");
            return;
         }
         if(m_funcData.gameStatus != 1)
         {
            if(m_funcData.leftTimeToStart > 0)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("冷却时间未到");
            }
            else
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("点击卡牌开始游戏");
            }
            return;
         }
         var _loc2_:Array = getCardStatusList();
         if(_loc2_.indexOf(1) < 0)
         {
            if(m_funcData.checkEnergyFull())
            {
               _loc6_ = "结算后能量值将超出能量槽上限，多余的能量会消失，是否继续？";
               _loc5_ = new PromptMsgCanCallBack(_loc6_,"系统提示",4,confirmToSubmitGame);
               PromptWindowControl.getInstance().prompt(_loc5_);
            }
            else
            {
               confirmToSubmitGame();
            }
         }
         else
         {
            _loc3_ = m_funcData.changeCost;
            if(_loc3_ > MoneyControl.getInstance().gold)
            {
               HintTextControl.getInstance().showMsgById(903);
            }
            else
            {
               NationDay20140928Send.requestChangeCard(_loc2_);
               m_funcData.animationStatus = 1;
            }
         }
      }
      
      private function confirmToSubmitGame() : void
      {
         m_funcData = NationDay20140928Control.getInstance().funcData;
         NationDay20140928Send.requestSubmitGame(m_funcData.rewardIndex);
      }
      
      private function onIntroduce(param1:MouseEvent) : void
      {
         if(!m_panelHint)
         {
            m_panelHint = new F_window(Global.g_ResourcesManager.getResForDisObj("SJ_SignActivity_Introduce") as MovieClip);
            m_panelHint.hasMask = true;
            m_panelHint.x = 300;
            m_panelHint.y = 120;
         }
         m_panelHint.show();
      }
      
      private function onBuyStar(param1:MouseEvent) : void
      {
         NationDay20140928Control.getInstance().requestBuyStar();
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         NationDay20140928Control.getInstance().requestGetStarReward();
      }
      
      private function onClickCard(param1:MouseEvent) : void
      {
         var _loc2_:NationDay20140928CardItem = param1.target as NationDay20140928CardItem;
         if(_loc2_.isTurnning)
         {
            return;
         }
         _loc2_.changeStatus();
         updateSubmitInfo();
      }
      
      private function onStartGame(param1:MouseEvent) : void
      {
         m_funcData = NationDay20140928Control.getInstance().funcData;
         var _loc2_:int = m_funcData.checkActivityStatus();
         if(_loc2_ == 0)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("活动未开始");
            return;
         }
         if(_loc2_ == 2)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("活动已结束");
            return;
         }
         if(m_funcData.checkTodayFinished())
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("今天没有次数了");
            return;
         }
         this.checkStartGame();
      }
      
      private function checkStartGame() : void
      {
         m_funcData = NationDay20140928Control.getInstance().funcData;
         if(m_funcData.leftTimeToStart <= 0)
         {
            NationDay20140928Send.requestStartGame();
            m_funcData.animationStatus = 1;
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("冷却时间未到");
         }
      }
      
      private function onAnimationEnd(param1:Event) : void
      {
         m_funcData = NationDay20140928Control.getInstance().funcData;
         m_funcData.animationStatus = 5;
         updateRewardIndex(m_funcData.rewardIndex);
         flipAllCardToFace();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         m_funcData = NationDay20140928Control.getInstance().funcData;
         this.updateStarStatus(m_funcData.starInfo,m_funcData.rewardStatus);
         if(!m_funcData.checkActivityStatus())
         {
            showActivityEnd();
         }
         else if(m_funcData.checkTodayFinished())
         {
            showFinishOneDay();
         }
         else if(m_funcData.gameStatus == 0)
         {
            startTimer();
            showNotStart(m_funcData.timeStamp);
         }
         else if(m_funcData.animationStatus == 0)
         {
            updateCardInfo(m_funcData.cardInfo);
            updateRewardIndex(m_funcData.rewardIndex);
            flipAllCardToFace(true);
         }
         else if(m_funcData.animationStatus == 2)
         {
            updateCardInfo(m_funcData.cardInfo);
            startAnimation(m_funcData);
         }
         else if(m_funcData.animationStatus == 4)
         {
            updateRewardIndex(m_funcData.rewardIndex);
            updateCardInfo(m_funcData.cardInfo);
            flipAllCardToFace(false);
            m_funcData.animationStatus = 5;
         }
      }
      
      private function updateStarStatus(param1:Array, param2:int) : void
      {
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc5_:int = 0;
         _loc4_ = 1;
         while(_loc4_ <= 14)
         {
            _loc3_ = m_starList[_loc4_];
            _loc5_ = int(param1[_loc4_]);
            _loc3_.gotoAndStop(_loc5_ + 1);
            _loc6_ += _loc5_;
            _loc4_++;
         }
         if(param2 == 1)
         {
            m_btnGetReward.visible = false;
            m_mcHasGot.visible = true;
         }
         else
         {
            m_mcHasGot.visible = false;
            m_btnGetReward.visible = true;
            m_btnGetReward.enabled = _loc6_ >= 14;
         }
      }
      
      private function updateRewardIndex(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         _loc3_ = 1;
         while(_loc3_ <= 7)
         {
            _loc2_ = m_rewardList[_loc3_];
            _loc2_.gotoAndStop(param1 == _loc3_ ? 2 : 1);
            _loc3_++;
         }
      }
      
      private function updateCardInfo(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:NationDay20140928CardItem = null;
         m_animation.visible = false;
         _loc3_ = 1;
         while(_loc3_ <= 5)
         {
            _loc2_ = m_cardList[_loc3_];
            _loc2_.cardValue = int(param1[_loc3_]);
            _loc3_++;
         }
      }
      
      private function flipAllCardToFace(param1:Boolean = true) : void
      {
         var _loc3_:int = 0;
         var _loc2_:NationDay20140928CardItem = null;
         m_animation.visible = false;
         _loc3_ = 1;
         while(_loc3_ <= 5)
         {
            _loc2_ = m_cardList[_loc3_];
            _loc2_.visible = true;
            if(param1)
            {
               _loc2_.status = 1;
            }
            _loc2_.flipUp();
            _loc3_++;
         }
         updateSubmitInfo();
      }
      
      private function startAnimation(param1:NationDay20140928Data) : void
      {
         param1.animationStatus = 3;
         m_animation.gotoAndPlay(1);
         m_animation.visible = true;
      }
      
      private function showNotStart(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:NationDay20140928CardItem = null;
         _loc3_ = 1;
         while(_loc3_ <= 5)
         {
            _loc2_ = m_cardList[_loc3_];
            _loc2_.visible = false;
            _loc3_++;
         }
         m_animation.visible = true;
         m_animation.gotoAndStop(1);
         updateRewardIndex(0);
      }
      
      private function showActivityEnd() : void
      {
         var _loc2_:int = 0;
         var _loc1_:NationDay20140928CardItem = null;
         _loc2_ = 1;
         while(_loc2_ <= 5)
         {
            _loc1_ = m_cardList[_loc2_];
            _loc1_.visible = false;
            _loc2_++;
         }
         m_animation.visible = true;
         m_animation.gotoAndStop(1);
         m_describe1.text = "游戏时间：";
         m_describe2.text = "2月17日-3月2日";
         updateRewardIndex(0);
      }
      
      private function showFinishOneDay() : void
      {
         var _loc2_:int = 0;
         var _loc1_:NationDay20140928CardItem = null;
         _loc2_ = 1;
         while(_loc2_ <= 5)
         {
            _loc1_ = m_cardList[_loc2_];
            _loc1_.visible = false;
            _loc2_++;
         }
         m_animation.visible = true;
         m_animation.gotoAndStop(1);
         m_describe1.text = "签到已完成";
         m_describe2.text = "明天再来";
         updateRewardIndex(0);
      }
      
      private function getCardStatusList() : Array
      {
         var _loc3_:int = 0;
         var _loc2_:NationDay20140928CardItem = null;
         var _loc1_:Array = [];
         _loc3_ = 1;
         while(_loc3_ <= 5)
         {
            _loc2_ = m_cardList[_loc3_];
            _loc1_[_loc3_] = _loc2_.status;
            _loc3_++;
         }
         return _loc1_;
      }
      
      private function updateSubmitInfo() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = getCardStatusList();
         if(_loc1_.indexOf(1) < 0)
         {
            m_describe1.text = "不更换";
            m_describe2.text = "获取奖励";
         }
         else
         {
            m_describe1.text = "更换";
            _loc2_ = NationDay20140928Control.getInstance().funcData.changeCost;
            if(_loc2_ > 0)
            {
               m_describe2.text = _loc2_ + "元宝";
            }
            else
            {
               m_describe2.text = "免费";
            }
         }
      }
   }
}

