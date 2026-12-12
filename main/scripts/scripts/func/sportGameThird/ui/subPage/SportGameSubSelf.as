package func.sportGameThird.ui.subPage
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportScoreData;
   import func.sportGameThird.protocal.SportSend;
   import newFunc.detectionTheft.DetectionTheftSend;
   import render.role.PlayerFashion;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.text.F_playerName;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class SportGameSubSelf extends CommonSubUI
   {
      
      private var m_mcGpHolder:MovieClip;
      
      private var m_fName:F_playerName;
      
      private var m_playFashion:PlayerFashion;
      
      private var m_txtTodayScore:F_label;
      
      private var m_txtTotalScore:F_label;
      
      private var m_txtMyCoin:F_label;
      
      private var m_txtUnSubmit:F_label;
      
      private var m_txtTipS:F_label;
      
      private var m_txtGrade:F_label;
      
      private var m_txtFinalGrade:F_label;
      
      private var m_txtTodayGrade:F_label;
      
      private var m_txtOther:F_label;
      
      private var m_txtRank:F_label;
      
      private var m_btnSubmit:F_button;
      
      private var m_btnExchange:SimpleButton;
      
      private var m_data:SportScoreData;
      
      private var m_mcNation:MovieClip;
      
      private var m_txtSpyScore:F_label;
      
      private var m_mcSubmit:MovieClip;
      
      private var m_mcPosition:MovieClip;
      
      private var m_mcPosition1:MovieClip;
      
      private var m_btnSpySubmit:SimpleButton;
      
      private var m_btnHeroRank:SimpleButton;
      
      private var m_btnSeeOther:SimpleButton;
      
      private var m_mcRank:MovieClip;
      
      public function SportGameSubSelf(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcGpHolder = m_content["fla_mcGp"];
         m_fName = new F_playerName(m_content["f_txtName"]);
         m_playFashion = new PlayerFashion();
         m_playFashion.setNationIconVisible(false);
         m_playFashion.setGodCampIconVisible(false);
         m_playFashion.renderBackground(false);
         m_content["fla_mcPlayerHolder"].addChild(m_playFashion);
         m_txtTodayScore = new F_label(m_content["fla_txtTodayScore"]);
         m_txtTotalScore = new F_label(m_content["fla_txtTotalScore"]);
         m_txtMyCoin = new F_label(m_content["fla_txtMyCoin"]);
         m_txtUnSubmit = new F_label(m_content["fla_txtUnSubmit"]);
         m_mcNation = m_content["fla_mcNation"];
         m_txtTipS = new F_label(m_content["fla_txtTipS"]);
         m_txtTodayScore.bold = true;
         m_txtTotalScore.bold = true;
         m_txtMyCoin.bold = true;
         m_txtUnSubmit.bold = true;
         m_txtSpyScore = new F_label(m_content["fla_txtSpyScore"]);
         m_txtSpyScore.bold = true;
         m_mcSubmit = m_content["fla_mcSubmit"];
         m_mcPosition = m_content["fla_mcPosition"];
         m_mcPosition1 = m_content["fla_mcPosition1"];
         m_btnSpySubmit = m_content["fla_btnSpySubmit"];
         m_btnSpySubmit.addEventListener("click",onSpySubmit);
         m_btnExchange = m_content["fla_btnExchange"];
         m_btnSubmit = new F_button(m_content["fla_btnSubmit"]);
         m_btnExchange.addEventListener("click",onExchangeClick);
         m_btnSubmit.addEventListener("click",onSubmitClick);
         m_btnSubmit.enabled = false;
         m_data = SportGameThirdControl.getInstance().dataScore;
         m_btnHeroRank = m_content["fla_btnHeroRank"];
         m_btnHeroRank.addEventListener("click",onHeroRank);
         m_btnSeeOther = m_content["fla_btnSeeOther"];
         m_btnSeeOther.addEventListener("click",onSeeOther);
         m_txtGrade = new F_label(m_content["fla_txtGrade"]);
         m_txtGrade.bold = true;
         m_txtFinalGrade = new F_label(m_content["fla_txtFinalGrade"]);
         m_txtFinalGrade.bold = true;
         m_txtTodayGrade = new F_label(m_content["fla_txtTodayGrade"]);
         m_txtTodayGrade.bold = true;
         m_txtOther = new F_label(m_content["fla_txtOther"]);
         m_txtOther.bold = true;
         m_txtRank = new F_label(m_content["fla_txtRank"]);
         m_txtRank.bold = true;
         m_mcRank = m_content["fla_mcRank"];
         m_mcRank.gotoAndStop(1);
         m_mcRank.visible = false;
      }
      
      private function onHeroRank(param1:MouseEvent) : void
      {
         SportGameThirdControl.getInstance().openHeroRankPanel();
      }
      
      private function onSeeOther(param1:MouseEvent) : void
      {
         SportGameThirdControl.getInstance().openSeeOtherPanel();
      }
      
      private function onSpySubmit(param1:MouseEvent) : void
      {
         var _loc3_:String = "侦侯积分只可以提交一次，是否确认提交";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示",2,onOk);
         _loc2_.yesLabel = "确认";
         _loc2_.noLabel = "取消";
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function onOk() : void
      {
         DetectionTheftSend.getSpyCommit(m_data.spyScore);
      }
      
      private function onSubmitClick(param1:MouseEvent) : void
      {
         if(SportGameThirdControl.getInstance().nowStep == 4)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("武运会决赛已结束，不可兑换武币");
            return;
         }
         var _loc2_:int = Math.floor(SportGameThirdControl.getInstance().m_SpyScore / 5);
         if(_loc2_ <= 0)
         {
            if(SportGameThirdControl.getInstance().m_SpyScore < 0)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("你还差" + Math.abs(SportGameThirdControl.getInstance().m_SpyScore) + "积分可兑换");
            }
            else
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("你没有可以兑换的武币");
            }
         }
         else
         {
            SportSend.request_get_sports_coin(_loc2_);
         }
      }
      
      private function onExchangeClick(param1:MouseEvent) : void
      {
         SportGameThirdControl.getInstance().openPanel(1,{"PARAM_SELECT_INDEX":4});
      }
      
      override public function abs_update() : void
      {
         var _loc1_:Date = null;
         super.abs_update();
         if(SportGameThirdControl.getInstance().nowStep == 4)
         {
            m_btnSubmit.enabled = false;
            m_btnSeeOther.mouseEnabled = false;
            m_btnSeeOther.enabled = false;
            m_btnSeeOther.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_btnSubmit.enabled = true;
         }
         m_playFashion.reset(GameData.me);
         m_mcGpHolder.gotoAndStop(GameData.me.vipLevel + 1);
         if(GameData.me.vipStatus == 1)
         {
            m_mcGpHolder.filters = [];
         }
         else
         {
            m_mcGpHolder.filters = ColorTool.FILTER_GREY_COLOR;
         }
         m_txtTodayScore.text = m_data.todayScore.toString();
         m_txtTotalScore.text = m_data.totalScore.toString();
         var _loc2_:int = SportGameThirdControl.getInstance().m_SpyScore;
         if(_loc2_ < 0)
         {
            m_txtTipS.text = "你还差" + Math.abs(_loc2_) + "积分可兑换";
            _loc2_ = 0;
         }
         else
         {
            m_txtTipS.visible = false;
         }
         m_txtUnSubmit.text = _loc2_;
         m_txtMyCoin.text = SportGameThirdControl.getInstance().m_myCoinNum;
         m_txtSpyScore.text = m_data.spyScore.toString();
         m_mcPosition.gotoAndStop(m_data.todayPosition);
         m_mcSubmit.visible = false;
         m_btnSpySubmit.visible = false;
         if(m_data.isSpy == 0)
         {
            m_mcPosition1.visible = false;
         }
         else
         {
            if(m_data.onSubmit == 0)
            {
               _loc1_ = new Date();
               if(_loc1_.hours >= 9 && _loc1_.hours < 20)
               {
                  m_btnSpySubmit.visible = true;
               }
            }
            else
            {
               m_mcSubmit.visible = true;
            }
            if(m_data.todayPosition == 4)
            {
               m_mcPosition.gotoAndStop(5);
               m_mcPosition1.visible = false;
            }
            else
            {
               m_mcPosition1.visible = true;
               m_mcPosition1.gotoAndStop(5);
               m_mcPosition.gotoAndStop(m_data.todayPosition);
            }
         }
         m_mcNation.gotoAndStop(GameData.me.country);
         m_fName.showFrame = true;
         m_fName.update(GameData.me);
         this.update();
      }
      
      public function update() : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         m_txtGrade.text = SportGameThirdControl.getInstance().m_Grade;
         m_txtFinalGrade.text = SportGameThirdControl.getInstance().m_FinalGrade;
         m_txtTodayGrade.text = SportGameThirdControl.getInstance().m_TodayGrade;
         m_txtOther.text = SportGameThirdControl.getInstance().m_Other;
         m_txtRank.text = SportGameThirdControl.getInstance().m_Rank;
         m_mcRank.gotoAndStop(1);
         m_mcRank.visible = false;
         var _loc1_:Array = SportGameThirdControl.getInstance().m_heroList;
         if(_loc1_.length > 0)
         {
            _loc2_ = _loc1_[GameData.me.country];
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               if(_loc2_[_loc3_][1] == GameData.me.name && _loc3_ < 3)
               {
                  m_mcRank.gotoAndStop(_loc3_ + 1);
                  m_mcRank.visible = true;
               }
               _loc3_++;
            }
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_className = "SportGameThirdSelf_Mc";
         m_resourceName = "SportGameThirdSelf";
      }
   }
}

