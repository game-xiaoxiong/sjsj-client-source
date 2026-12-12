package ui.pk.window
{
   import animation.CountDownTween;
   import animation.ITween;
   import cfg.Global;
   import control.RenderControl;
   import control.TweenControl;
   import control.data.DataActionControl;
   import control.load.IProxyMsg;
   import control.load.IResetResourceWithProgress;
   import data.GameData;
   import data.PlayerData;
   import data.soul.SoulPKModel;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import module.ModuleManager;
   import render.role.Player4TeamView;
   import ui.WindowNotClose;
   import ui.base.FProgressBar;
   import ui.base.UIFactory;
   import ui.pk.PKControl;
   import utils.FCopyObj;
   import utils.TextFieldUtil;
   
   public class PKLoadingView extends WindowNotClose implements ITween, IResetResourceWithProgress
   {
      
      private var m_view:MovieClip;
      
      private var m_playerContainer:MovieClip;
      
      private var m_barContainer:MovieClip;
      
      private var m_hasInit:Boolean = false;
      
      private var m_meCompleted:Boolean = false;
      
      private var m_movieCompleted:Boolean = false;
      
      private var m_otherCompleted:Boolean = false;
      
      private var m_myBar:FProgressBar;
      
      private var m_otherBar:FProgressBar;
      
      private var m_currProgress:Number;
      
      private var m_myProgress:TextField;
      
      private var m_otherProgress:TextField;
      
      private var m_isStart:Boolean = false;
      
      private var m_speed:Number;
      
      private var m_leftId:int;
      
      private var m_rightId:int;
      
      private var m_hasSend:Boolean = true;
      
      public var m_player1:Player4TeamView;
      
      public var m_player2:Player4TeamView;
      
      private var m_pData1:PlayerData;
      
      private var m_pData2:PlayerData;
      
      private var m_countDownNumber:CountDownTween;
      
      public function PKLoadingView()
      {
         super();
         drawBackground(0);
      }
      
      override protected function measure() : void
      {
         super.measure();
         measuredHeight = 560;
         measuredWidth = 1000;
      }
      
      public function start(param1:int, param2:int) : void
      {
         m_leftId = param1;
         m_rightId = param2;
         if(!m_hasInit)
         {
            m_isStart = true;
            return;
         }
         m_isStart = false;
         m_currProgress = 0;
         m_speed = 0.0005;
         resetUI();
         if(param1 == GameData.me.id)
         {
            m_myBar.x = 0;
            m_otherBar.x = 480;
         }
         else
         {
            m_myBar.x = 480;
            m_otherBar.x = 0;
         }
         if(!m_meCompleted)
         {
            loadingPKModule();
         }
         m_hasSend = false;
         m_otherCompleted = false;
         m_movieCompleted = false;
         m_view.gotoAndPlay(1);
         m_countDownNumber.reset();
         resetRoleView();
         TweenControl.getInstance().addTween(this);
      }
      
      private function loading(param1:String) : void
      {
         Global.g_ResourcesManager.loadingSwf(param1,this);
      }
      
      private function resetUI() : void
      {
         m_view.gotoAndStop(1);
         m_playerContainer = m_view.playerContainer;
         m_barContainer = m_view.loadingBar;
         m_barContainer.addChild(m_myBar);
         m_barContainer.addChild(m_otherBar);
         m_barContainer.addChild(m_countDownNumber);
      }
      
      private function init() : void
      {
         m_hasInit = true;
         m_view = Global.g_ResourcesManager.getResForDisObj("SJ_PK_LoadingView") as MovieClip;
         m_view.x = 500;
         m_view.y = 280;
         m_view.gotoAndStop(1);
         m_view.addFrameScript(m_view.totalFrames - 5,onMovieCompleted);
         var _loc2_:Bitmap = UIFactory.getBitmap("SJ_PK_Bar");
         var _loc1_:Bitmap = UIFactory.getBitmap("SJ_PK_BarFrame");
         m_myBar = new FProgressBar();
         m_myBar.barFrame = _loc1_;
         m_myBar.bar = _loc2_;
         _loc2_ = UIFactory.getBitmap("SJ_PK_Bar");
         _loc1_ = UIFactory.getBitmap("SJ_PK_BarFrame");
         m_otherBar = new FProgressBar();
         m_otherBar.barFrame = _loc1_;
         m_otherBar.bar = _loc2_;
         m_myProgress = TextFieldUtil.getCenterTextField();
         m_otherProgress = TextFieldUtil.getCenterTextField();
         m_myProgress.x = _loc1_.width / 2;
         m_otherProgress.x = m_myProgress.x;
         m_myBar.maxValue = 100;
         m_otherBar.maxValue = 100;
         m_myBar.addChild(m_myProgress);
         m_otherBar.addChild(m_otherProgress);
         m_myBar.y = 50;
         m_otherBar.y = m_myBar.y;
         m_countDownNumber = new CountDownTween("SJ_Reward_TimeNum",30000,35);
         m_countDownNumber.move(380,30);
         addElement(m_view);
         if(m_isStart)
         {
            start(m_leftId,m_rightId);
         }
      }
      
      private function loadingPKModule() : void
      {
      }
      
      private function onMovieCompleted() : void
      {
         m_movieCompleted = true;
         if(m_meCompleted && m_hasSend == false)
         {
            m_hasSend = true;
            PKControl.getInstance().onMeLoadResOK();
         }
      }
      
      public function onOtherLoadOK() : void
      {
         m_speed = 0.2;
      }
      
      public function onProgress(param1:Number) : void
      {
         if(!m_hasInit)
         {
            return;
         }
         param1 *= 100;
         m_myBar.nowValue = param1;
         m_myProgress.text = param1.toString() + "%";
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         if(!m_hasInit)
         {
            init();
            m_hasInit = true;
            return;
         }
         m_meCompleted = true;
         if(m_hasSend == false && m_movieCompleted == true)
         {
            onMovieCompleted();
         }
         ModuleManager.getInstance().resetResource(param1);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         if(!m_hasInit)
         {
            return;
         }
         m_countDownNumber.refresh(param1);
         m_player1.refresh(param1);
         m_player2.refresh(param1);
         if(m_meCompleted == true && m_otherCompleted == true)
         {
            PKControl.getInstance().closeLoadingView();
         }
         m_currProgress += param1 * m_speed;
         if(m_currProgress > 100)
         {
            m_otherCompleted = true;
            m_currProgress = 100;
         }
         m_otherBar.nowValue = m_currProgress;
         m_otherProgress.text = int(m_currProgress).toString() + "%";
      }
      
      private function resetRoleView() : void
      {
         if(!m_player1)
         {
            m_player1 = new Player4TeamView(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
            m_player1.talk(SoulPKModel.getInstance().getTalk(0),2);
         }
         else
         {
            m_player1.clear();
         }
         if(!m_player2)
         {
            m_player2 = new Player4TeamView(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
            m_player2.talk(SoulPKModel.getInstance().getTalk(0));
         }
         else
         {
            m_player2.clear();
         }
         m_playerContainer.addChild(m_player1);
         m_playerContainer.addChild(m_player2);
         var _loc1_:PlayerData = GameData.g_playerList.getPlayer(m_leftId);
         m_pData1 = FCopyObj.clone(_loc1_);
         m_pData1.actID = 4;
         m_pData1.modelId = 1;
         m_pData1.titleOptionChanged = true;
         m_pData1.panelDir = 1;
         m_pData1.x = 243;
         m_pData1.y = 340;
         m_player1.reset(m_pData1);
         _loc1_ = GameData.g_playerList.getPlayer(m_rightId);
         m_pData2 = FCopyObj.clone(_loc1_);
         m_pData2.actID = 4;
         m_pData2.modelId = 1;
         m_pData2.titleOptionChanged = true;
         m_pData2.panelDir = -1;
         m_pData2.x = 743;
         m_pData2.y = 340;
         m_player2.reset(m_pData2);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         m_currProgress = 0;
         m_otherCompleted = false;
         m_movieCompleted = false;
         m_otherBar.nowValue = 0;
         m_view.gotoAndStop(0);
         TweenControl.getInstance().removeTween(this);
      }
   }
}

