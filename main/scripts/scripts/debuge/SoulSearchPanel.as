package debuge
{
   import cfg.Global;
   import control.TimeManage;
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import func.explore.ExploreModule;
   import func.rewardBubble.RewardBubbleControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.newGuide.panel.GuideSkillItem;
   import ui.newGuide.panel.GuideSoulSkillAnimation;
   import uiComponent.window.F_window;
   
   public class SoulSearchPanel extends F_window
   {
      
      private var m_soulItem:GuideSoulSkillAnimation;
      
      private var m_mcSearching:MovieClip;
      
      private var m_mcCircle:MovieClip;
      
      private var m_mcCountDown:MovieClip;
      
      private var m_backGround:MovieClip;
      
      private var m_mcBoxOpen:MovieClip;
      
      private var m_mcBox:MovieClip;
      
      private var m_currentSecond:int;
      
      private var m_currentSoulId:int;
      
      private var m_soulAnimationArr:Array;
      
      private var m_result:int;
      
      private var m_rewardArr:Array;
      
      public function SoulSearchPanel(param1:MovieClip = null)
      {
         super(param1);
         m_soulAnimationArr = [];
         m_soulAnimationArr[0] = [];
         m_soulAnimationArr[1] = [];
         m_soulAnimationArr[2] = [];
      }
      
      override protected function initialize() : void
      {
         this.layer = 8;
         this.hasMask = true;
         this.m_barType = 2;
         this.moveable = false;
         super.initialize();
         m_resourceList = ["SoulSearch"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SoulSearch_Map_Mc") as MovieClip;
         m_mcSearching = m_mainView["fla_mcSearching"] as MovieClip;
         m_mcCircle = m_mainView["fla_mcCircle"] as MovieClip;
         m_mcCountDown = m_mainView["fla_mcCountDown"] as MovieClip;
         m_mcBoxOpen = m_mainView["fla_mcBoxOpen"] as MovieClip;
         m_mcBoxOpen.gotoAndStop(1);
         m_mcBox = m_mainView["fla_mcBox"] as MovieClip;
         m_backGround = m_mainView["fla_mcBackGround"] as MovieClip;
         m_backGround.gotoAndStop(int(m_backGround.totalFrames * Math.random()) + 1);
         m_mcCircle.visible = false;
         m_mcCircle.stop();
         super.createChildren();
         initSoulAnimation();
         showSoulRun();
         this.playAll();
      }
      
      private function showSoulRun() : void
      {
         m_soulItem = new GuideSoulSkillAnimation(m_currentSoulId,m_soulAnimationArr[0][0]);
         this.addChild(m_soulItem);
         m_soulItem.x = 0;
         m_soulItem.y = 0;
         m_soulItem.start();
      }
      
      override public function show() : void
      {
         super.show();
         m_result = 0;
         this.changeSoul(m_currentSoulId);
         this.playAll();
      }
      
      override public function hide() : void
      {
         this.stopAll();
         if(this.m_loadCompleted)
         {
            m_backGround.gotoAndStop(int(m_backGround.totalFrames * Math.random()) + 1);
         }
         this.showResultMessage();
         super.hide();
      }
      
      private function showResultMessage() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         switch(m_result - -3)
         {
            case 0:
               _loc2_ = "此番出行流年不利，虽无所获，但也无需过于沮丧，下次再接再厉。";
               break;
            case 1:
               _loc2_ = "若不参照建议谨慎出行，必将一无所获。";
               break;
            case 2:
               _loc2_ = "本次探查的资源不足";
               break;
            case 4:
               _loc2_ = "好厉害，找到了新的线索,快去看看吧！！";
               break;
            default:
               return;
         }
         if(m_result == 1)
         {
            _loc1_ = new PromptMsgCanCallBack(_loc2_,"系统提示",3,ExploreModule.getInstance().openResultPage);
         }
         else
         {
            _loc1_ = new PromptMsgCanCallBack(_loc2_,"系统提示",3);
         }
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private function playAll() : void
      {
         if(this.m_loadCompleted && Boolean(this.isPopUp))
         {
            m_mcSearching.gotoAndPlay(1);
            m_mcCircle.gotoAndPlay(1);
            m_currentSecond = 10;
            this.m_mcCountDown.gotoAndStop(1);
            this.m_mcBox.visible = true;
            this.m_mcBoxOpen.visible = false;
            m_mcBoxOpen.gotoAndStop(1);
            TimeManage.getInstance().add(1000,oneSecond);
            this.playResult(this.m_result);
         }
      }
      
      public function showResult(param1:int, param2:int, param3:Array, param4:String) : void
      {
         m_rewardArr = param3;
         m_result = param1;
         if(!this.m_loadCompleted)
         {
            return;
         }
         this.playResult(param1);
      }
      
      private function playResult(param1:int) : void
      {
         switch(param1 - -4)
         {
            case 0:
               this.m_soulItem.setSkillVec(randomAct(true));
               m_soulItem.start();
               break;
            case 1:
               this.m_soulItem.setSkillVec(randomAct(false));
               m_soulItem.start();
               break;
            case 2:
               this.m_soulItem.setSkillVec(randomAct(false));
               m_soulItem.start();
               break;
            case 3:
               this.hide();
               break;
            case 5:
               this.m_soulItem.setSkillVec(randomAct(true));
               m_soulItem.start();
               break;
            case 6:
               this.m_soulItem.setSkillVec(randomAct(true));
               m_soulItem.start();
               break;
            default:
               this.m_soulItem.setSkillVec(this.m_soulAnimationArr[0][0]);
               this.m_soulItem.start();
         }
      }
      
      private function randomAct(param1:Boolean) : Vector.<GuideSkillItem>
      {
         var _loc2_:Array = null;
         if(param1)
         {
            _loc2_ = this.m_soulAnimationArr[2];
         }
         else
         {
            _loc2_ = this.m_soulAnimationArr[1];
         }
         return _loc2_[int(Math.random() * _loc2_.length)];
      }
      
      private function oneSecond() : void
      {
         m_currentSecond -= 1;
         if(m_currentSecond < 0)
         {
            m_currentSecond = 0;
            this.hide();
         }
         else
         {
            this.m_mcCountDown.gotoAndStop(11 - m_currentSecond);
         }
      }
      
      private function stopAll() : void
      {
         if(this.m_loadCompleted)
         {
            m_mcSearching.gotoAndPlay(1);
            m_mcCircle.gotoAndPlay(1);
            m_currentSecond = 0;
            TimeManage.getInstance().remove(oneSecond);
            this.m_soulItem.end();
         }
      }
      
      public function changeSoul(param1:int) : void
      {
         m_currentSoulId = param1;
         if(this.m_soulItem)
         {
            this.m_soulItem.setSoulId(m_currentSoulId);
         }
      }
      
      public function initSoulAnimation() : void
      {
         var _loc1_:Vector.<GuideSkillItem> = undefined;
         var _loc2_:GuideSkillItem = null;
         _loc1_ = new Vector.<GuideSkillItem>();
         _loc1_.push(new GuideSkillItem(2,1,20000,1,m_mcCircle.x,m_mcCircle.y));
         m_soulAnimationArr[0][0] = _loc1_;
         _loc1_ = new Vector.<GuideSkillItem>();
         _loc1_.push(new GuideSkillItem(2,1,100,1,m_mcCircle.x,m_mcCircle.y));
         _loc1_.push(new GuideSkillItem(3,3,5000,1,300));
         _loc1_.push(new GuideSkillItem(2,1,200,1));
         _loc1_.push(new GuideSkillItem(3,3,5000,1,800));
         _loc1_.push(new GuideSkillItem(2,1,200,1));
         _loc1_.push(new GuideSkillItem(2,1,400,-1));
         _loc1_.push(new GuideSkillItem(2,1,500,1));
         _loc1_.push(new GuideSkillItem(2,1,400,-1));
         _loc1_.push(new GuideSkillItem(3,3,5000,-1,850));
         _loc1_.push(new GuideSkillItem(2,1,400,-1));
         _loc1_.push(new GuideSkillItem(2,1,500,1));
         _loc1_.push(new GuideSkillItem(2,1,400,-1));
         _loc1_.push(new GuideSkillItem(2,11,200,-1));
         _loc1_.push(new GuideSkillItem(2,12,10000,-1));
         m_soulAnimationArr[1][0] = _loc1_;
         _loc1_ = new Vector.<GuideSkillItem>();
         _loc1_.push(new GuideSkillItem(2,1,100,1,m_mcCircle.x,m_mcCircle.y));
         _loc1_.push(new GuideSkillItem(3,3,5000,1,300));
         _loc1_.push(new GuideSkillItem(2,1,200,1));
         _loc1_.push(new GuideSkillItem(3,3,5000,1,800));
         _loc1_.push(new GuideSkillItem(2,1,200,1));
         _loc1_.push(new GuideSkillItem(2,1,400,-1));
         _loc1_.push(new GuideSkillItem(2,1,500,1));
         _loc1_.push(new GuideSkillItem(3,3,5000,-1,100));
         _loc1_.push(new GuideSkillItem(2,1,200,-1));
         _loc1_.push(new GuideSkillItem(2,1,300,1));
         _loc1_.push(new GuideSkillItem(3,3,5000,1,800));
         _loc1_.push(new GuideSkillItem(2,1,200,1));
         _loc1_.push(new GuideSkillItem(2,1,400,-1));
         _loc1_.push(new GuideSkillItem(2,1,500,1));
         _loc1_.push(new GuideSkillItem(3,3,5000,-1,100));
         _loc1_.push(new GuideSkillItem(2,1,200,-1));
         _loc1_.push(new GuideSkillItem(2,1,300,1));
         _loc1_.push(new GuideSkillItem(3,3,5000,1,800));
         _loc1_.push(new GuideSkillItem(2,11,200,-1));
         _loc1_.push(new GuideSkillItem(2,12,10000,-1));
         m_soulAnimationArr[1][1] = _loc1_;
         _loc1_ = new Vector.<GuideSkillItem>();
         _loc1_.push(new GuideSkillItem(2,1,300,1,m_mcCircle.x,m_mcCircle.y));
         _loc1_.push(new GuideSkillItem(2,11,200,1));
         _loc1_.push(new GuideSkillItem(2,12,2000,1));
         _loc1_.push(new GuideSkillItem(2,5,300,1));
         _loc1_.push(new GuideSkillItem(2,1,300,1));
         _loc1_.push(new GuideSkillItem(3,3,5000,1,200));
         _loc1_.push(new GuideSkillItem(2,1,300,1));
         _loc1_.push(new GuideSkillItem(2,1,500,-1));
         _loc1_.push(new GuideSkillItem(2,1,600,1));
         _loc1_.push(new GuideSkillItem(2,1,700,-1));
         _loc1_.push(new GuideSkillItem(3,3,5000,1,900));
         _loc1_.push(new GuideSkillItem(2,1,300,1));
         _loc1_.push(new GuideSkillItem(2,1,500,-1));
         _loc1_.push(new GuideSkillItem(3,3,5000,-1,100));
         _loc1_.push(new GuideSkillItem(3,3,5000,1,1200));
         _loc1_.push(new GuideSkillItem(2,1,10000,1));
         m_soulAnimationArr[1][2] = _loc1_;
         _loc1_ = new Vector.<GuideSkillItem>();
         _loc1_.push(new GuideSkillItem(2,1,100,1,m_mcCircle.x,m_mcCircle.y));
         _loc1_.push(new GuideSkillItem(3,3,5000,1,300));
         _loc1_.push(new GuideSkillItem(2,1,200,1));
         _loc1_.push(new GuideSkillItem(3,3,5000,1,800));
         _loc1_.push(new GuideSkillItem(2,1,200,1));
         _loc1_.push(new GuideSkillItem(2,1,400,-1));
         _loc1_.push(new GuideSkillItem(2,1,600,1));
         _loc1_.push(new GuideSkillItem(2,1,700,-1));
         _loc1_.push(new GuideSkillItem(3,3,5000,-1,650));
         _loc2_ = new GuideSkillItem(2,1,20000,-1);
         _loc2_.setStartCallBack(this.startBox);
         _loc1_.push(_loc2_);
         m_soulAnimationArr[2][0] = _loc1_;
         _loc1_ = new Vector.<GuideSkillItem>();
         _loc1_.push(new GuideSkillItem(2,1,300,1,m_mcCircle.x,m_mcCircle.y));
         _loc1_.push(new GuideSkillItem(2,1,700,-1));
         _loc1_.push(new GuideSkillItem(2,1,600,1));
         _loc1_.push(new GuideSkillItem(3,3,5000,1,300));
         _loc1_.push(new GuideSkillItem(2,1,500,1));
         _loc1_.push(new GuideSkillItem(2,1,700,-1));
         _loc1_.push(new GuideSkillItem(2,1,500,1));
         _loc1_.push(new GuideSkillItem(3,3,5000,1,400));
         _loc1_.push(new GuideSkillItem(2,1,500,1));
         _loc1_.push(new GuideSkillItem(2,1,500,-1));
         _loc1_.push(new GuideSkillItem(2,1,300,1));
         _loc1_.push(new GuideSkillItem(3,3,5000,1,500));
         _loc2_ = new GuideSkillItem(2,1,10000,1);
         _loc2_.setStartCallBack(this.startBox);
         _loc1_.push(_loc2_);
         m_soulAnimationArr[2][1] = _loc1_;
         _loc1_ = new Vector.<GuideSkillItem>();
         _loc1_.push(new GuideSkillItem(2,1,100,1,m_mcCircle.x,m_mcCircle.y));
         _loc1_.push(new GuideSkillItem(3,3,5000,1,300));
         _loc1_.push(new GuideSkillItem(2,1,300,1));
         _loc1_.push(new GuideSkillItem(2,1,300,-1));
         _loc1_.push(new GuideSkillItem(2,1,300,1));
         _loc1_.push(new GuideSkillItem(3,3,5000,1,700));
         _loc1_.push(new GuideSkillItem(2,1,300,1));
         _loc1_.push(new GuideSkillItem(2,1,300,-1));
         _loc1_.push(new GuideSkillItem(2,1,300,1));
         _loc1_.push(new GuideSkillItem(2,1,300,-1));
         _loc1_.push(new GuideSkillItem(3,3,5000,-1,650));
         _loc2_ = new GuideSkillItem(2,1,10000,-1);
         _loc2_.setStartCallBack(this.startBox);
         _loc1_.push(_loc2_);
         m_soulAnimationArr[2][2] = _loc1_;
         _loc1_ = new Vector.<GuideSkillItem>();
         _loc1_.push(new GuideSkillItem(2,1,100,1,m_mcCircle.x,m_mcCircle.y));
         _loc1_.push(new GuideSkillItem(2,11,200,1));
         _loc1_.push(new GuideSkillItem(2,12,3000,1));
         _loc1_.push(new GuideSkillItem(2,5,300,1));
         _loc1_.push(new GuideSkillItem(3,3,5000,1,100));
         _loc1_.push(new GuideSkillItem(2,1,300,1));
         _loc1_.push(new GuideSkillItem(2,1,400,-1));
         _loc1_.push(new GuideSkillItem(2,1,500,1));
         _loc1_.push(new GuideSkillItem(3,3,5000,1,500));
         _loc2_ = new GuideSkillItem(2,1,10000,1);
         _loc2_.setStartCallBack(this.startBox);
         _loc1_.push(_loc2_);
         m_soulAnimationArr[2][3] = _loc1_;
      }
      
      private function startBox() : void
      {
         this.m_mcBox.visible = false;
         this.m_mcBoxOpen.visible = true;
         this.m_mcBoxOpen.gotoAndPlay(1);
         m_mcBoxOpen.addFrameScript(m_mcBoxOpen.totalFrames - 40,onChange);
         m_mcBoxOpen.addFrameScript(m_mcBoxOpen.totalFrames - 1,onStop);
      }
      
      private function onChange() : void
      {
         var _loc2_:Point = null;
         var _loc3_:Point = null;
         var _loc1_:String = null;
         switch(this.m_result - -4)
         {
            case 0:
            case 6:
               RewardBubbleControl.getInstance().addBubbleByArr(this.m_rewardArr,this.m_mcBoxOpen.localToGlobal(new Point(48,48)));
               break;
            case 5:
               _loc2_ = this.m_mcBoxOpen.localToGlobal(new Point(48,48));
               _loc3_ = new Point(m_soulItem.playerData.x,m_soulItem.playerData.y - 50);
               _loc1_ = "Explore_Clue";
               RewardBubbleControl.getInstance().addBitmapBubble(_loc1_,1,_loc2_,_loc3_);
         }
      }
      
      private function onStop() : void
      {
         m_mcBoxOpen.stop();
      }
   }
}

