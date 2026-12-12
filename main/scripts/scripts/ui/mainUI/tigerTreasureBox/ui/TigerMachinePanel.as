package ui.mainUI.tigerTreasureBox.ui
{
   import cfg.Global;
   import control.TimeManage;
   import control.gp.GPControl;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.base.UIFactory;
   import ui.mainUI.tigerTreasureBox.TigerMachineModule;
   import ui.mainUI.tigerTreasureBox.data.TigerMachineData;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class TigerMachinePanel extends F_window
   {
      
      private var m_gridRewardVec:Vector.<F_absGrid>;
      
      private var m_txtLeaveTime:F_label;
      
      private var m_txtTips:F_label;
      
      private var m_mcPresentBox:MovieClip;
      
      private var m_mcRollGun:MovieClip;
      
      private var m_starUI:StarUI;
      
      private var m_avatarUI:AvatarUI;
      
      private var m_mcClock:MovieClip;
      
      private var m_leaveTimeStr:String;
      
      private var m_mcStarUI:MovieClip;
      
      private var m_mcAvatarUI:MovieClip;
      
      private var m_btnGP:SimpleButton;
      
      private var m_mcClickMe:MovieClip;
      
      private var m_mcLight:MovieClip;
      
      private var m_curGunState:int;
      
      private var m_isGunPlaying:Boolean = false;
      
      private var m_nowTime:Number;
      
      private var m_lastTime:Number = 0;
      
      public function TigerMachinePanel()
      {
         super();
      }
      
      public function get avatarUI() : AvatarUI
      {
         return m_avatarUI;
      }
      
      public function set leaveTimeStr(param1:String) : void
      {
         m_leaveTimeStr = param1;
         m_txtLeaveTime.text = m_leaveTimeStr;
         trace(m_leaveTimeStr + ",," + m_txtLeaveTime.text);
      }
      
      override protected function createChildren() : void
      {
         var _loc2_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("TigerMachineBox_MainView_Mc") as MovieClip;
         m_gridRewardVec = new Vector.<F_absGrid>();
         m_mcStarUI = m_mainView["fla_mcStarBox"] as MovieClip;
         m_btnGP = m_mainView["fla_btnOpenGP"] as SimpleButton;
         m_btnGP.addEventListener("click",onGPClick);
         m_mcClickMe = m_mainView["fla_mcClickMe"] as MovieClip;
         m_mcLight = m_mainView["fla_mcLight"] as MovieClip;
         this.pushMovingObject(m_mcLight);
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            m_gridRewardVec.push(new F_absGrid(0,m_mainView["fla_gridReward" + (_loc2_ + 1)]));
            _loc2_++;
         }
         StarFlyAnimationMaker.g_rewardVec = m_gridRewardVec;
         m_mcAvatarUI = m_mainView["fla_mcTouxiangContainer"] as MovieClip;
         m_starUI = new StarUI(m_mcStarUI);
         m_avatarUI = new AvatarUI(m_mcAvatarUI);
         m_txtLeaveTime = new F_label(m_mainView["fla_txtLeaveTime"] as TextField);
         m_txtTips = new F_label(m_mainView["fla_txtTips"] as TextField);
         m_mcRollGun = m_mainView["fla_mcRockAndRoll"] as MovieClip;
         m_mcClock = m_mainView["fla_mcClock"] as MovieClip;
         m_mcClickMe.visible = false;
         changeGunState(1);
         m_mcRollGun.buttonMode = true;
         super.createChildren();
         m_mainView.x = stage.width / 2 - m_mainView.width / 2;
         m_mainView.y = stage.height / 2 - m_mainView.height / 2;
         updateWhenInit();
         updateWhenShow();
         var _loc1_:Bitmap = UIFactory.getBitmap("SJ_GPAdv_TigerMachine_Icon");
         _loc1_.x = 49;
         _loc1_.y = 381;
         m_mainView.addChild(_loc1_);
         _loc1_ = UIFactory.getBitmap("SJ_GPAdv_TigerMachine_Text");
         _loc1_.x = 28;
         _loc1_.y = 485;
         m_mainView.addChild(_loc1_);
      }
      
      protected function onGPClick(param1:MouseEvent) : void
      {
         GPControl.getInstance().openQuickPayPanel();
      }
      
      public function updateWhenInit() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_gridRewardVec[_loc1_].addOrUpdateIcon(TigerMachineData.getInstance().propRewardVec[_loc1_ + 1]);
            _loc1_++;
         }
         m_starUI.init();
         m_avatarUI.initAvatar();
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         this.removeListenerWhenClose();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["TigerMachineBox","GPIntroduce_TigerMachine"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         updateWhenShow();
      }
      
      public function updateWhenShow() : void
      {
         if(isPopUp && Boolean(m_loadCompleted))
         {
            addListenerWhenShow();
            m_starUI.lightTheStars();
            updateWhenProtocal();
         }
      }
      
      public function addListenerWhenShow() : void
      {
         updateWhenTick();
         TimeManage.getInstance().add(1000,updateWhenTick);
         m_mcRollGun.addFrameScript(m_mcRollGun.totalFrames - 1,onEndGun);
         m_mcRollGun.addEventListener("click",onClickRollGun);
      }
      
      private function changeGunState(param1:int) : void
      {
         m_curGunState = param1;
         switch(m_curGunState - 1)
         {
            case 0:
               m_mcRollGun.gotoAndStop(1);
               break;
            case 1:
               m_mcRollGun.gotoAndStop(2);
               break;
            case 2:
               m_mcRollGun.gotoAndPlay(3);
               m_isGunPlaying = true;
         }
      }
      
      private function onEndGun() : void
      {
         m_isGunPlaying = false;
         updateWhenProtocal();
      }
      
      protected function onClickRollGun(param1:MouseEvent) : void
      {
         switch(TigerMachineModule.getInstance().checkCanRollStatus())
         {
            case 0:
               TigerMachineModule.getInstance().requestCheskLottery();
               changeGunState(3);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("还没到时间哦");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包已满，清理背包再来吧");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("今日抽奖次数已用完，请明天再来");
         }
      }
      
      public function removeListenerWhenClose() : void
      {
         TimeManage.getInstance().remove(updateWhenTick);
         m_mcRollGun.removeEventListener("click",onClickRollGun);
      }
      
      public function updateWhenTick() : void
      {
         var _loc1_:String = null;
         if(m_isGunPlaying)
         {
            return;
         }
         leaveTimeStr = TigerMachineData.getInstance().leaveTimeStr;
         if(TigerMachineData.getInstance().leaveTime == 0)
         {
            _loc1_ = "时间到啦，点击摇杆抽奖吧";
            m_mcClickMe.visible = true;
            changeGunState(2);
         }
         else
         {
            _loc1_ = "距离下次抽奖还有";
            m_mcClickMe.visible = false;
            changeGunState(1);
         }
         m_txtTips.text = _loc1_;
         if(TigerMachineData.getInstance().curRound == 4)
         {
            _loc1_ = "下轮必出张辽头像哦";
         }
         m_txtTips.htmlText = _loc1_;
      }
      
      public function updateWhenProtocal() : void
      {
         if(isPopUp && Boolean(m_loadCompleted))
         {
            if(m_isGunPlaying)
            {
               return;
            }
            m_leaveTimeStr = TigerMachineData.getInstance().leaveTimeStr;
            if(TigerMachineData.getInstance().curRound == 6)
            {
               TimeManage.getInstance().remove(updateWhenTick);
               this.m_txtLeaveTime.visible = false;
               m_mcClock.visible = false;
               m_txtTips.text = "今天的抽奖次数用完了，明天再来吧。";
               m_mcClickMe.visible = false;
               changeGunState(1);
            }
            if(TigerMachineData.getInstance().ifReward)
            {
               m_starUI.hidePresentBox();
            }
         }
      }
      
      public function updateStars() : void
      {
         if(isPopUp && Boolean(m_loadCompleted))
         {
            m_starUI.lightTheStars();
         }
      }
      
      public function updateWhenRoll() : void
      {
         if(isPopUp && Boolean(m_loadCompleted))
         {
            m_avatarUI.updateAvatar();
         }
      }
   }
}

