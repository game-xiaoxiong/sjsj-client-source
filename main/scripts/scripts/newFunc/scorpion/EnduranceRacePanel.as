package newFunc.scorpion
{
   import control.prompt.PromptWindowControl;
   import data.Adventure.AdventureModel;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.starNightDance.StarNightDanceSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.DateManage;
   
   public class EnduranceRacePanel extends CommonWindow
   {
      
      private static const MYSELF:int = 1;
      
      private static const OTHER:int = 2;
      
      private static const INVITE_CD:int = 30;
      
      4;
      
      private var m_turns:int;
      
      private var m_help:F_itemTip;
      
      private var m_btnShare:SimpleButton;
      
      private var m_btnAid:SimpleButton;
      
      private var m_btnOther:SimpleButton;
      
      private var m_kingReward:F_absGrid;
      
      private var m_finishReward:F_absGrid;
      
      private var m_txtmileage:TextField;
      
      private var m_round:TextField;
      
      private var m_mileageList:Vector.<TextField>;
      
      private var m_contanierList:Vector.<EnduranceTeamItem>;
      
      private var PASSID:Array = [200251,200261,200271,200281,200291,181132];
      
      private var m_team:int = 0;
      
      private var m_teamName:String;
      
      private var _cd:int = 0;
      
      public function EnduranceRacePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:TextField = null;
         super.abs_initChildrenName();
         m_help = new F_itemTip(m_mainView["fla_btnHelp"]);
         m_help.tipWidth = 340;
         m_help.tipContent = "<font color=\'#00FF00\'>拉力赛玩法：</font>\n<font color=\'#00FF00\'>1.</font>提交淡水、烤馕和肉干，为车队增加进程\n<font color=\'#00FF00\'>2.</font>车队抵达终点后，可助力还未抵达终点的车队(点击赛道上车队即可切换)。\n<font color=\'#00FF00\'>3.</font>点击右上角转发按钮邀请玩家助力。\n<font color=\'#00FF00\'>4.</font>所有车队抵达终点后，立即进入下一轮，结算奖励\n\n<font color=\'#00FF00\'>奖励说明：</font>\n<font color=\'#00FF00\'>1.</font>参与支援且车队第一名抵达终的玩家可获得冠军奖励+终点奖励;\n<font color=\'#00FF00\'>2.</font>参与支援且车队抵达终点可获得终点奖励;\n\n注:奖励自动发送到邮件中";
         m_mileageList = new Vector.<TextField>();
         m_contanierList = new Vector.<EnduranceTeamItem>();
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = m_mainView["fla_txtlMileage" + _loc2_];
            _loc1_.text = "0";
            m_mileageList.push(_loc1_);
            m_mileageList[_loc2_].visible = false;
            m_contanierList.push(new EnduranceTeamItem(m_mainView["fla_mcTeam" + _loc2_],_loc2_));
            _loc2_++;
         }
         m_btnShare = m_mainView["fla_btnShare"];
         m_btnShare.addEventListener("click",OnBtnShare);
         m_btnAid = m_mainView["fla_btnAid"];
         m_btnAid.addEventListener("click",OnBtnAid);
         m_btnOther = m_mainView["fla_btnOther"];
         m_btnOther.addEventListener("click",OnBtnOther);
         m_kingReward = new F_absGrid(0,m_mainView["fla_gridKingReward"]);
         m_kingReward.addOrUpdateIconByPropId(30440);
         m_finishReward = new F_absGrid(0,m_mainView["fla_gridFinishReward"]);
         m_finishReward.addOrUpdateIconByPropId(30441);
         m_txtmileage = m_mainView["fla_mileageCompetition"];
         m_round = m_mainView["fla_roundCompetition"];
      }
      
      private function OnBtnShare(param1:MouseEvent) : void
      {
         if(scorpionControl.getInstance().isFinishMileage(m_team))
         {
            PromptControl.getInstance().autoDestroyText("你支援的队伍已经抵达终点了");
         }
         else
         {
            if(_cd > DateManage.getInstance().getTime().time / 1000 && _cd - 30 < DateManage.getInstance().getTime().time / 1000)
            {
               PromptControl.getInstance().autoDestroyText("你已经30秒内分享过了");
               return;
            }
            scorpionControl.getInstance().m_ifClickRacePoint = false;
            StarNightDanceSend.requestShareLink(scorpionControl.getInstance().m_turns);
         }
         _cd = DateManage.getInstance().getTime().time / 1000 + 30;
      }
      
      private function OnBtnAid(param1:MouseEvent) : void
      {
         scorpionControl.getInstance().openCommitMaterialPanel(1);
      }
      
      private function OnBtnOther(param1:MouseEvent) : void
      {
         scorpionControl.getInstance().openCommitMaterialPanel(2);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ScorpionPanel";
         mainViewClass = "SJ_EnduranceRacePanel_MC";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         refresh();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         refresh();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override public function hide() : void
      {
         super.hide();
         scorpionControl.getInstance().m_ifClickRacePoint = false;
         StarNightDanceSend.requestRedLineData();
      }
      
      public function refresh() : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         _loc2_ = null;
         if(!m_mainView)
         {
            return;
         }
         var _loc1_:int = scorpionControl.getInstance().m_turns;
         if(_loc1_ == 2)
         {
            if(!AdventureModel.getInstance().checkAdventureOpenStatus(PASSID[1]))
            {
               this.hide();
               scorpionControl.getInstance().closeCommitMaterialPanel();
               return;
            }
         }
         if(_loc1_ == 3)
         {
            if(!AdventureModel.getInstance().checkAdventureOpenStatus(PASSID[2]))
            {
               this.hide();
               scorpionControl.getInstance().closeCommitMaterialPanel();
               return;
            }
         }
         m_team = scorpionControl.getInstance().m_teamId;
         m_teamName = scorpionControl.getInstance().teamNameList[m_team - 1];
         if(scorpionControl.getInstance().m_ifClickRacePoint)
         {
            if(scorpionControl.getInstance().isFinishMileage(m_team))
            {
               m_btnAid.visible = false;
               m_btnOther.visible = true;
            }
            else
            {
               m_btnAid.visible = true;
               m_btnOther.visible = false;
               if(!scorpionControl.getInstance().m_alert)
               {
                  if(m_team == 0)
                  {
                     _loc2_ = new PromptMsgCanCallBack("车队分配异常","系统错误",3);
                  }
                  else
                  {
                     _loc2_ = new PromptMsgCanCallBack("小武将，第<font color=\'#0033FF\'>" + scorpionControl.getInstance().m_turns + "</font>轮拉力赛已经开始啦~比赛正在火热进行当中!\n此轮比赛你被分配到了<font color=\'#0033FF\'>" + m_team + "</font>号<font color=\'#0033FF\'>" + m_teamName + "</font>车队,快去支援为其增加进程吧~","系统提示",3);
                  }
                  _loc2_.checkLabel = "本次登录不再提示";
                  _loc2_.checkBoxCallBack = onCheckBoxCallBack;
                  _loc2_.yesLabel = "我知道了";
                  PromptWindowControl.getInstance().prompt(_loc2_);
               }
            }
         }
         else if(scorpionControl.getInstance().isFinishMileage(m_team))
         {
            m_btnAid.visible = false;
            m_btnOther.visible = true;
         }
         else
         {
            m_btnAid.visible = true;
            m_btnOther.visible = false;
         }
         this.updateData();
         m_txtmileage.text = "总里程:" + scorpionControl.getInstance().m_totalMileage;
         if(scorpionControl.getInstance().m_turns >= 4)
         {
            m_round.text = "拉力赛已结束";
         }
         else
         {
            m_round.text = "第" + scorpionControl.getInstance().m_turns + "轮";
         }
      }
      
      public function updateData() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            _loc2_ = scorpionControl.getInstance().getMileageByTeamId(_loc1_ + 1);
            m_contanierList[_loc1_].resetData(_loc2_);
            m_contanierList[_loc1_].update();
            m_mileageList[_loc1_].text = _loc2_;
            m_mileageList[_loc1_].visible = true;
            _loc1_++;
         }
      }
      
      public function setData(param1:int) : void
      {
         m_turns = param1;
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         scorpionControl.getInstance().m_alert = param1;
      }
   }
}

