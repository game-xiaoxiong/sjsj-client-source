package func.chuoPaoPao.ui
{
   import cfg.Global;
   import control.TimeManage;
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.chuoPaoPao.ChuoPaoPaoControl;
   import func.mission.MissionModule;
   import net.protocol.chuoPaoPao.PaoPaoSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonFilterPack;
   import ui.commonComponent.CommonMouseZoom;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.BasicPrompt;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   import utils.DateManage;
   
   public class PaoPaoPanel extends CommonWindow
   {
      
      private var m_mcTopCurtain:MovieClip;
      
      private var m_mcBottomCurtain:MovieClip;
      
      private var m_mcShake:MovieClip;
      
      private var m_itemRewardVec:Vector.<PaoPaoRewardItem> = new Vector.<PaoPaoRewardItem>();
      
      private var m_txtTickCount:F_label;
      
      private var m_mcTickCountBubble:MovieClip;
      
      private var m_commonTransform:CommonFilterPack;
      
      private var m_mouseHolder:CommonMouseZoom;
      
      private var m_mcGunzi:MovieClip;
      
      private var m_isShaking:Boolean = false;
      
      private var m_basicPrompt:BasicPrompt;
      
      private var m_preTime:int = 4;
      
      public function PaoPaoPanel()
      {
         super();
      }
      
      public function get commonTransform() : CommonFilterPack
      {
         return m_commonTransform;
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_txtTickCount = new F_label(m_mainView["fla_txtTickCount"]);
         m_commonTransform = new CommonFilterPack(m_mainView);
         _loc1_ = 1;
         while(_loc1_ <= 9)
         {
            m_itemRewardVec.push(new PaoPaoRewardItem(m_mainView["fla_getReward" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_mcTopCurtain = m_mainView["fla_mcTopCurtain"];
         m_mcBottomCurtain = m_mainView["fla_mcBottomCurtain"];
         m_mcTopCurtain.stop();
         m_mcBottomCurtain.stop();
         m_mcShake = m_mainView["fla_mcShake"];
         m_mcTickCountBubble = m_mainView["fla_mcTickCountPaoPao"];
         m_mcTickCountBubble.visible = false;
         m_mcGunzi = Global.g_ResourcesManager.getResForDisObj("ChuoPaoPao_Gun") as MovieClip;
         m_mcGunzi.stop();
         m_mainView.addEventListener("mouseDown",onGunziDown);
         m_mainView.addEventListener("mouseUp",onGunziUp);
         m_mouseHolder = new CommonMouseZoom(m_mainView,m_mcGunzi);
      }
      
      protected function onGunziUp(param1:MouseEvent) : void
      {
         m_mcGunzi.gotoAndStop(1);
      }
      
      protected function onGunziDown(param1:MouseEvent) : void
      {
         m_mcGunzi.gotoAndStop(2);
      }
      
      private function startShake() : void
      {
         m_isShaking = true;
         this.addEventListener("enterFrame",onShake);
      }
      
      private function stopShake() : void
      {
         this.removeEventListener("enterFrame",onShake);
         m_mcShake.x = 0;
         m_mcShake.y = 0;
         m_mcTopCurtain.gotoAndPlay(25);
         m_mcBottomCurtain.gotoAndPlay(25);
      }
      
      protected function onShake(param1:Event) : void
      {
         m_mcShake.x = 0 + getShakeOffset();
         m_mcShake.y = 0 + getShakeOffset();
      }
      
      private function getShakeOffset() : int
      {
         return CommonUtils.getRandomInRange(0,10) - 5;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ChuoPaoPao";
         mainViewClass = "ChuoPaoPao_Mainview_Mc";
         exclusiveType = 1;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         super.updateWhenMainDataChange();
         DateManage.getInstance().getChangeTimeFormat(ChuoPaoPaoControl.getInstance().funcData.startStamp / 1000);
         switch(ChuoPaoPaoControl.getInstance().getGameStatus() - 1)
         {
            case 0:
               if(ChuoPaoPaoControl.getInstance().isWaitReward)
               {
                  return;
               }
               _loc2_ = "今天的糖果大作战次数已用完，明天再来玩吧";
               _loc1_ = new PromptMsgCanCallBack(_loc2_,"系统提示",3,hide);
               _loc1_.yesLabel = "确认";
               _loc1_.noCallBack = hide;
               _loc1_.tipContent = "明天再来玩哦";
               PromptWindowControl.getInstance().prompt(_loc1_);
               break;
            case 2:
               m_mcTopCurtain.gotoAndPlay(1);
               m_mcBottomCurtain.gotoAndPlay(1);
               startShake();
               m_preTime = 4;
               startPreTickCount();
               break;
            case 3:
               if(ChuoPaoPaoControl.getInstance().isWaitReward)
               {
                  return;
               }
               _loc2_ = "糖果大作战需要冷却时间，请等待\n";
               _loc2_ += CommonUtils.getChangeTimeFormat(ChuoPaoPaoControl.getInstance().getLeaveSec(),2,2);
               _loc1_ = new PromptMsgCanCallBack(_loc2_,"请等待冷却",3,hide);
               _loc1_.yesLabel = "确认";
               _loc1_.noCallBack = hide;
               TimeManage.getInstance().add(1000,updateLeaveTime);
               m_basicPrompt = PromptWindowControl.getInstance().prompt(_loc1_);
               break;
            case 4:
               PromptControl.getInstance().debugText("游戏中，不需要刷新");
         }
      }
      
      private function updateLeaveTime() : void
      {
         var _loc1_:String = "糖果大作战需要冷却时间，请等待\n";
         _loc1_ += CommonUtils.getChangeTimeFormat(ChuoPaoPaoControl.getInstance().getLeaveSec(),2,3);
         m_basicPrompt.content = _loc1_;
         if(ChuoPaoPaoControl.getInstance().getLeaveSec() <= 0)
         {
            TimeManage.getInstance().remove(updateLeaveTime);
            m_basicPrompt.hide();
            PromptWindowControl.getInstance().removePrompt(m_basicPrompt.promptMessage);
            this.readyToUpdateWhenMainData();
         }
      }
      
      public function getMainViewMc() : MovieClip
      {
         return m_mainView;
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         MissionModule.getInstance().taskListVisible = false;
      }
      
      private function startGame() : void
      {
         stopShake();
         ChuoPaoPaoControl.getInstance().startGame();
      }
      
      private function startPreTickCount() : void
      {
         TimeManage.getInstance().add(1000,preTickCount);
      }
      
      private function preTickCount() : void
      {
         var _loc1_:MovieClip = m_mcTickCountBubble["fla_mcCount"];
         var _loc2_:TextField = _loc1_["fla_mcSubCount"]["fla_txtCount"];
         _loc2_.text = m_preTime.toString();
         _loc1_.gotoAndPlay(1);
         if(m_preTime <= 0)
         {
            startGame();
            m_mcTickCountBubble.visible = false;
            TimeManage.getInstance().remove(preTickCount);
         }
         else
         {
            m_preTime = m_preTime - 1;
            m_mcTickCountBubble.visible = true;
         }
      }
      
      protected function onPreTickCount(param1:Event = null) : void
      {
         var _loc2_:MovieClip = m_mcTickCountBubble["fla_mcCount"];
         var _loc3_:TextField = _loc2_["fla_mcSubCount"]["fla_txtCount"];
         _loc3_.text = ChuoPaoPaoControl.getInstance().getLeaveSec().toString();
         _loc2_.gotoAndPlay(1);
         if(ChuoPaoPaoControl.getInstance().getLeaveSec() <= 0)
         {
            startGame();
            m_mcTickCountBubble.visible = false;
            TimeManage.getInstance().remove(onPreTickCount);
         }
         else
         {
            m_mcTickCountBubble.visible = true;
         }
      }
      
      override public function windowClose() : void
      {
         if(ChuoPaoPaoControl.getInstance().isWaitRewardProtocal)
         {
            PromptControl.getInstance().debugText("服务器一直没返回，强制退出");
            super.windowClose();
            return;
         }
         if(ChuoPaoPaoControl.getInstance().getLeaveSec() > 0 || ChuoPaoPaoControl.getInstance().getGameStatus() != 5)
         {
            super.windowClose();
            TimeManage.getInstance().remove(preTickCount);
            return;
         }
         var _loc2_:String = "现在退出只能拿到当前奖励\n你确定退出吗？";
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"系统提示",4);
         _loc1_.yesLabel = "现在退出";
         _loc1_.noLabel = "再玩一会";
         _loc1_.yesCallBack = overAndQuit;
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      override public function hide() : void
      {
         super.hide();
         ChuoPaoPaoControl.getInstance().isWaitReward = false;
         PaoPaoSend.requestPaoPaoData();
         MissionModule.getInstance().taskListVisible = true;
      }
      
      private function overAndQuit() : void
      {
         ChuoPaoPaoControl.getInstance().overGame();
      }
      
      public function updateRewardItem(param1:int) : void
      {
         if(param1 - 1 < m_itemRewardVec.length)
         {
            m_itemRewardVec[param1 - 1].update();
         }
      }
      
      public function setTickCount(param1:String) : void
      {
         m_txtTickCount.text = param1;
      }
   }
}

