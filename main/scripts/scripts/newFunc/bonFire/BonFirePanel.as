package newFunc.bonFire
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import func.mission.MissionModule;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.DateManage;
   
   public class BonFirePanel extends Sprite
   {
      
      public static const COOK_TIME:int = 180;
      
      public static const REWARD_TIME:int = 10;
      
      private var m_content:MovieClip;
      
      private var m_txtProgress:F_label;
      
      private var m_txtTime:F_label;
      
      private var m_mcDrink:MovieClip;
      
      private var m_mcCookDrink:MovieClip;
      
      private var m_btnAnswer:SimpleButton;
      
      private var m_btnGold:SimpleButton;
      
      private var m_btnBox:SimpleButton;
      
      private var m_mcRedVec:Vector.<MovieClip>;
      
      private var m_tip:F_itemTip;
      
      public function BonFirePanel()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         var _loc2_:MovieClip = null;
         var _loc1_:int = 0;
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_BonFire_Mc") as MovieClip;
         this.addChild(m_content);
         m_mcCookDrink = m_content["fla_mcCookDrink"];
         m_mcCookDrink.buttonMode = true;
         m_mcDrink = m_content["fla_mcCookDrink"]["fla_mcDrink"];
         m_mcDrink.gotoAndStop(1);
         m_txtProgress = new F_label(m_content["fla_mcCookDrink"]["fla_txtProgress"]);
         m_txtTime = new F_label(m_content["fla_mcCookDrink"]["fla_txtTime"]);
         m_txtTime.visible = false;
         m_btnAnswer = m_content["fla_btnAnswer"];
         m_btnGold = m_content["fla_btnGold"];
         m_btnBox = m_content["fla_btnBox"];
         this.m_btnAnswer.addEventListener("click",onAnswerClick);
         this.m_btnGold.addEventListener("click",onGoldClick);
         this.m_btnBox.addEventListener("click",onBoxClick);
         m_mcRedVec = new Vector.<MovieClip>();
         _loc1_ = 1;
         while(_loc1_ < 4)
         {
            _loc2_ = m_content["fla_mcRed" + _loc1_];
            _loc2_.visible = false;
            _loc2_.mouseEnabled = false;
            _loc2_.mouseChildren = false;
            m_mcRedVec.push(_loc2_);
            _loc1_++;
         }
         m_tip = new F_itemTip(m_mcCookDrink);
         m_tip.tipWidth = 320;
         m_tip.tipContent = "1、每天中午12点，晚上19点开始煮酒，每次煮酒3分钟，每场共煮15分钟\n2、煮好酒饮用恢复10点活力，每天最多饮8次\n3、活力超过180点时，饮酒后不再恢复活力\n4、煮好的酒存放1分钟，1分钟内如果不饮用将消失(角色在煮酒区域自动饮用)";
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         this.m_isMouseOver = true;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.m_isMouseOver = false;
      }
      
      public function get isMouseOver() : Boolean
      {
         return this.m_isMouseOver;
      }
      
      private function onAnswerClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(BonFireControl.getInstance().answerStatus == 0)
         {
            _loc3_ = "开启后需要在固定时间内完成本次答题活动，确定开启吗？";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",4,openAnswer);
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            doAnswer();
         }
      }
      
      private function openAnswer() : void
      {
         BonFireSend.sendBonFireAnswerSelect(0,1);
      }
      
      public function doAnswer() : void
      {
         BonFireControl.getInstance().openAnswerPanel();
         this.showAnswerRed();
         MissionModule.getInstance().hideMissionListPanel();
      }
      
      private function onGoldClick(param1:MouseEvent) : void
      {
         if(!BonFireControl.getInstance().isOpen)
         {
            PromptControl.getInstance().autoDestroyText("每天12:00 19:00开启");
            return;
         }
         BonFireControl.getInstance().openToastPanel();
         MissionModule.getInstance().hideMissionListPanel();
      }
      
      private function onBoxClick(param1:MouseEvent) : void
      {
         if(!BonFireControl.getInstance().isOpen)
         {
            PromptControl.getInstance().autoDestroyText("活动未开启");
            return;
         }
         if(BonFireControl.getInstance().toastRewardStatus == 0)
         {
            PromptControl.getInstance().autoDestroyText("未向财神敬酒，无法领取礼包奖励");
            return;
         }
         if(BonFireControl.getInstance().toastRewardStatus == 2)
         {
            PromptControl.getInstance().autoDestroyText("已领过奖励");
            return;
         }
         BonFireSend.sendBonFireToastReward();
      }
      
      private function onGetRewardClick(param1:MouseEvent) : void
      {
         if(BonFireControl.getInstance().rewardCount >= BonFireControl.REWARD_MAX)
         {
            PromptControl.getInstance().autoDestroyText("今日品酒次数已达上限");
            return;
         }
         if(BonFireControl.getInstance().rewardStatus != 1)
         {
            PromptControl.getInstance().autoDestroyText("美酒还未满上，请耐心等待");
            return;
         }
         if(BonFireControl.getInstance().rewardStatus == 1)
         {
            BonFireSend.sendCookDrinkReward();
         }
      }
      
      public function updateCookDrinkStatus() : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc3_:int = BonFireControl.getInstance().progress - _loc4_;
         var _loc1_:int = (180 - _loc3_) / 180 * 100;
         if(_loc1_ > 100)
         {
            _loc1_ = 100;
         }
         this.m_txtProgress.text = _loc1_ + "%";
         this.m_txtProgress.visible = BonFireControl.getInstance().rewardStatus != 1 && BonFireControl.getInstance().isOpen;
         this.m_txtTime.visible = BonFireControl.getInstance().rewardStatus == 1 && BonFireControl.getInstance().isOpen;
         if(this.m_txtTime.visible)
         {
            _loc2_ = BonFireControl.getInstance().rewardTime - _loc4_;
            if(_loc2_ >= 0)
            {
               this.m_txtTime.text = _loc2_.toString();
            }
            else
            {
               this.m_txtTime.text = "";
            }
         }
      }
      
      public function refreshBtnStatus() : void
      {
         this.m_btnAnswer.filters = null;
         this.m_btnGold.filters = null;
         this.m_btnBox.filters = null;
         this.m_mcCookDrink.filters = null;
         if(!BonFireControl.getInstance().isOpen)
         {
            this.m_btnBox.filters = ColorTool.FILTER_GREY_COLOR;
            this.m_btnGold.filters = ColorTool.FILTER_GREY_COLOR;
            this.m_mcCookDrink.filters = ColorTool.FILTER_GREY_COLOR;
            this.m_txtProgress.text = "";
            this.m_txtTime.text = "";
         }
         if(BonFireControl.getInstance().answerFinish)
         {
            this.m_btnAnswer.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      public function showAnswerRed(param1:Boolean = false) : void
      {
         if(this.m_mcRedVec)
         {
            this.m_mcRedVec[0].visible = param1;
         }
      }
      
      public function showCookDrinkRed(param1:Boolean = false) : void
      {
         if(this.m_mcRedVec)
         {
            this.m_mcRedVec[1].visible = false;
         }
      }
      
      public function showGoldRed(param1:Boolean = false) : void
      {
         if(this.m_mcRedVec)
         {
            this.m_mcRedVec[2].visible = param1;
         }
      }
      
      public function showBox(param1:Boolean) : void
      {
         this.m_btnBox.visible = param1;
         this.m_btnGold.visible = !param1;
      }
   }
}

