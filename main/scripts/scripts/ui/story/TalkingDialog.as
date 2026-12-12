package ui.story
{
   import cfg.Global;
   import control.load.ResetBitmap;
   import data.CatchSoulData;
   import data.soul.CatchData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_dialogTextField;
   import uiComponent.text.F_label;
   
   public class TalkingDialog
   {
      
      private var m_content:MovieClip;
      
      private var m_backGround:Sprite;
      
      private var m_mcOutSoulMark:MovieClip;
      
      private var m_textChapterFirstName:F_label;
      
      private var m_textChapterSecondName:F_label;
      
      private var m_textAnswer:F_label;
      
      private var m_mcNextSign:MovieClip;
      
      private var m_mcRewardFrame:MovieClip;
      
      private var m_rewardGridVec:Vector.<F_absGrid>;
      
      private var m_btnCancel:F_button;
      
      private var m_btnConfirm:F_button;
      
      private var m_mcAnswerPanel:MovieClip;
      
      private var m_textHint:F_label;
      
      private var m_textDialog:F_dialogTextField;
      
      private var m_btnJumpOver:SimpleButton;
      
      private var m_textTalkerName:F_label;
      
      private var m_mcTalkerPicHolder:MovieClip;
      
      private var m_mcUpBackGround:MovieClip;
      
      private var m_mcDownBackGround:MovieClip;
      
      private var m_headPic:ResetBitmap;
      
      private var m_textOver:Boolean;
      
      private var m_showTopEdge:Boolean;
      
      private var m_showReward:Boolean;
      
      private var m_showHint:Boolean;
      
      private var m_showAnswer:Boolean;
      
      private var m_showConfirmAndCancel:Boolean;
      
      private var m_showJump:Boolean;
      
      private var m_showNextSign:Boolean;
      
      private var m_storyId:int;
      
      private var m_stepId:int;
      
      public function TalkingDialog(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_textChapterFirstName = new F_label(m_content["fla_mcUpBackGround"]["fla_textChapterFirstName"] as TextField);
         m_textChapterSecondName = new F_label(m_content["fla_mcUpBackGround"]["fla_textChapterSecondName"] as TextField);
         m_mcOutSoulMark = m_content["fla_mcOutSoulMark"];
         m_textAnswer = new F_label(m_content["fla_textAnswer"] as TextField);
         m_mcNextSign = m_content["fla_mcNextSign"] as MovieClip;
         m_mcNextSign.gotoAndStop(1);
         m_mcRewardFrame = m_content["fla_mcRewardFrame"] as MovieClip;
         m_rewardGridVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_rewardGridVec.push(new F_absGrid(_loc1_,m_content["fla_mcRewardFrame"]["fla_mcRewardGrid" + (_loc1_ + 1)] as MovieClip));
            _loc1_++;
         }
         m_btnCancel = new F_button(m_content["fla_btnCancel"] as SimpleButton);
         m_btnConfirm = new F_button(m_content["fla_btnConfirm"] as SimpleButton);
         m_mcAnswerPanel = m_content["fla_mcAnswerPanel"] as MovieClip;
         m_textHint = new F_label(m_content["fla_mcAnswerPanel"]["fla_textHint"] as TextField);
         m_textDialog = new F_dialogTextField(m_content["fla_mcAnswerPanel"]["fla_textDialog"] as TextField);
         m_btnJumpOver = m_content["fla_mcUpBackGround"]["fla_btnJumpOver"] as SimpleButton;
         m_textTalkerName = new F_label(m_content["fla_textTalkerName"] as TextField);
         m_mcTalkerPicHolder = m_content["fla_mcTalkerPicHolder"] as MovieClip;
         m_mcUpBackGround = m_content["fla_mcUpBackGround"] as MovieClip;
         m_mcDownBackGround = m_content["fla_mcDownBackGround"] as MovieClip;
         m_headPic = new ResetBitmap();
         this.m_mcTalkerPicHolder.addChild(this.m_headPic);
         this.m_btnJumpOver.addEventListener("click",onClickJumpOver);
      }
      
      public function initStoryInfo(param1:int, param2:int) : void
      {
         this.m_storyId = param1;
         this.m_stepId = param2;
      }
      
      public function initVisible(param1:Boolean, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean, param6:Boolean, param7:Boolean) : void
      {
         this.showTopEdge = param1;
         this.showHintText = param2;
         this.showJump = param3;
         this.showConfirmAndCancel = param4;
         this.showRewardFrame = param5;
         this.showAnswer = param6;
         this.showNextSign = param7;
      }
      
      public function setHeadPic(param1:String, param2:int, param3:int, param4:int) : void
      {
         this.m_headPic.x = param2;
         this.m_headPic.y = param3;
         this.m_headPic.getBitmapDataByStr(param1);
         if(param4 == -1)
         {
            m_headPic.scaleX = -1;
         }
         else
         {
            m_headPic.scaleX = 1;
         }
      }
      
      public function startDialog(param1:String) : void
      {
         this.m_textDialog.addEventListener("complete",onTextComplete);
         this.isTextOver = false;
         this.m_textDialog.multiline = true;
         this.m_textDialog.addText(param1);
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function onTextComplete(param1:Event) : void
      {
         this.m_textDialog.removeEventListener("complete",onTextComplete);
         this.isTextOver = true;
      }
      
      public function set hintText(param1:String) : void
      {
         this.m_textHint.text = param1;
      }
      
      public function set answerText(param1:String) : void
      {
         this.m_textAnswer.text = param1;
      }
      
      public function set firstSectionName(param1:String) : void
      {
         this.m_textChapterFirstName.text = param1;
      }
      
      public function set secondSectionName(param1:String) : void
      {
         this.m_textChapterSecondName.text = param1;
      }
      
      public function set speakerName(param1:String) : void
      {
         this.m_textTalkerName.text = param1;
      }
      
      private function set showTopEdge(param1:Boolean) : void
      {
         this.m_showTopEdge = param1;
         this.m_mcUpBackGround.visible = param1;
         this.m_textChapterFirstName.visible = param1;
         this.m_textChapterSecondName.visible = param1;
      }
      
      private function set showRewardFrame(param1:Boolean) : void
      {
         this.m_showReward = param1;
         if(this.m_textOver)
         {
            this.m_mcRewardFrame.visible = param1;
         }
      }
      
      private function set showHintText(param1:Boolean) : void
      {
         this.m_showHint = param1;
         if(this.m_textOver)
         {
            this.m_textHint.visible = param1;
         }
      }
      
      private function set showAnswer(param1:Boolean) : void
      {
         this.m_showAnswer = param1;
         if(this.m_textOver)
         {
            this.m_textAnswer.visible = param1;
         }
      }
      
      private function set showNextSign(param1:Boolean) : void
      {
         this.m_showNextSign = param1;
         if(this.m_textOver)
         {
            this.m_mcNextSign.visible = param1;
            if(param1)
            {
               this.m_mcNextSign.gotoAndPlay(1);
            }
            else
            {
               this.m_mcNextSign.gotoAndStop(1);
            }
         }
      }
      
      public function set showJump(param1:Boolean) : void
      {
         this.m_showJump = param1;
         if(this.m_textOver)
         {
            this.m_btnJumpOver.visible = param1;
         }
      }
      
      private function set showConfirmAndCancel(param1:Boolean) : void
      {
         this.m_showConfirmAndCancel = param1;
         if(this.m_textOver)
         {
            this.m_btnCancel.visible = param1;
            this.m_btnConfirm.visible = param1;
         }
      }
      
      public function get isTextOver() : Boolean
      {
         return this.m_textOver;
      }
      
      public function set isTextOver(param1:Boolean) : void
      {
         this.m_textOver = param1;
         if(param1)
         {
            this.m_textAnswer.visible = this.m_showAnswer;
            this.m_textHint.visible = this.m_showHint;
            this.m_mcRewardFrame.visible = this.m_showReward;
            this.m_textAnswer.visible = this.m_showAnswer;
            this.m_mcNextSign.visible = this.m_showNextSign;
            this.m_btnCancel.visible = this.m_showConfirmAndCancel;
            this.m_btnConfirm.visible = this.m_showConfirmAndCancel;
            this.m_btnJumpOver.visible = this.m_showJump;
            if(this.m_showNextSign)
            {
               this.m_mcNextSign.gotoAndPlay(1);
            }
            else
            {
               this.m_mcNextSign.gotoAndStop(1);
            }
         }
         else
         {
            this.m_textAnswer.visible = false;
            this.m_textHint.visible = false;
            this.m_mcRewardFrame.visible = false;
            this.m_textAnswer.visible = false;
            this.m_mcNextSign.visible = false;
            this.m_mcNextSign.gotoAndStop(1);
            this.m_btnCancel.visible = false;
            this.m_btnConfirm.visible = false;
            this.m_btnJumpOver.visible = false;
         }
      }
      
      public function textSpeedUp() : void
      {
         if(!this.m_textOver)
         {
            this.m_textDialog.skip(1000);
         }
      }
      
      public function setShowOutSoulMark(param1:int) : void
      {
         var _loc2_:CatchData = null;
         if(param1 == 0)
         {
            this.m_mcOutSoulMark.visible = false;
         }
         else
         {
            _loc2_ = CatchSoulData.getInstance().getCatchDataBySoulId(param1);
            if(_loc2_ && _loc2_.token >= 100)
            {
               this.m_mcOutSoulMark.visible = true;
            }
            else
            {
               this.m_mcOutSoulMark.visible = false;
            }
         }
      }
      
      public function onClickJumpOver(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         Global.g_LocalEvents.dispatchEvent(new NewStoryEvent("JUMP_OVER",this.m_storyId));
      }
   }
}

