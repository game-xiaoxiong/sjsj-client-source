package ui.tanabata
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import data.ActivityData;
   import data.tanabata.TanabataModel;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import module.ActivityState;
   import net.tanabata.TanabataSend;
   import ui.base.BitmapNumber;
   import ui.drums.AbsDrums;
   import ui.tanabata.base.Magpie;
   import ui.tanabata.base.MagpieKing;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.ResetUIComponent;
   
   public class TanabataDrums extends ResetUIComponent implements ITween
   {
      
      protected var m_mainView:MovieClip;
      
      protected var m_drums:AbsDrums;
      
      protected var m_magpieList:Vector.<Magpie>;
      
      private var m_result:MovieClip;
      
      private var m_prepare:MovieClip;
      
      private var m_closeBtn:F_button;
      
      private var m_counter:int;
      
      private var m_state:ActivityState;
      
      private var m_prepareCountDown:BitmapNumber;
      
      private var m_startCountDown:MovieClip;
      
      private var m_startMinutes:BitmapNumber;
      
      private var m_startSeconds:BitmapNumber;
      
      private var m_resultView:MovieClip;
      
      private var m_fullImage:MovieClip;
      
      private var m_resultNum:Vector.<F_label>;
      
      private var m_progressMC:MovieClip;
      
      private var m_progressBar:F_progressBar;
      
      private var m_fullMC:MovieClip;
      
      public function TanabataDrums()
      {
         super();
      }
      
      private function onPlayDrums(param1:Event) : void
      {
         ++this.m_counter;
         if(this.m_counter < 3)
         {
            return;
         }
         this.m_counter = 0;
         TanabataSend.hitBird();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_resourceList = ["TanabataDrums"];
         m_barType = 2;
      }
      
      override protected function createChildren() : void
      {
         this.m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Tanabata_Panel") as MovieClip;
         this.m_drums = new AbsDrums(this.m_mainView["fla_btnDrumHead"]);
         this.m_drums.addEventListener(AbsDrums.PlayDrums,this.onPlayDrums);
         this.m_result = this.m_mainView["fla_mcResult"];
         this.m_prepare = this.m_mainView["fla_mcPrepare"];
         this.m_startCountDown = this.m_mainView["fla_mcRemain"];
         this.m_closeBtn = new F_button(this.m_mainView["fla_btnClose"]);
         this.m_fullImage = this.m_result["fla_mcFull"];
         this.m_fullImage.visible = false;
         this.m_prepareCountDown = new BitmapNumber("SJ_Dums_CountDownNumber",48);
         this.m_startSeconds = new BitmapNumber("SJ_Dums_CountDownNumber",48);
         this.m_startMinutes = new BitmapNumber("SJ_Dums_CountDownNumber",48);
         this.m_prepareCountDown.length = 2;
         this.m_startSeconds.length = 2;
         this.m_startMinutes.length = 2;
         this.m_prepareCountDown.scaleX = 0.5;
         this.m_prepareCountDown.scaleY = 0.5;
         this.m_startSeconds.scaleX = 0.7;
         this.m_startSeconds.scaleY = 0.7;
         this.m_startMinutes.scaleX = 0.7;
         this.m_startMinutes.scaleY = 0.7;
         this.m_result.visible = false;
         this.m_prepare.visible = false;
         addElement(this.m_mainView);
         this.m_prepare["fla_mcCountDown"].addChild(this.m_prepareCountDown);
         this.m_startCountDown["fla_mcMinutes"].addChild(this.m_startMinutes);
         this.m_startCountDown["fla_mcSeconds"].addChild(this.m_startSeconds);
         this.m_closeBtn.addEventListener(MouseEvent.CLICK,this.onCloseBtnClick);
         this.m_progressMC = this.m_mainView["fla_mcProgressHodler"];
         this.m_progressBar = new F_progressBar(this.m_progressMC["fla_mcProgress"]);
         this.m_progressBar.maxValue = 150;
         this.m_progressBar.nowValue = 0;
         this.m_fullMC = this.m_progressMC["fla_mcFull"];
         this.m_fullMC.gotoAndStop(1);
         this.initAllMagpie();
         super.createChildren();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         switch(this.m_state.state)
         {
            case ActivityState.statePrepare:
               this.m_prepareCountDown.number = int(this.m_state.countDownNum / 1000);
               break;
            case ActivityState.stateStart:
               this.m_startMinutes.number = int(this.m_state.countDownNum / 60000);
               this.m_startSeconds.number = int(this.m_state.countDownNum / 1000) % 60;
               this.m_progressBar.nowValue = TanabataControl.getInstance().num;
               break;
            case ActivityState.stateEnd:
         }
      }
      
      private function prepare() : void
      {
         this.m_result.visible = false;
         this.m_prepare.visible = true;
         this.m_startCountDown.visible = false;
         this.m_progressMC.visible = false;
         this.m_drums.destroy();
         this.magpieClear();
      }
      
      private function start() : void
      {
         this.magpieStartFly();
         this.m_drums.openInit();
         this.m_startCountDown.visible = true;
         this.m_progressMC.visible = true;
         this.m_result.visible = false;
         this.m_prepare.visible = false;
      }
      
      private function end() : void
      {
         this.m_startCountDown.visible = false;
         this.m_progressMC.visible = false;
         this.m_prepare.visible = false;
         this.m_drums.destroy();
         this.magpieClear();
         this.updateResult();
      }
      
      public function updateResult() : void
      {
         var _loc1_:Array = ActivityData.g_hitBirdResult;
         if(_loc1_ == null)
         {
            return;
         }
         if(_loc1_.length < 6)
         {
            return;
         }
         if(this.m_state.state != ActivityState.stateEnd)
         {
            this.m_state.state = ActivityState.stateEnd;
         }
         this.m_result.visible = true;
         var _loc2_:int = 0;
         while(_loc2_ < 7)
         {
            this.m_result["fla_textNum" + (_loc2_ + 1)].text = _loc1_[_loc2_].toString();
            _loc2_++;
         }
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         for each(_loc4_ in _loc1_)
         {
            _loc3_ += _loc4_;
         }
         if(_loc3_ >= 150)
         {
            this.m_fullImage.visible = true;
         }
         else
         {
            this.m_fullImage.visible = false;
         }
      }
      
      private function initAllMagpie() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Magpie = null;
         var _loc7_:int = 0;
         this.m_magpieList = new Vector.<Magpie>();
         var _loc1_:Array = TanabataModel.getMagpieList();
         var _loc2_:int = int(_loc1_.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = int(_loc1_[_loc3_]);
            if(_loc4_ < 7)
            {
               _loc6_ = new Magpie(_loc4_);
            }
            else
            {
               _loc6_ = new MagpieKing(_loc4_);
            }
            addElement(_loc6_);
            this.m_magpieList.push(_loc6_);
            _loc3_++;
         }
      }
      
      private function magpieStartFly() : void
      {
         var _loc1_:Magpie = null;
         var _loc2_:int = 0;
         for each(_loc1_ in this.m_magpieList)
         {
            _loc2_ = 10000 * Math.random();
            _loc1_.startFly(_loc2_);
         }
      }
      
      private function magpieClear() : void
      {
         var _loc1_:Magpie = null;
         for each(_loc1_ in this.m_magpieList)
         {
            _loc1_.destroy();
         }
      }
      
      public function magpieFallDown(param1:int) : void
      {
         var _loc2_:Magpie = null;
         for each(_loc2_ in this.m_magpieList)
         {
            if(_loc2_.style == param1)
            {
               if(_loc2_.isFly() == true)
               {
                  _loc2_.fall();
                  return;
               }
            }
         }
      }
      
      private function onCloseBtnClick(param1:MouseEvent) : void
      {
         hide();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.openInit();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         TweenControl.getInstance().removeTween(this);
      }
      
      public function onSwitchState() : void
      {
         this.m_state = TanabataControl.getInstance().state;
         switch(this.m_state.state)
         {
            case ActivityState.statePrepare:
               this.prepare();
               break;
            case ActivityState.stateStart:
               this.start();
               break;
            case ActivityState.stateEnd:
               this.end();
         }
      }
      
      private function openInit() : void
      {
         this.onSwitchState();
         TweenControl.getInstance().addTween(this);
      }
      
      override protected function onLoadingCompleted() : void
      {
         super.onLoadingCompleted();
         this.openInit();
      }
   }
}

