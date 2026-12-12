package func.dragonBoat.typingGame
{
   import cfg.Global;
   import control.KeyControl;
   import control.prompt.PromptWindowControl;
   import event.ParameterEvent;
   import flash.display.MovieClip;
   import net.protocol.dragonboat.DragonBoatSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.profile.PKClock;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.window.F_window;
   import utils.easing.Back;
   import utils.easing.TweenUtil;
   
   public class DragonBoatGame extends F_window
   {
      
      public const HIT_NUM:int = 30;
      
      public const STATE_CLOSE:int = 0;
      
      public const STATE_START:int = 1;
      
      public const STATE_STOP:int = 2;
      
      private var m_state:int;
      
      private var m_time:int;
      
      private var m_gameState:int;
      
      private var m_progressBar:F_progressBar;
      
      private var m_letterVec:Vector.<DragonBoatLetter>;
      
      private var m_codeArr:Array;
      
      private var m_speed:Number = 0.2;
      
      private var m_speedAdd:Number = 0;
      
      private var m_feverTime:int;
      
      private var m_mcMiss:MovieClip;
      
      private var m_mcPerfect:MovieClip;
      
      private var m_mcWorld:MovieClip;
      
      private var m_vecBoats:Vector.<DragonBoat>;
      
      private var m_mcSpace:MovieClip;
      
      private var m_mcDrums:MovieClip;
      
      private var m_mcDrumsProgress:MovieClip;
      
      private var m_mcDestination:DragonBoatDestination;
      
      private var m_mcVecLittleBoat:Vector.<DragonBoatLittle>;
      
      private var m_mcEndMovie:MovieClip;
      
      private var m_mcFinishMovie:MovieClip;
      
      private var m_mcReadyGo:MovieClip;
      
      private var m_mcBg:MovieClip;
      
      private var m_mcTime:PKClock;
      
      private var m_mcLockTimer:MovieClip;
      
      public function DragonBoatGame(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_resourceList = ["dragonboatgameUI"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_dragonboat_gameUI") as MovieClip;
         initPanel();
         super.createChildren();
         updateData();
         this.initBoatInfo();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         m_mcEndMovie.gotoAndStop(1);
         m_mcReadyGo.gotoAndStop(1);
         updateData();
      }
      
      private function doExit(param1:Boolean = false) : void
      {
         if(!param1)
         {
            DragonBoatSend.requestDragonExit();
         }
         super.hide();
         this.stop();
         DragonBoatController.instance.isComplete = false;
         DragonBoatController.instance.onOpenStartPanel();
         DragonBoatController.instance.dragonBoatState = 2;
         m_mcEndMovie.gotoAndStop(1);
         m_mcReadyGo.gotoAndStop(1);
         this.m_state = 2;
         m_gameState = 2;
         for each(var _loc2_:DragonBoatLetter in m_letterVec)
         {
            _loc2_.y = -1;
         }
         DragonBoatController.instance.setiBoatsDataByIndex(0,3);
         DragonBoatController.instance.setiBoatsDataByIndex(1000,0);
         DragonBoatController.instance.setiBoatsDataByIndex(1000,1);
         DragonBoatController.instance.setiBoatsDataByIndex(1000,2);
         refresh(0,false);
         m_mcTime.stopCountDown();
         m_mcLockTimer.visible = false;
         m_mcBg.stop();
      }
      
      override public function hide() : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         if(!m_loadCompleted)
         {
            return;
         }
         if(!DragonBoatController.instance.isComplete)
         {
            _loc2_ = Number(DragonBoatController.instance.raceMemberList[DragonBoatController.instance.myRaceIndex - 1][3]);
            if(_loc2_ >= 1000)
            {
               _loc3_ = "竞技还没有完成，退出只能得第三名，确认退出？";
               _loc1_ = new PromptMsgCanCallBack(_loc3_,"系统提示",4);
               _loc1_.yesLabel = "确定";
               _loc1_.noLabel = "取消";
               _loc1_.yesCallBack = doExit;
               PromptWindowControl.getInstance().prompt(_loc1_);
            }
            else
            {
               doExit();
            }
         }
         else
         {
            doExit();
         }
      }
      
      private function initPanel() : void
      {
         var _loc2_:int = 0;
         m_progressBar = new F_progressBar(m_mainView["fla_mcProgress"]);
         m_progressBar.maxValue = 3000;
         m_letterVec = new Vector.<DragonBoatLetter>();
         m_letterVec.push(new DragonBoatLetter("J",m_mainView["fla_mcLetter0"],500,60));
         m_letterVec.push(new DragonBoatLetter("S",m_mainView["fla_mcLetter1"],370,60));
         m_letterVec.push(new DragonBoatLetter("D",m_mainView["fla_mcLetter2"],430,60));
         m_letterVec.push(new DragonBoatLetter("K",m_mainView["fla_mcLetter3"],560,60));
         m_codeArr = [];
         for each(var _loc1_:DragonBoatLetter in m_letterVec)
         {
            m_mainView.addChild(_loc1_.letterMC);
            m_codeArr[_loc1_.code] = _loc1_;
         }
         m_mcMiss = m_mainView["fla_mcMiss"];
         m_mcMiss.visible = false;
         m_mcMiss.y = 350;
         m_mcPerfect = m_mainView["fla_mcItem"];
         m_mcPerfect.visible = false;
         showPerfect(0);
         m_mcWorld = m_mainView["fla_mcWorld"];
         m_mcWorld.visible = false;
         m_vecBoats = new Vector.<DragonBoat>();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            m_vecBoats.push(new DragonBoat(_loc2_,m_mainView["fla_mcBoat" + _loc2_]));
            _loc2_++;
         }
         m_mcSpace = m_mainView["fla_mcSpace"];
         m_mcSpace.stop();
         m_mcSpace.visible = false;
         m_mcDrums = m_mainView["fla_mcDrums"];
         m_mcDrumsProgress = m_mainView["fla_mcDrumProgress"];
         m_mcDestination = new DragonBoatDestination(m_mainView["fla_mcDestination"]);
         m_mcVecLittleBoat = new Vector.<DragonBoatLittle>();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            m_mcVecLittleBoat.push(new DragonBoatLittle(m_mainView["fla_mcLittleHead" + _loc2_],_loc2_));
            _loc2_++;
         }
         m_mcEndMovie = m_mainView["fla_mcEndGame"];
         m_mcEndMovie.gotoAndStop(1);
         m_mcEndMovie.addFrameScript(m_mcEndMovie.totalFrames - 1,onMovieEnd);
         m_mcFinishMovie = m_mainView["fla_mcEndMovie"];
         m_mcFinishMovie.gotoAndStop(1);
         m_mcFinishMovie.addFrameScript(m_mcFinishMovie.totalFrames - 1,onMovieFinish);
         m_mcReadyGo = m_mainView["fla_mcReadyGO"];
         m_mcReadyGo.gotoAndStop(1);
         m_mcReadyGo.addFrameScript(m_mcReadyGo.totalFrames - 1,onMovieEndStartGame);
         m_mcBg = m_mainView["fla_mcBG"];
         m_mcBg.stop();
         m_mcLockTimer = m_mainView["fla_mcTimer"];
         m_mcLockTimer.visible = false;
         m_mcTime = new PKClock(m_mcLockTimer,"SJ_PK_Number_Count");
         m_mcTime.addEventListener("CHANGE_TIME",onClockChangeTime);
         updateData();
      }
      
      public function showTimer() : void
      {
         m_mcTime.startCountDown(20);
         m_mcLockTimer.visible = true;
      }
      
      private function onClockChangeTime(param1:ParameterEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         if(_loc2_ == 0)
         {
            m_mcTime.stopCountDown();
         }
      }
      
      public function updateData() : void
      {
         m_mcBg.play();
         this.m_state = 2;
         m_gameState = 2;
         refresh(0,false);
         if(TweenUtil.hasTween(m_mcWorld))
         {
            TweenUtil.removeTween(m_mcWorld,false);
         }
         m_mcWorld.visible = true;
         TweenUtil.tweenTo(m_mcWorld,2,{"onComplete":onStartGame});
      }
      
      private function onStartGame(param1:*) : void
      {
         m_mcWorld.visible = false;
         m_mcReadyGo.gotoAndPlay(1);
      }
      
      private function showPerfect(param1:int) : void
      {
         var _loc3_:int = param1 / 10;
         var _loc2_:int = param1 % 10;
         m_mcPerfect["fla_mcNum0"].gotoAndStop(_loc3_ + 1);
         m_mcPerfect["fla_mcNum1"].gotoAndStop(_loc2_ + 1);
      }
      
      public function stop() : void
      {
         this.m_state = 2;
         KeyControl.removeKeyDownListener(onKeyDown);
      }
      
      public function onKeyDown(param1:int) : void
      {
         if(DragonBoatController.instance.isComplete)
         {
            return;
         }
         var _loc3_:int = DragonBoatController.instance.typeState();
         if(_loc3_ == 2)
         {
            if(param1 != 32)
            {
               return;
            }
            DragonBoatController.instance.iTime += 26;
            return;
         }
         DragonBoatController.instance.iTime = 1005;
         if(TweenUtil.hasTween(m_mcMiss))
         {
            TweenUtil.removeTween(m_mcMiss,true);
         }
         if(TweenUtil.hasTween(m_mcPerfect))
         {
            TweenUtil.removeTween(m_mcPerfect,true);
         }
         var _loc2_:DragonBoatLetter = m_codeArr[param1] as DragonBoatLetter;
         if(_loc2_)
         {
            if(_loc2_.y != -1 && _loc2_.y > 320)
            {
               trace("击中字符：",_loc2_.letter,"y为:",_loc2_.y);
               _loc2_.y = -2;
               DragonBoatController.instance.iPerfect += 1;
               showPerfect(DragonBoatController.instance.iPerfect);
               if(DragonBoatController.instance.iPerfect >= 30)
               {
                  DragonBoatController.instance.iPerfect = 0;
                  DragonBoatController.instance.iTime = 9000;
                  DragonBoatController.instance.iFEVERNum += 1;
                  m_feverTime = m_feverTime + 1;
               }
               m_mcPerfect.visible = true;
               TweenUtil.tweenTo(m_mcPerfect,0.8,{
                  "scaleX":1.2,
                  "scaleY":1.2,
                  "y":m_mcPerfect.y - 100,
                  "onComplete":onShowPerfect,
                  "ease":Back.easeOut
               });
               return;
            }
         }
         DragonBoatController.instance.iPerfect = 0;
         m_mcMiss.visible = true;
         TweenUtil.tweenTo(m_mcMiss,0.8,{
            "y":m_mcMiss.y - 100,
            "onComplete":completeHandler,
            "ease":Back.easeOut
         });
      }
      
      private function onShowPerfect(param1:*) : void
      {
         m_mcPerfect.visible = false;
         m_mcPerfect.y = 350;
         m_mcPerfect.scaleX = 1;
         m_mcPerfect.scaleY = 1;
      }
      
      private function completeHandler(param1:*) : void
      {
         m_mcMiss.visible = false;
         m_mcMiss.y = 350;
      }
      
      public function refresh(param1:int, param2:Boolean = true) : void
      {
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:DragonBoatLetter = null;
         var _loc8_:int = 0;
         if(param2 && m_gameState == 2)
         {
            return;
         }
         if(!DragonBoatController.instance.isComplete)
         {
            DragonBoatController.instance.iUserTime += param1;
         }
         updateDrum();
         if(m_progressBar == null)
         {
            return;
         }
         m_progressBar.nowValue = DragonBoatController.instance.raceMemberList[DragonBoatController.instance.myRaceIndex - 1][3];
         var _loc5_:int = DragonBoatController.instance.typeState();
         if(_loc5_ == 2)
         {
            m_mcSpace.play();
            m_mcSpace.visible = true;
            this.m_state = 2;
         }
         else
         {
            m_mcSpace.stop();
            m_mcSpace.visible = false;
            this.m_state = 1;
         }
         if(this.m_state == 1)
         {
            m_time += param1;
            m_speedAdd += param1 * 0.2 / 100000;
            if(m_speedAdd > 0.1)
            {
               m_speedAdd = 0;
            }
            if(m_time > 1000)
            {
               if(!DragonBoatController.instance.isComplete)
               {
                  m_time = 0;
                  this.createNewLetter();
                  _loc7_ = 0;
                  while(_loc7_ < m_feverTime)
                  {
                     _loc3_ = Math.random() * 10;
                     if(_loc3_ > 8)
                     {
                        this.createNewLetter();
                     }
                     _loc7_++;
                  }
               }
            }
            _loc8_ = param1 * (m_speed + m_speedAdd);
            for each(_loc4_ in m_letterVec)
            {
               if(_loc4_.y > -1)
               {
                  _loc4_.y += _loc8_;
                  if(_loc4_.y > 500)
                  {
                     _loc4_.y = -1;
                  }
               }
            }
         }
         else
         {
            for each(_loc4_ in m_letterVec)
            {
               _loc4_.y = -1;
            }
         }
         if(m_vecBoats)
         {
            for each(var _loc6_:DragonBoat in m_vecBoats)
            {
               _loc6_.updatePosition();
            }
            m_mcDestination.updatePosition();
         }
         if(m_mcVecLittleBoat)
         {
            for each(var _loc9_:DragonBoatLittle in m_mcVecLittleBoat)
            {
               _loc9_.updatePosition();
            }
         }
      }
      
      public function initBoatInfo() : void
      {
         for each(var _loc1_:DragonBoat in m_vecBoats)
         {
            _loc1_.initData();
         }
         if(m_mcVecLittleBoat)
         {
            for each(var _loc2_:DragonBoatLittle in m_mcVecLittleBoat)
            {
               _loc2_.initData();
            }
         }
      }
      
      public function syncDragonBoatPosition(param1:int) : void
      {
         var _loc2_:DragonBoat = null;
         if(m_vecBoats)
         {
            _loc2_ = m_vecBoats[param1 - 1];
            if(_loc2_)
            {
               _loc2_.syncPosition();
            }
         }
      }
      
      public function showFinishBoatX(param1:int) : void
      {
         if(m_vecBoats)
         {
            for each(var _loc2_:DragonBoat in m_vecBoats)
            {
               _loc2_.showFinish(param1);
            }
         }
      }
      
      private function createNewLetter() : void
      {
         var _loc3_:DragonBoatLetter = null;
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         for each(_loc3_ in m_letterVec)
         {
            if(_loc3_.y == -1)
            {
               _loc1_.push(_loc3_);
            }
         }
         if(_loc1_.length > 0)
         {
            _loc2_ = _loc1_.length * Math.random();
            _loc3_ = _loc1_[_loc2_] as DragonBoatLetter;
            _loc3_.y = 0;
         }
      }
      
      public function start() : void
      {
         this.m_state = 1;
         KeyControl.addKeyDownListener(onKeyDown);
      }
      
      private function updateDrum() : void
      {
         var _loc2_:int = 0;
         if(m_mainView == null)
         {
            return;
         }
         var _loc1_:int = DragonBoatController.instance.typeState();
         if(_loc1_ == 2)
         {
            m_mcDrums.visible = false;
            m_mcDrums.stop();
            m_mcDrumsProgress.visible = true;
            _loc2_ = m_mcDrumsProgress.totalFrames - m_mcDrumsProgress.totalFrames * DragonBoatController.instance.iTime / 9000;
            m_mcDrumsProgress.gotoAndStop(_loc2_);
         }
         else
         {
            m_mcDrums.visible = true;
            m_mcDrums.play();
            m_mcDrumsProgress.visible = false;
         }
      }
      
      public function onShowEndMovie() : void
      {
         m_mcEndMovie.gotoAndPlay(1);
      }
      
      public function onShowFinishMovie() : void
      {
         m_mcFinishMovie.gotoAndPlay(1);
      }
      
      private function onMovieFinish() : void
      {
         m_mcFinishMovie.gotoAndStop(1);
      }
      
      private function onMovieEnd() : void
      {
         m_mcEndMovie.gotoAndStop(1);
         this.hide();
      }
      
      private function onMovieEndStartGame() : void
      {
         m_mcReadyGo.gotoAndStop(1);
         m_gameState = 1;
         m_feverTime = 0;
         start();
         DragonBoatController.instance.dragonBoatState = 1;
         for each(var _loc1_:DragonBoat in m_vecBoats)
         {
            if(_loc1_)
            {
               _loc1_.boatPlay();
            }
         }
      }
   }
}

