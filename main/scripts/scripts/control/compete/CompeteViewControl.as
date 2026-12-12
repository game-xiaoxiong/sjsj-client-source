package control.compete
{
   import cfg.Global;
   import control.room.RoomControl;
   import data.GameData;
   import event.LocalEvent;
   import func.BeastRace.BeastRaceControl;
   import func.PKRace.PKRaceControl;
   import newFunc.fairRace.FairRaceSend;
   import ui.compete.Compete2v2EvaluatePanel;
   import ui.compete.Compete3v3EvaluatePanel;
   import ui.compete.CompeteAnimation;
   import ui.compete.CompeteEvaluatePanel;
   
   public class CompeteViewControl
   {
      
      private static var g_instance:CompeteViewControl;
      
      private var m_competeAnimation:CompeteAnimation;
      
      private var m_competeEvaluate:CompeteEvaluatePanel;
      
      private var m_compete2v2Evaluate:Compete2v2EvaluatePanel;
      
      private var m_compete3v3Evaluate:Compete3v3EvaluatePanel;
      
      public var winerId:int;
      
      public var winerScore:int;
      
      public var winerAdd:int;
      
      public var loserId:int;
      
      public var loserScore:int;
      
      public var loserAdd:int;
      
      public function CompeteViewControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("CompeteViewControl是单例！");
         }
      }
      
      public static function getInstance() : CompeteViewControl
      {
         if(!g_instance)
         {
            g_instance = new CompeteViewControl();
         }
         return g_instance;
      }
      
      public function get competeAnimation() : CompeteAnimation
      {
         if(!this.m_competeAnimation)
         {
            this.m_competeAnimation = new CompeteAnimation();
         }
         return m_competeAnimation;
      }
      
      public function playRoundAnimation(param1:int) : void
      {
         this.competeAnimation.playRound(param1);
      }
      
      public function playGoAnimation() : void
      {
         this.competeAnimation.playGo();
      }
      
      public function playeCountBackAnimation() : void
      {
         this.competeAnimation.playCountBack();
      }
      
      public function playWinAnimation() : void
      {
         this.competeAnimation.playWin();
      }
      
      public function playLoseAnimation() : void
      {
         this.competeAnimation.playLose();
      }
      
      public function playDrawAnimation() : void
      {
         this.competeAnimation.playDraw();
      }
      
      public function playTimeoutAnimation() : void
      {
         this.competeAnimation.playTimeout();
      }
      
      public function playFinalAnimation() : void
      {
         this.competeAnimation.playFinal();
      }
      
      public function destroy() : void
      {
      }
      
      public function addAnimationOverListener(param1:Function) : void
      {
         this.competeAnimation.addEventListener("complete",param1);
      }
      
      public function removeAnimationOverListener(param1:Function) : void
      {
         this.competeAnimation.removeEventListener("complete",param1);
      }
      
      public function playBlack() : void
      {
         this.competeAnimation.playBlack();
      }
      
      public function showCompeteEvaluate() : void
      {
         if(!m_competeEvaluate)
         {
            m_competeEvaluate = new CompeteEvaluatePanel();
         }
         if(m_competeEvaluate.isPopUp)
         {
            return;
         }
         m_competeEvaluate.show();
         m_competeEvaluate.play();
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("EVALUATE_PANEL_OPEN"));
      }
      
      public function hideCompeteEvaluate() : void
      {
         if(m_competeEvaluate)
         {
            this.m_competeEvaluate.hide();
         }
         CompeteModule.getInstance().clearEvaluateData();
         if(RoomControl.getInstance().checkInWheelRoom())
         {
            PKRaceControl.getInstance().getWheelInfo();
         }
         else if(RoomControl.getInstance().checkInRoomType(52))
         {
            BeastRaceControl.getInstance().getBeastRaceInfo();
         }
         else if(RoomControl.getInstance().checkInRoomType(53))
         {
            FairRaceSend.sendGetFairRaceInfo();
         }
         winerId = 0;
         winerScore = 0;
         winerAdd = 0;
         this.loserId = 0;
         this.loserScore = 0;
         this.loserAdd = 0;
      }
      
      public function showCompete2v2Evaluate() : void
      {
         if(!m_compete2v2Evaluate)
         {
            m_compete2v2Evaluate = new Compete2v2EvaluatePanel();
         }
         if(m_compete2v2Evaluate.isPopUp)
         {
            return;
         }
         m_compete2v2Evaluate.show();
         m_compete2v2Evaluate.play();
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("EVALUATE_PANEL_OPEN"));
      }
      
      public function updateFairRaceScore(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int) : void
      {
         winerId = param1;
         winerScore = param2;
         winerAdd = param3;
         loserId = param4;
         loserScore = param5;
         loserAdd = param6;
      }
      
      public function hideCompete2v2Evaluate() : void
      {
         if(m_compete2v2Evaluate)
         {
            this.m_compete2v2Evaluate.hide();
         }
         CompeteModule.getInstance().clearEvaluateData();
      }
      
      public function showWin(param1:int = -1) : void
      {
         if(GameData.me.siteType == 1)
         {
            this.competeAnimation.showWin(param1);
         }
         else if(GameData.me.maxHP == GameData.me.HP)
         {
            this.competeAnimation.showPerfect();
         }
         else
         {
            this.competeAnimation.showWin();
         }
      }
      
      public function showLose() : void
      {
         this.competeAnimation.showLose();
      }
      
      public function clearAnimation() : void
      {
         return this.competeAnimation.hide();
      }
      
      public function get isPlayingBlack() : Boolean
      {
         return this.competeAnimation.isPlayingBlack;
      }
      
      public function showCompete3v3Evaluate() : void
      {
         if(!m_compete3v3Evaluate)
         {
            m_compete3v3Evaluate = new Compete3v3EvaluatePanel();
         }
         if(m_compete3v3Evaluate.isPopUp)
         {
            return;
         }
         m_compete3v3Evaluate.show();
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("EVALUATE_PANEL_OPEN"));
      }
      
      public function needUpdate3V3() : void
      {
         if(!m_compete3v3Evaluate)
         {
            m_compete3v3Evaluate = new Compete3v3EvaluatePanel();
         }
         m_compete3v3Evaluate.readyToUpdateWhenMainData();
      }
      
      public function close3v3Evaluate() : void
      {
         if(m_compete3v3Evaluate)
         {
            m_compete3v3Evaluate.hide();
         }
         CompeteModule.getInstance().clearEvaluateData();
      }
   }
}

