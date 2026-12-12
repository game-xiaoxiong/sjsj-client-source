package newFunc.bonFire
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.GeneralRanking.GeneralRankingControl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.DateManage;
   
   public class BonFireAnswerPanel extends CommonWindow
   {
      
      private var m_btnTage:MovieClip;
      
      private var m_btnSubmit:SimpleButton;
      
      private var m_txtQuestion:F_label;
      
      private var m_mcItem:Array;
      
      private var m_mcList:Array;
      
      private var m_txtDesc:F_label;
      
      private var m_txtIndex:F_label;
      
      private var m_txtReward:F_label;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_btnRank:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_id:int;
      
      private var m_status:int;
      
      private var checkSend:Boolean = false;
      
      private var select:int = -1;
      
      public function BonFireAnswerPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc4_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc3_:MovieClip = null;
         var _loc5_:F_label = null;
         var _loc1_:MovieClip = null;
         super.abs_initChildrenName();
         m_mainView.x = 215;
         m_mainView.y = 25;
         m_txtQuestion = new F_label(m_mainView["fla_txtQuestion"]);
         m_txtQuestion.bold = true;
         m_btnSubmit = m_mainView["fla_btnSubmit"];
         m_btnSubmit.addEventListener("click",OnSubmit);
         m_btnTage = m_mainView["fla_mcTage"];
         m_btnTage.visible = false;
         m_mcItem = [];
         m_mcList = [];
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            _loc2_ = m_mainView["fla_mcItem" + _loc4_];
            _loc3_ = m_mainView["fla_mcItem" + _loc4_]["fla_mcBg"];
            _loc3_.gotoAndStop(1);
            _loc5_ = new F_label(m_mainView["fla_mcItem" + _loc4_]["fla_txtAnswer"]);
            _loc1_ = m_mainView["fla_mcItem" + _loc4_]["fla_mc1"];
            _loc1_.visible = false;
            m_mcList.push(_loc2_);
            m_mcItem.push([_loc2_,_loc3_,_loc5_,_loc1_]);
            m_mcList[_loc4_].addEventListener("click",OnSelsect);
            _loc4_++;
         }
         m_txtDesc = new F_label(m_mainView["fla_txtDesc"]);
         m_txtIndex = new F_label(m_mainView["fla_txtIndex"]);
         m_txtReward = new F_label(m_mainView["fla_txtReward"]);
         m_btnHelp = m_mainView["fla_btnHelp"] as SimpleButton;
         m_tip = new F_itemTip(m_btnHelp);
         m_tip.tipWidth = 320;
         m_tip.tipContent = "1、开始答题后，需要在固定时间内完成答题活动，总共15题\n2、每道题有50秒答题时间，回答后即时公布答案，等待5秒后开始下一题\n3、答对一题获得80银两奖励，答错没有银两奖励\n4、如果在规定时间内没有答完则系统判断为答错";
      }
      
      private function onRankClick(param1:MouseEvent) : void
      {
         GeneralRankingControl.getInstance().openAnswerRank();
      }
      
      private function OnSubmit(param1:MouseEvent) : void
      {
         if(BonFireControl.getInstance().answerStatus == 3)
         {
            PromptControl.getInstance().autoDestroyText("今天答题活动已结束，请明天再来");
            return;
         }
         if(this.m_status == 0)
         {
            if(this.select < 0)
            {
               PromptControl.getInstance().autoDestroyText("请选择答案");
               return;
            }
            BonFireSend.sendBonFireAnswerSelect(select + 1,0);
         }
      }
      
      private function OnSelsect(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(BonFireControl.getInstance().answerStatus == 3)
         {
            PromptControl.getInstance().autoDestroyText("今天答题活动已结束，请明天再来");
            return;
         }
         if(BonFireControl.getInstance().selectAnswerIndex > 0)
         {
            PromptControl.getInstance().autoDestroyText("该问题已回答");
            return;
         }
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
      }
      
      public function refreshSelectAnswer() : void
      {
         var _loc1_:int = 0;
         if(this.m_mainView)
         {
            _loc1_ = 0;
            while(_loc1_ < 4)
            {
               if(_loc1_ + 1 == BonFireControl.getInstance().selectAnswerIndex)
               {
                  m_mcItem[_loc1_][1].gotoAndStop(2);
               }
               else
               {
                  m_mcItem[_loc1_][1].gotoAndStop(1);
               }
               _loc1_++;
            }
            this.refreshTime();
         }
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         if(m_id != BonFireControl.getInstance().questionId)
         {
            m_id = BonFireControl.getInstance().questionId;
            this.select = -1;
         }
         if(!m_mainView || m_id == 0)
         {
            return;
         }
         var _loc1_:Object = BonFireControl.getInstance().getQuestionDataById(m_id);
         m_txtQuestion.text = _loc1_["Question"];
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            m_mcItem[_loc2_][2].text = _loc1_["Choose" + (_loc2_ + 1)];
            m_mcItem[_loc2_][3].visible = BonFireControl.getInstance().answerIndex > 0;
            if(BonFireControl.getInstance().selectAnswerIndex == _loc2_ + 1)
            {
               m_mcItem[_loc2_][1].gotoAndStop(2);
            }
            else
            {
               m_mcItem[_loc2_][1].gotoAndStop(1);
            }
            if(BonFireControl.getInstance().answerIndex > 0)
            {
               if(BonFireControl.getInstance().selectAnswerIndex == _loc2_ + 1)
               {
                  if(BonFireControl.getInstance().selectAnswerIndex == BonFireControl.getInstance().answerIndex)
                  {
                     m_mcItem[_loc2_][3].gotoAndStop(2);
                  }
                  else
                  {
                     m_mcItem[_loc2_][3].gotoAndStop(1);
                  }
               }
               else if(BonFireControl.getInstance().answerIndex == _loc2_ + 1)
               {
                  m_mcItem[_loc2_][3].gotoAndStop(3);
               }
               else
               {
                  m_mcItem[_loc2_][3].visible = false;
               }
            }
            this.m_txtIndex.text = "答题进度: " + BonFireControl.getInstance().questionIndex + "/15";
            this.m_txtReward.text = "x" + BonFireControl.getInstance().answerReward.toString();
            this.m_btnTage.visible = BonFireControl.getInstance().answerStatus == 3;
            this.m_txtDesc.visible = BonFireControl.getInstance().answerStatus != 3;
            this.refreshTime();
            _loc2_++;
         }
      }
      
      public function refreshTime() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(this.m_txtDesc)
         {
            if(BonFireControl.getInstance().answerStatus != 3)
            {
               _loc2_ = DateManage.getInstance().getTime().time / 1000;
               _loc1_ = BonFireControl.getInstance().statusEndTime - _loc2_;
               if(_loc1_ < 0)
               {
                  this.m_txtDesc.htmlText = "";
               }
               else
               {
                  switch(BonFireControl.getInstance().answerStatus - 1)
                  {
                     case 0:
                        this.m_txtDesc.htmlText = "<font color=\'#ff0000\'>" + _loc1_ + "秒</font>内进行答题";
                        m_status = 0;
                        m_btnSubmit.filters = null;
                        break;
                     case 1:
                        this.m_txtDesc.htmlText = "<font color=\'#ff0000\'>" + _loc1_ + "秒</font>后下一题";
                        m_status = 2;
                        m_btnSubmit.filters = ColorTool.FILTER_GREY_COLOR;
                        if(_loc1_ > 0)
                        {
                           checkSend = true;
                        }
                        if(_loc1_ == 0 && checkSend)
                        {
                           BonFireSend.sendBonFireAnswerData();
                           checkSend = false;
                        }
                        break;
                     default:
                        this.m_txtDesc.htmlText = "";
                  }
               }
            }
            else
            {
               m_btnSubmit.filters = ColorTool.FILTER_GREY_COLOR;
            }
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "BonFireAnswer";
         mainViewClass = "BonFireAnswerPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         this.update();
      }
      
      override public function hide() : void
      {
         super.hide();
         BonFireControl.getInstance().checkShowAnswerRed();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         this.update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.update();
      }
   }
}

