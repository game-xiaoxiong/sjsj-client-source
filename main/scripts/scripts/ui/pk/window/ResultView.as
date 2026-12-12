package ui.pk.window
{
   import cfg.Global;
   import cfg.staticCFG;
   import data.PlayerData;
   import data.soul.SoulPKModel;
   import flash.display.MovieClip;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import render.role.Player;
   import render.role.Player4TeamView;
   import ui.WindowNotClose;
   import ui.pk.PKControl;
   
   public class ResultView extends WindowNotClose
   {
      
      private var m_frame:MovieClip;
      
      private var m_winnerSlot:MovieClip;
      
      private var m_slot1:MovieClip;
      
      private var m_slot2:MovieClip;
      
      private var m_drawTween:MovieClip;
      
      private var m_winTween:MovieClip;
      
      private var m_player1:Player;
      
      private var m_player2:Player;
      
      private var m_pData1:PlayerData;
      
      private var m_pData2:PlayerData;
      
      private var m_leftId:int;
      
      private var m_rightId:int;
      
      private var m_timer:Timer;
      
      public function ResultView()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_timer = new Timer(1000,3);
         m_frame = Global.g_ResourcesManager.getResForDisObj("SJ_PK_FrameTween") as MovieClip;
         m_winnerSlot = Global.g_ResourcesManager.getResForDisObj("SJ_PK_WinnerTween") as MovieClip;
         m_slot1 = Global.g_ResourcesManager.getResForDisObj("SJ_PK_WinnerTween") as MovieClip;
         m_slot2 = Global.g_ResourcesManager.getResForDisObj("SJ_PK_WinnerTween") as MovieClip;
         m_drawTween = Global.g_ResourcesManager.getResForDisObj("SJ_PK_DrawTween") as MovieClip;
         m_winTween = Global.g_ResourcesManager.getResForDisObj("SJ_PK_Win") as MovieClip;
         m_frame.gotoAndStop(1);
         m_winnerSlot.gotoAndStop(1);
         m_slot1.gotoAndStop(1);
         m_slot2.gotoAndStop(1);
         m_drawTween.gotoAndStop(1);
         m_winTween.gotoAndStop(1);
         m_slot1.addFrameScript(25,stopSlot1);
         m_slot2.addFrameScript(25,stopSlot2);
         m_frame.addFrameScript(m_frame.totalFrames - 1,closeMe);
         m_winnerSlot.visible = false;
         m_slot1.visible = false;
         m_slot2.visible = false;
         m_drawTween.visible = false;
         m_winTween.visible = false;
         m_frame.x = 500;
         m_frame.y = 280;
         m_slot1.x = 500;
         m_slot1.y = 300;
         m_slot2.x = 1010;
         m_slot2.y = 300;
         m_drawTween.x = 500;
         m_drawTween.y = 280;
         m_winTween.y = 300;
         m_winnerSlot.y = 300;
         addElement(m_frame);
         addElement(m_winnerSlot);
         addElement(m_slot1);
         addElement(m_slot2);
         addElement(m_drawTween);
         addElement(m_winTween);
      }
      
      public function start(param1:Player4TeamView, param2:Player4TeamView, param3:int) : void
      {
         resetRole(param1,param2);
         addElementAt(m_winTween,numElements);
         switch(param3)
         {
            case 0:
               m_slot1.visible = true;
               m_slot2.visible = true;
               m_drawTween.visible = true;
               m_slot2.gotoAndPlay(1);
               m_slot1.gotoAndPlay(1);
               m_drawTween.gotoAndPlay(1);
               param1.talk(SoulPKModel.getInstance().getTalk(3));
               param2.talk(SoulPKModel.getInstance().getTalk(3));
               break;
            case 1:
               m_winnerSlot.visible = true;
               m_winTween.visible = true;
               m_slot2.visible = true;
               m_winnerSlot.x = m_slot1.x;
               m_winTween.x = m_winnerSlot.x;
               m_slot2.gotoAndPlay(1);
               m_winnerSlot.gotoAndPlay(1);
               m_winTween.gotoAndPlay(1);
               param1.talk(SoulPKModel.getInstance().getTalk(1));
               param2.talk(SoulPKModel.getInstance().getTalk(2));
               break;
            case 2:
               m_winnerSlot.visible = true;
               m_slot1.visible = true;
               m_winTween.visible = true;
               m_winnerSlot.x = m_slot2.x;
               m_winTween.x = m_winnerSlot.x;
               m_slot1.gotoAndPlay(1);
               m_winnerSlot.gotoAndPlay(1);
               m_winTween.gotoAndPlay(1);
               param1.talk(SoulPKModel.getInstance().getTalk(2));
               param2.talk(SoulPKModel.getInstance().getTalk(1));
         }
         m_frame.gotoAndPlay(1);
      }
      
      private function resetRole(param1:Player, param2:Player) : void
      {
         m_player1 = param1;
         m_player2 = param2;
         if(m_player1)
         {
            m_pData1 = m_player1.data;
            m_pData1.actID = 4;
            m_pData1.modelId = 1;
            m_pData1.panelDir = 1;
            m_pData1.x = 243;
            m_pData1.y = 360;
            m_player1.reset(m_pData1);
            m_player1.visible = false;
            addElement(m_player1);
         }
         if(m_player2)
         {
            m_pData2 = m_player2.data;
            m_pData2.actID = 4;
            m_pData2.modelId = 1;
            m_pData2.panelDir = -1;
            m_pData2.x = 743;
            m_pData2.y = 360;
            m_player2.reset(m_pData2);
            m_player2.visible = false;
            addElement(m_player2);
         }
      }
      
      private function showPlayer() : void
      {
         if(m_player1)
         {
            m_player1.visible = true;
         }
         if(m_player2)
         {
            m_player2.visible = true;
         }
      }
      
      private function stopSlot1() : void
      {
         m_slot1.stop();
         showPlayer();
      }
      
      private function stopSlot2() : void
      {
         m_slot2.stop();
         showPlayer();
      }
      
      private function closeMe() : void
      {
         if(staticCFG.GameArea == 3)
         {
            m_timer.reset();
            m_timer.start();
            m_timer.addEventListener("timerComplete",onTimerCompleted);
         }
         else
         {
            onTimerCompleted();
         }
         m_frame.stop();
      }
      
      private function onTimerCompleted(param1:TimerEvent = null) : void
      {
         PKControl.getInstance().closeResultView();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         m_frame.gotoAndStop(1);
         m_winnerSlot.gotoAndStop(1);
         m_slot1.gotoAndStop(1);
         m_slot2.gotoAndStop(1);
         m_drawTween.gotoAndStop(1);
         m_winTween.gotoAndStop(1);
         m_timer.reset();
         m_timer.removeEventListener("timerComplete",onTimerCompleted);
         m_winTween.visible = false;
         m_winnerSlot.visible = false;
         m_slot1.visible = false;
         m_slot2.visible = false;
         m_drawTween.visible = false;
      }
   }
}

