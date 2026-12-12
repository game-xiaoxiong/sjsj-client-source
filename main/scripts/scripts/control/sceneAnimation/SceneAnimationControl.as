package control.sceneAnimation
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.compete.CompeteModule;
   import control.conquer.ConquerControl;
   import control.room.PK2Control;
   import control.ui.UIEnableControl;
   import data.GameData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.filters.ColorMatrixFilter;
   import flash.utils.Timer;
   import utils.ColorMatrix;
   
   public class SceneAnimationControl
   {
      
      private static var g_instance:SceneAnimationControl;
      
      private var m_itemVec:Vector.<SceneAnimationItem>;
      
      private var m_currentItemID:int;
      
      private var m_timer:Timer;
      
      private var m_matrix:ColorMatrix;
      
      private var m_mcKO:MovieClip;
      
      private var m_mcKillingOne:MovieClip;
      
      private var m_mcPassFail:MovieClip;
      
      public var m_state:int;
      
      public function SceneAnimationControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("SceneAnimationControl是单例");
         }
         m_currentItemID = 0;
         m_matrix = new ColorMatrix();
      }
      
      public static function getInstance() : SceneAnimationControl
      {
         if(g_instance == null)
         {
            g_instance = new SceneAnimationControl();
         }
         return g_instance;
      }
      
      public function playAnimationByItem(param1:SceneAnimationItem) : void
      {
         this.stopCurrentPlay();
         this.m_currentItemID = 0;
         this.m_itemVec = new Vector.<SceneAnimationItem>();
         this.m_itemVec.push(param1);
         this.play();
         this.m_state = 1;
      }
      
      public function playAnimationByVec(param1:Vector.<SceneAnimationItem>) : void
      {
         if(this.m_itemVec)
         {
            this.stopCurrentPlay();
         }
         this.m_itemVec = param1;
         this.m_currentItemID = 0;
         this.play();
         this.m_state = 1;
      }
      
      private function play() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:SceneAnimationItem = this.m_itemVec[this.m_currentItemID];
         if(_loc3_.movieClip)
         {
            _loc3_.movieClip.play();
            if(_loc3_.endAsMovieClip)
            {
               _loc3_.movieClip.addEventListener("STOP",onMovieClipStop);
            }
            Global.g_SceneManager.addChildToScene(_loc3_.movieClip,9);
         }
         if(!_loc3_.movieClip || !_loc3_.endAsMovieClip)
         {
            Global.g_LocalEvents.addEventListener("TWEEN_SLOW_DOWN_OVER",onTweenSlowDownOver);
         }
         Global.g_SceneManager.setSceneSpeed(_loc3_.startSpeed,_loc3_.lastTime,_loc3_.endSpeed);
         if(!_loc3_.showBackGround)
         {
            UIEnableControl.onlyShowSprite();
         }
         else
         {
            UIEnableControl.onlyShowSpriteAndBackGround();
         }
         if(_loc3_.white)
         {
            m_timer = new Timer(60,0);
            m_timer.start();
            m_timer.addEventListener("timer",onTimerWhite);
            _loc1_ = _loc3_.whiteStart;
            if(_loc1_ != 0)
            {
               m_matrix.reset();
               m_matrix.adjustColor(_loc1_,0,0,0);
               _loc2_ = [new ColorMatrixFilter(m_matrix)];
               Global.g_SceneManager.addSpriteFilter(_loc2_);
               m_matrix.reset();
               m_matrix.adjustColor(-_loc1_,0,0,0);
               _loc2_ = [new ColorMatrixFilter(m_matrix)];
               Global.g_SceneManager.addBackGroundFilter(_loc2_);
            }
            else
            {
               Global.g_SceneManager.addSpriteFilter(null);
               Global.g_SceneManager.addBackGroundFilter(null);
            }
         }
      }
      
      public function stopCurrentPlay() : void
      {
         if(!this.m_itemVec)
         {
            return;
         }
         var _loc1_:SceneAnimationItem = this.m_itemVec[this.m_currentItemID];
         Global.g_SceneManager.normalSpeedScene();
         Global.g_SceneManager.normalStateScene();
         UIEnableControl.showAllLayer();
         Global.g_LocalEvents.removeEventListener("TWEEN_SLOW_DOWN_OVER",onTweenSlowDownOver);
         if(m_timer)
         {
            m_timer.stop();
            m_timer.removeEventListener("timer",onTimerWhite);
            m_timer = null;
         }
         if(!_loc1_)
         {
            return;
         }
         if(_loc1_.movieClip)
         {
            _loc1_.movieClip.removeEventListener("STOP",onMovieClipStop);
            _loc1_.movieClip.stop();
            Global.g_SceneManager.removeChildFromScene(_loc1_.movieClip,9);
         }
      }
      
      private function onMovieClipStop(param1:Event) : void
      {
         if(this.m_itemVec[this.m_currentItemID].movieClip && this.m_itemVec[this.m_currentItemID].endAsMovieClip)
         {
            this.stopCurrentPlay();
            if(this.m_currentItemID < this.m_itemVec.length - 1)
            {
               this.m_currentItemID++;
               this.play();
            }
            else
            {
               this.playerEnd();
            }
         }
      }
      
      private function onTweenSlowDownOver(param1:LocalEvent) : void
      {
         this.stopCurrentPlay();
         if(this.m_currentItemID < this.m_itemVec.length - 1)
         {
            this.m_currentItemID++;
            this.play();
         }
         else
         {
            this.playerEnd();
         }
      }
      
      private function onTimerWhite(param1:TimerEvent) : void
      {
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc2_:int = this.m_timer.currentCount * 60;
         if(_loc2_ > this.m_itemVec[m_currentItemID].whiteTime)
         {
            _loc2_ = this.m_itemVec[m_currentItemID].whiteTime;
            this.m_timer.stop();
            m_timer.removeEventListener("timer",onTimerWhite);
            m_timer = null;
         }
         var _loc4_:int = this.m_itemVec[m_currentItemID].whiteStart;
         var _loc7_:int = this.m_itemVec[m_currentItemID].whiteEnd;
         var _loc3_:int = this.m_itemVec[m_currentItemID].whiteTime;
         _loc5_ = _loc4_ + (_loc7_ - _loc4_) * _loc2_ / _loc3_;
         if(_loc5_ != 0)
         {
            m_matrix.reset();
            m_matrix.adjustColor(_loc5_,0,0,0);
            _loc6_ = [new ColorMatrixFilter(m_matrix)];
            Global.g_SceneManager.addSpriteFilter(_loc6_);
            m_matrix.reset();
            m_matrix.adjustColor(-_loc5_,0,0,0);
            _loc6_ = [new ColorMatrixFilter(m_matrix)];
            Global.g_SceneManager.addBackGroundFilter(_loc6_);
         }
         else
         {
            Global.g_SceneManager.addSpriteFilter(null);
            Global.g_SceneManager.addBackGroundFilter(null);
         }
      }
      
      private function playerEnd() : void
      {
         this.m_currentItemID = 0;
         this.m_itemVec = null;
         this.m_state = 2;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SLOW_DOWN_ANIMATION_OVER"));
      }
      
      public function addSlowDown() : void
      {
         if(staticCFG.currentFightArea == 4)
         {
            if(GameData.me.mapID == ConquerControl.getInstance().getMapId(5))
            {
               this.addKillEnemyWhite();
            }
            else
            {
               this.addNormal();
            }
         }
         else if(staticCFG.currentFightArea == 1 || staticCFG.currentFightArea == 13)
         {
            if(CompeteModule.getInstance().isComplete())
            {
               this.addKOWhite();
            }
            else
            {
               this.addNormal();
            }
         }
         else if(staticCFG.currentFightArea == 11 || staticCFG.currentFightArea == 12)
         {
            if(PK2Control.getInstance().isComplete)
            {
               this.addKOWhite();
            }
            else
            {
               this.addNormal();
            }
         }
         else
         {
            this.addNormal();
         }
      }
      
      public function addFailSlowDown() : void
      {
         this.addPassFailNormal();
      }
      
      private function addKOWhite() : void
      {
         if(!m_mcKO)
         {
            m_mcKO = Global.g_ResourcesManager.getResForDisObj("SJ_KO_ANIMATION") as MovieClip;
         }
         m_mcKO.gotoAndStop(1);
         var _loc1_:Vector.<SceneAnimationItem> = new Vector.<SceneAnimationItem>();
         _loc1_.push(new SceneAnimationItem(0,6000,0,false,m_mcKO,true));
         _loc1_[0].setWhite(255,1,255);
         _loc1_.push(new SceneAnimationItem(0,4000,30,true));
         _loc1_[1].setWhite(255,3500,0);
         _loc1_.push(new SceneAnimationItem(50,1000,50,true));
         this.playAnimationByVec(_loc1_);
      }
      
      private function addKillEnemyWhite() : void
      {
         if(!m_mcKillingOne)
         {
            m_mcKillingOne = Global.g_ResourcesManager.getResForDisObj("SJ_KILL_ONE_ANIMATION") as MovieClip;
         }
         m_mcKillingOne.gotoAndStop(1);
         var _loc1_:Vector.<SceneAnimationItem> = new Vector.<SceneAnimationItem>();
         _loc1_.push(new SceneAnimationItem(0,6000,0,false,m_mcKillingOne,true));
         _loc1_[0].setWhite(255,1,255);
         _loc1_.push(new SceneAnimationItem(0,4000,30,true));
         _loc1_[1].setWhite(255,3500,0);
         _loc1_.push(new SceneAnimationItem(50,1000,50,true));
         this.playAnimationByVec(_loc1_);
      }
      
      private function addNormal() : void
      {
         var _loc1_:Vector.<SceneAnimationItem> = new Vector.<SceneAnimationItem>();
         _loc1_.push(new SceneAnimationItem(0,3000,50,true));
         this.playAnimationByVec(_loc1_);
      }
      
      private function addPassFailNormal() : void
      {
         if(!m_mcPassFail)
         {
            m_mcPassFail = Global.g_ResourcesManager.getResForDisObj("Fla_PassFail_Mc") as MovieClip;
         }
         m_mcPassFail.gotoAndStop(1);
         var _loc1_:Vector.<SceneAnimationItem> = new Vector.<SceneAnimationItem>();
         _loc1_.push(new SceneAnimationItem(0,6000,0,true,m_mcPassFail,true));
         _loc1_.push(new SceneAnimationItem(50,1000,50,true));
         this.playAnimationByVec(_loc1_);
      }
      
      public function resetState() : void
      {
         this.m_state = 0;
         this.stopCurrentPlay();
         this.m_currentItemID = 0;
      }
      
      public function get state() : int
      {
         return this.m_state;
      }
   }
}

