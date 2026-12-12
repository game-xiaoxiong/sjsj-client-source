package ui.mainUI.tigerTreasureBox.ui
{
   import Loading.LoadingConf;
   import control.TimeManage;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.getTimer;
   import ui.mainUI.tigerTreasureBox.TigerMachineModule;
   import ui.mainUI.tigerTreasureBox.data.TigerMachineData;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import uiComponent.text.F_label;
   import utils.ConnectLog;
   
   public class TigerMachineTopButton
   {
      
      private var m_content:MovieClip;
      
      private var m_closeBox:MovieClip;
      
      private var m_openBoxOver:MovieClip;
      
      private var m_openBoxOut:MovieClip;
      
      private var m_txtCountDown:F_label;
      
      private var m_isShow:Boolean = false;
      
      private var m_mcCountDown:MovieClip;
      
      private var m_btnBox:SimpleButton;
      
      private var m_nowTime:Number;
      
      private var m_lastTime:Number = 0;
      
      private var m_deltaTime:Number = 0;
      
      private var m_bIsOver:Boolean = false;
      
      private var m_bIsOpen:Boolean = false;
      
      public function TigerMachineTopButton()
      {
         super();
         m_content = TopButtonControl.getInstance().getButton(27) as MovieClip;
         m_btnBox = m_content["fla_btnBox"] as SimpleButton;
         if(m_btnBox)
         {
            m_btnBox.visible = false;
         }
         m_closeBox = m_content["fla_mcBox"]["fla_mcCloseBox"] as MovieClip;
         m_openBoxOver = m_content["fla_mcBox"]["fla_btnCloseBoxOver"] as MovieClip;
         m_openBoxOut = m_content["fla_mcBox"]["fla_btnCloseBoxOut"] as MovieClip;
         m_mcCountDown = m_content["fla_mcCountDown"] as MovieClip;
         m_txtCountDown = new F_label(m_content["fla_mcCountDown"]["fla_textCountDown"] as TextField);
         m_closeBox.buttonMode = true;
         m_openBoxOver.buttonMode = true;
         m_openBoxOut.buttonMode = true;
         m_openBoxOver.mouseChildren = false;
         m_openBoxOut.mouseChildren = false;
         m_openBoxOver.visible = false;
         m_openBoxOut.visible = false;
         if(LoadingConf.g_isMobile)
         {
            if(m_btnBox)
            {
               m_btnBox.addEventListener("click",onClickBox);
               m_btnBox.visible = true;
            }
         }
         m_closeBox.visible = !LoadingConf.g_isMobile;
         m_content.addEventListener("click",onClickBox);
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOver);
      }
      
      public function openTreasureBox() : void
      {
         if(LoadingConf.g_isMobile)
         {
            return;
         }
         m_closeBox.visible = false;
         m_bIsOpen = true;
         onMouseOver(null);
      }
      
      public function closeTreasureBox() : void
      {
         if(LoadingConf.g_isMobile)
         {
            return;
         }
         m_closeBox.visible = true;
         m_openBoxOut.visible = false;
         m_openBoxOver.visible = false;
         m_bIsOpen = false;
         m_openBoxOut.stop();
         m_openBoxOver.stop();
      }
      
      public function showTreasureBox() : void
      {
         if(!m_isShow)
         {
            TopButtonControl.getInstance().addDynamicBtn(27);
            updateTopButton();
            TimeManage.getInstance().add(1000,updateTopButton);
            m_isShow = true;
         }
      }
      
      protected function onClickBox(param1:MouseEvent) : void
      {
         ConnectLog.getInstance().writeLog("onClickBox  onClickBox");
         TigerMachineModule.getInstance().openRewardPanel();
      }
      
      protected function onEnterFrame(param1:Event = null) : void
      {
         m_nowTime = getTimer();
         if(m_lastTime == 0)
         {
            m_lastTime = m_nowTime;
            updateTopButton();
            m_deltaTime = 0;
         }
         else
         {
            m_deltaTime += m_nowTime - m_lastTime;
            m_lastTime = m_nowTime;
         }
         if(m_deltaTime >= 1000)
         {
            updateTopButton();
            m_deltaTime = 0;
         }
      }
      
      public function hideTreasureBox() : void
      {
         m_mcCountDown.visible = false;
         TimeManage.getInstance().remove(updateTopButton);
         closeTreasureBox();
      }
      
      public function updateTopButton() : void
      {
         m_txtCountDown.text = TigerMachineData.getInstance().leaveTimeStr;
         if(TigerMachineModule.getInstance().checkCanRollStatus() == 1)
         {
            closeTreasureBox();
         }
         else
         {
            openTreasureBox();
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         if(m_content.mouseX > 10 && m_content.mouseX < 60 && (m_content.mouseY > 10 && m_content.mouseY < 60))
         {
            m_bIsOver = true;
         }
         else
         {
            m_bIsOver = false;
         }
         onMouseChange();
      }
      
      private function onMouseChange() : void
      {
         if(!m_bIsOpen)
         {
            return;
         }
         if(m_bIsOver)
         {
            if(m_openBoxOver.visible)
            {
               return;
            }
            m_openBoxOver.visible = true;
            m_openBoxOut.visible = false;
            m_openBoxOver.gotoAndPlay(1);
            m_openBoxOut.stop();
         }
         else
         {
            if(m_openBoxOut.visible)
            {
               return;
            }
            PromptControl.getInstance().debugText("out");
            m_openBoxOver.visible = false;
            m_openBoxOut.visible = true;
            m_openBoxOut.gotoAndPlay(1);
            m_openBoxOver.gotoAndStop(1);
         }
      }
   }
}

