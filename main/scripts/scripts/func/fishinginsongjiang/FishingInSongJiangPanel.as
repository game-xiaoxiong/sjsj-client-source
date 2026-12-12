package func.fishinginsongjiang
{
   import animation.ITween;
   import control.TweenControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import func.mission.MissionModule;
   import func.rewardBubble.RewardBubbleControl;
   import net.protocol.fishinginsongjiang.FishingInSongJiangSend;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   
   public class FishingInSongJiangPanel extends CommonWindow implements ITween
   {
      
      private var m_mcSwingRod:MovieClip;
      
      private var m_mcRod:MovieClip;
      
      private var m_mcFishingEnd:MovieClip;
      
      private var m_btnStart:F_button;
      
      private var m_mcClick:MovieClip;
      
      private var m_iType:int;
      
      private var m_txtFishingNum:F_label;
      
      private var m_txtLeft:F_label;
      
      private var m_mcTips:MovieClip;
      
      private var m_txtTips:F_label;
      
      private var m_btnTips:F_button;
      
      private var m_arrFrame:Array = [1,33,44];
      
      private var m_iMin:int = 0;
      
      private var m_iMCState:int = -1;
      
      private var m_iMCFrame:int = 0;
      
      private var m_iTotalTime:int = 0;
      
      public function FishingInSongJiangPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         if(initialized)
         {
            return;
         }
         tabEnabled = false;
         addResourceArr(["FishingInSongJiangUI"]);
         mainViewClass = "SJ_FishingInSongJiang_Main";
         m_barType = 2;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         initListener();
         initPanel();
         MissionModule.getInstance().taskListVisible = false;
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         this.windowClose();
         removeListener();
         initPanel();
         MissionModule.getInstance().taskListVisible = true;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcSwingRod = m_mainView["fla_mcSwingFinishingRod"];
         m_mcRod = m_mainView["fla_mcFinishingRod"];
         m_mcFishingEnd = m_mainView["fla_mcFishingEnd"];
         m_mcClick = m_mainView["fla_mcClick"];
         m_mcClick.buttonMode = true;
         m_btnStart = new F_button(m_mainView["fla_btnStart"]);
         m_txtFishingNum = new F_label(m_mainView["fla_txtFishingNum"]);
         m_txtLeft = new F_label(m_mainView["fla_txtLeft"]);
         m_mcTips = m_mainView["fla_mcTips"];
         m_txtTips = new F_label(m_mcTips["fla_txtTips"]);
         m_btnTips = new F_button(m_mcTips["fla_btnClose"]);
         initPanel();
         m_mcSwingRod.addFrameScript(m_mcSwingRod.totalFrames - 1,onEnd);
         m_mcFishingEnd.addFrameScript(m_mcFishingEnd.totalFrames - 1,onFishingEnd);
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      private function initListener() : void
      {
         m_btnStart.addEventListener("click",onStart);
         m_mcClick.addEventListener("click",onClick);
         m_btnTips.addEventListener("click",onCloseTips);
         TweenControl.getInstance().addTween(this);
      }
      
      private function removeListener() : void
      {
         m_btnStart.removeEventListener("click",onStart);
         m_mcClick.removeEventListener("click",onClick);
         m_btnTips.removeEventListener("click",onCloseTips);
         TweenControl.getInstance().removeTween(this);
      }
      
      public function initPanel() : void
      {
         m_mcSwingRod.gotoAndStop(1);
         m_mcSwingRod.visible = true;
         m_mcRod.stop();
         m_mcRod.visible = false;
         m_mcClick.visible = false;
         m_mcClick.stop();
         m_btnStart.visible = true;
         m_mcFishingEnd.stop();
         m_mcFishingEnd.visible = false;
         m_mcTips.visible = false;
         var _loc1_:int = FishingInSongJiangControll.instance.iAllFishingNum;
         m_txtFishingNum.text = "" + _loc1_;
         _loc1_ = FishingInSongJiangControll.instance.getFishingLeft();
         m_txtLeft.text = "" + _loc1_;
         if(_loc1_ > 0)
         {
            m_btnStart.enabled = true;
         }
         else
         {
            m_btnStart.enabled = false;
         }
         m_iMCState = -1;
         m_iMin = 0;
         m_iTotalTime = 0;
      }
      
      private function onEnd() : void
      {
         m_mcSwingRod.stop();
         m_mcSwingRod.visible = false;
         m_mcRod.visible = true;
         m_mcRod.play();
         m_mcClick.visible = true;
         m_mcClick.gotoAndStop(1);
         m_iMCState = 0;
         m_iMin = 0;
      }
      
      private function onStart(param1:MouseEvent) : void
      {
         if(!CommonUtils.checkBagEnoughWithNum(1,0))
         {
            PromptControl.getInstance().autoDestroyText("背包格子不够，整理背包再来哦");
            return;
         }
         m_mcSwingRod.gotoAndPlay(1);
         m_btnStart.visible = false;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         m_mcClick.visible = false;
         m_mcClick.stop();
         m_mcRod.stop();
         m_mcRod.visible = false;
         m_iMCState = -1;
         m_iType = FishingInSongJiangControll.instance.getFinishingType(m_mcClick.currentFrame,m_mcClick.totalFrames);
         FishingInSongJiangSend.requestFoodFinishing(m_iType);
      }
      
      public function showRet() : void
      {
         m_mcFishingEnd.visible = true;
         m_mcFishingEnd.gotoAndPlay(1);
      }
      
      private function onFishingEnd() : void
      {
         initPanel();
         if(m_iType == 0)
         {
            m_txtTips.text = "" + FishingInSongJiangControll.instance.getFinishingTyps(m_iType);
            m_mcTips.visible = true;
         }
         else
         {
            switch(m_iType - 1)
            {
               case 0:
                  RewardBubbleControl.getInstance().addBubble(22356,1,new Point(488,408),1);
                  break;
               case 1:
                  RewardBubbleControl.getInstance().addBubble(22355,1,new Point(488,408),1);
                  break;
               case 2:
                  RewardBubbleControl.getInstance().addBubble(22357,1,new Point(488,408),1);
                  break;
               case 3:
                  RewardBubbleControl.getInstance().addBubble(22358,1,new Point(488,408),1);
            }
         }
      }
      
      private function onCloseTips(param1:MouseEvent) : void
      {
         initPanel();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         if(m_iMCState == -1)
         {
            return;
         }
         m_iTotalTime += param1;
         if(m_mcClick.currentFrame == 62)
         {
            trace("fishing");
         }
         switch(m_iMCState)
         {
            case 0:
               m_iMCFrame = Math.random() * m_arrFrame[2];
               if(m_iMCFrame <= 1)
               {
                  m_iMCFrame = 1;
               }
               m_iMCState = 1;
               break;
            case 1:
               if(m_mcClick.currentFrame > m_iMCFrame)
               {
                  m_mcClick.gotoAndStop(m_mcClick.currentFrame - 1);
                  break;
               }
               if(m_mcClick.currentFrame == m_iMCFrame)
               {
                  m_iMCState = 0;
                  break;
               }
               m_mcClick.gotoAndStop(m_mcClick.currentFrame + 1);
         }
      }
   }
}

