package ui.movetostop
{
   import control.room.PK2SwitchServerControl;
   import data.GameData;
   import event.ParameterEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.movetostop.MoveToStopSend;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.profile.PKClock;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class MoveToStopPanel extends CommonWindow
   {
      
      private var m_startGameBtn:F_button;
      
      private var m_cancelGameBtn:F_button;
      
      private var m_isMatching:Boolean;
      
      private var m_mcTime:PKClock;
      
      private var m_txtJoinNum:F_label;
      
      public function MoveToStopPanel(param1:MovieClip = null)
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
         addResourceArr(["MoveToStopUI","PassLoading_Res","CompeteAnimation"]);
         mainViewClass = "SJ_MoveToStop_MianViewUI";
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
         comeInRoom();
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         if(MoveToStopControll.instance.isMatch)
         {
            onCancelGame(null);
         }
         this.windowClose();
         removeListener();
         PK2SwitchServerControl.getInstance().requestReturn();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:* = null;
         super.abs_initChildrenName();
         m_startGameBtn = new F_button(m_mainView["fla_txtKaiShiYouXi"]);
         m_cancelGameBtn = new F_button(m_mainView["fla_btnCancel"]);
         var _loc1_:MovieClip = m_mainView["fla_mcTime"];
         m_mcTime = new PKClock(_loc1_,"SJ_PK_Number_Count");
         m_mcTime.visible = false;
         _loc1_.mouseChildren = false;
         _loc1_.mouseEnabled = false;
         m_txtJoinNum = new F_label(m_mainView["fla_txtNum"]);
         m_txtJoinNum.visible = false;
         m_txtJoinNum.text = "";
         comeInRoom();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(m_isMatching)
         {
            m_mcTime.stopCountDown();
            m_mcTime.removeEventListener("CHANGE_TIME",onClockChangeTime);
            m_isMatching = false;
         }
      }
      
      public function unableBtns() : void
      {
         m_startGameBtn.enabled = false;
      }
      
      public function comeInRoom() : void
      {
         if(!m_loadCompleted)
         {
            return;
         }
         var _loc1_:Boolean = MoveToStopControll.instance.isMatch;
         if(_loc1_)
         {
            m_startGameBtn.visible = false;
            m_cancelGameBtn.visible = true;
         }
         else
         {
            m_startGameBtn.visible = true;
            m_cancelGameBtn.visible = false;
         }
         this.updateData();
         this.resetView();
      }
      
      private function initListener() : void
      {
         m_startGameBtn.addEventListener("click",onStartGame);
         m_cancelGameBtn.addEventListener("click",onCancelGame);
      }
      
      private function removeListener() : void
      {
         m_startGameBtn.removeEventListener("click",onStartGame);
         m_cancelGameBtn.removeEventListener("click",onCancelGame);
      }
      
      private function onCancelGame(param1:MouseEvent) : void
      {
         MoveToStopSend.requestCancelMatch();
      }
      
      private function onStartGame(param1:MouseEvent) : void
      {
         if(GameData.me.level < 50)
         {
            PromptControl.getInstance().autoDestroyText("出战武魂等级不足50级");
            return;
         }
         AdventureMapContorl.getInstance().openToPass(122902);
         this.hide();
      }
      
      private function resetView() : void
      {
         if(MoveToStopControll.instance.isMatch)
         {
            if(!m_isMatching)
            {
               m_mcTime.startCountDown(60);
               m_mcTime.addEventListener("CHANGE_TIME",onClockChangeTime);
            }
            m_isMatching = true;
            m_mcTime.visible = true;
            m_startGameBtn.visible = false;
            m_cancelGameBtn.visible = true;
         }
         else
         {
            if(m_isMatching)
            {
               m_mcTime.stopCountDown();
               m_mcTime.removeEventListener("CHANGE_TIME",onClockChangeTime);
            }
            m_isMatching = false;
            m_mcTime.visible = false;
            m_startGameBtn.visible = true;
            m_cancelGameBtn.visible = false;
         }
      }
      
      private function onClockChangeTime(param1:ParameterEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         if(_loc2_ == 0 || _loc2_ == 1)
         {
            onCancelGame(null);
            MoveToStopControll.instance.isRequestMatch = true;
         }
      }
      
      private function updateData() : void
      {
         if(m_txtJoinNum == null)
         {
            return;
         }
         var _loc1_:int = MoveToStopControll.instance.iTodayJoinNum;
         m_txtJoinNum.text = "今天剩余次数：" + _loc1_ + "次";
         m_startGameBtn.enabled = true;
      }
   }
}

