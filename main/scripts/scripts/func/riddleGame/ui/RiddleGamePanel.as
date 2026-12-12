package func.riddleGame.ui
{
   import cfg.Global;
   import control.KeyControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import func.riddleGame.RiddleGameControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonMouseZoom;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import utils.easing.TweenUtil;
   
   public class RiddleGamePanel extends CommonWindow
   {
      
      private static const HORIZONTAL:int = 1;
      
      private static const VERTICAL:int = 2;
      
      private var m_fishNumArr:Array = [1,3,3];
      
      private var m_boat:MovieClip;
      
      private var m_secretBoat:RiddleBoatUI;
      
      private var m_mouseCursor:MovieClip;
      
      private var m_powerProgressBar:MovieClip;
      
      private var m_sharkPanel:MovieClip;
      
      private var m_farUI:RiddleFarUI;
      
      private var m_storeDir:int = 1;
      
      private var m_stepOffsetX:int;
      
      private var m_stepOffsetY:int;
      
      private var m_isUp:Boolean = false;
      
      private var m_isDown:Boolean = false;
      
      private var m_isLeft:Boolean = false;
      
      private var m_isRight:Boolean = false;
      
      private var m_isSpace:Boolean = false;
      
      private var m_powerProgress:MovieClip;
      
      private var m_keyEnable:Boolean = true;
      
      private var m_qjTime:int = 0;
      
      private var m_isCanShoot:Boolean = false;
      
      public function RiddleGamePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         createFishes();
         m_boat = m_mainView["fla_mcMainBoat"]["fla_mcBoat"];
         m_boat.gotoAndStop(GameData.me.sex + 1);
         m_boat = m_mainView["fla_mcMainBoat"];
         m_powerProgressBar = m_boat["fla_mcProgress"]["fla_mcProgress"];
         m_powerProgress = m_boat["fla_mcProgress"];
         m_powerProgress.visible = false;
         m_mouseCursor = Global.g_ResourcesManager.getResForDisObj("Riddle_Tooth_Mc") as MovieClip;
         m_secretBoat = new RiddleBoatUI(m_mainView["fla_mcSecretBoat"]);
         pushMovingObject(m_secretBoat.content);
         m_sharkPanel = Global.g_ResourcesManager.getResForDisObj("Riddle_Eaten_Mc") as MovieClip;
         m_sharkPanel.gotoAndStop(1);
         new RiddleSharkPanel(m_sharkPanel);
         m_farUI = new RiddleFarUI(m_mainView["fla_mcFar"]);
         pushMovingObject(m_mouseCursor);
         pushMovingObject(m_boat);
      }
      
      private function addInit() : void
      {
         KeyControl.addKeyDownListener(onBoatKeyDown);
         KeyControl.addKeyUpListener(onBoatKeyUp);
         m_farUI.startRandAdd();
         Global.g_Stage.addEventListener("enterFrame",onBoatEnterFrame);
      }
      
      private function onBoatEnterFrame(param1:Event) : void
      {
         if(m_isUp)
         {
            moveBoat(2,-1);
         }
         if(m_isDown)
         {
            moveBoat(2,1);
         }
         if(m_isLeft)
         {
            moveBoat(1,-1);
         }
         if(m_isRight)
         {
            moveBoat(1,1);
         }
         if(m_isSpace)
         {
            m_stepOffsetX += 10 * m_storeDir;
            m_stepOffsetY += 10 * m_storeDir;
            if(m_stepOffsetX >= 300 || m_stepOffsetX <= 0)
            {
               m_storeDir *= -1;
            }
            m_powerProgressBar.x = -110 + m_stepOffsetX / 300 * 110;
         }
      }
      
      private function onBoatKeyUp(param1:int) : void
      {
         switch(param1 - 32)
         {
            case 0:
               if(m_isCanShoot == false)
               {
                  return;
               }
               m_isSpace = false;
               onTimeShoot(m_stepOffsetX,m_stepOffsetY);
               m_stepOffsetX = 0;
               m_stepOffsetY = 0;
               m_storeDir = 1;
               break;
            case 5:
               m_isLeft = false;
               break;
            case 6:
               m_isUp = false;
               break;
            case 7:
               m_isRight = false;
               break;
            case 8:
               m_isDown = false;
         }
      }
      
      private function onBoatKeyDown(param1:int) : void
      {
         switch(param1 - 32)
         {
            case 0:
               if(m_isCanShoot == false)
               {
                  return;
               }
               m_isSpace = true;
               m_powerProgress.visible = true;
               break;
            case 5:
               m_isLeft = true;
               break;
            case 6:
               m_isUp = true;
               break;
            case 7:
               m_isRight = true;
               break;
            case 8:
               m_isDown = true;
         }
      }
      
      private function onKeyMoveBoat() : void
      {
      }
      
      private function moveBoat(param1:int, param2:int) : void
      {
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         if(m_keyEnable == false)
         {
            return;
         }
         var _loc4_:int = param2 * 2;
         switch(param1 - 1)
         {
            case 0:
               _loc5_ = m_boat.x + _loc4_;
               if(_loc5_ < 822 || _loc5_ > 882)
               {
                  if(_loc5_ < 822)
                  {
                     m_qjTime = m_qjTime + 1;
                     switch(m_qjTime - 1)
                     {
                        case 0:
                           PromptControl.getInstance().autoDestroyText("一股神秘的力量阻止你继续向前");
                           break;
                        case 1:
                           PromptControl.getInstance().autoDestroyText("请不要再做无谓的尝试");
                           break;
                        case 2:
                           PromptControl.getInstance().autoDestroyText("\"怎么办，怎样才能靠近那艘船\"");
                           break;
                        case 3:
                           PromptControl.getInstance().autoDestroyText("\"咦？我貌似还有很多吃剩的元宵...\"");
                           break;
                        case 4:
                           m_isCanShoot = true;
                           _loc6_ = "\"让元宵飞一会儿！\"";
                           _loc3_ = new PromptMsgCanCallBack(_loc6_,"浪费食物可耻",3);
                           _loc3_.yesLabel = "确认";
                           _loc3_.tipContent = "按[空格键]发射元宵";
                           PromptWindowControl.getInstance().prompt(_loc3_);
                           break;
                        default:
                           PromptControl.getInstance().autoDestroyText("提示：按[空格键]发射");
                     }
                     m_keyEnable = false;
                     TweenUtil.tweenTo(m_boat,0.3,{
                        "x":m_boat.x + 20,
                        "onComplete":onAutoMoveEnd
                     });
                  }
                  break;
               }
               m_boat.x += _loc4_;
               break;
            case 1:
               _loc7_ = m_boat.y + _loc4_;
               if(!(_loc7_ < 181 || _loc7_ > 451))
               {
                  m_boat.y += _loc4_;
               }
         }
      }
      
      private function onAutoMoveEnd(param1:*) : void
      {
         m_keyEnable = true;
      }
      
      public function addFish(param1:int) : void
      {
         var _loc2_:RiddleFish = null;
         _loc2_ = RiddleFishFactory.createInstance(param1,m_mainView);
         if(param1 == 3)
         {
            _loc2_.addFish(265,304);
         }
         else
         {
            _loc2_.addFish(-20,264);
         }
         _loc2_.startWalk();
      }
      
      private function createFishes() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:RiddleFish = null;
         _loc2_ = 0;
         while(_loc2_ < m_fishNumArr.length)
         {
            _loc3_ = int(m_fishNumArr[_loc2_]);
            while(_loc3_ > 0)
            {
               _loc3_--;
               _loc1_ = RiddleFishFactory.createInstance(_loc2_,m_mainView);
               _loc1_.addFish(-20,264);
               _loc1_.startWalk();
               pushMovingObject(_loc1_.content);
            }
            _loc2_++;
         }
         RiddleGameControl.getInstance().startSortFishSprite(m_mainView);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "Riddle";
         mainViewClass = "Riddle_MainView_Mc";
         exclusiveType = 1;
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
         addInit();
      }
      
      private function onTimeShoot(param1:int, param2:int) : void
      {
         m_powerProgress.visible = false;
         var _loc3_:RiceBullet = new RiceBullet(m_mainView);
         _loc3_.addBullet(m_boat.x,m_boat.y + 70,param1,param2);
         RiddleGameControl.getInstance().addBulletToArr(_loc3_);
      }
      
      public function turnOnTooth() : void
      {
         var _loc1_:CommonMouseZoom = new CommonMouseZoom(m_mainView,m_mouseCursor);
      }
      
      public function killAllFish() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Array = RiddleGameControl.getInstance().getFishArr();
         _loc1_ = 0;
         while(_loc1_ < _loc2_.length)
         {
            if(_loc2_[_loc1_] is RiddleFish)
            {
               (_loc2_[_loc1_] as RiddleFish).killFish();
            }
            _loc1_++;
         }
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
      }
      
      override public function hide() : void
      {
         super.hide();
         removeInit();
      }
      
      private function removeInit() : void
      {
         KeyControl.removeKeyDownListener(onBoatKeyDown);
         KeyControl.removeKeyUpListener(onBoatKeyUp);
         m_farUI.stopRandAdd();
         Global.g_Stage.removeEventListener("enterFrame",onBoatEnterFrame);
      }
      
      public function showSharkPanel(param1:int, param2:int) : void
      {
         PromptControl.getInstance().debugText(param1 + "," + param2);
         killAllFish();
         m_sharkPanel.x = param1 - 508 - 100;
         m_sharkPanel.y = param2 + 130 - 73;
         m_mainView.addChild(m_sharkPanel);
         m_sharkPanel.gotoAndPlay(1);
         m_sharkPanel.alpha = 1;
      }
      
      public function walkShip() : void
      {
         m_secretBoat.startWalk();
      }
   }
}

