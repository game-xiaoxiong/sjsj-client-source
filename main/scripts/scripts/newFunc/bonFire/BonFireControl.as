package newFunc.bonFire
{
   import Loading.AdvertiseControl;
   import animation.ITween;
   import cfg.Global;
   import cfg.staticCFG;
   import control.TweenControl;
   import control.data.DataActionControl;
   import control.map.MapControl;
   import control.map.MapDecorationControl;
   import control.map.MapGridControl;
   import control.map.astar.FindPathControl;
   import control.player.RolePlayerControl;
   import control.prompt.PromptWindowControl;
   import control.skill.HitTestCampManage;
   import data.ActionData;
   import data.GameData;
   import data.IDisplayData;
   import data.IroleData;
   import data.PlayerData;
   import data.baseData.RolePosData;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.setTimeout;
   import func.mission.MissionModule;
   import net.protocol.logon.Send;
   import render.role.Player;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   
   public class BonFireControl implements ITween
   {
      
      public static var BON_FIRE_AREA_WIDTH:int = 400;
      
      public static var BON_FIRE_AREA_HEIGHT:int = 250;
      
      public static var DANCE_FRAME_TOTAL:int = 10;
      
      public static var REWARD_MAX:int = 8;
      
      private static var m_instance:BonFireControl;
      
      public static var BON_FIRE_POINT:Point = new Point(3120,430);
      
      private static var FIND_POINT:Array = [[3100,520],[3200,520],[3000,520],[3300,520],[3320,420],[3170,285],[3315,315],[2900,345],[2875,440],[2895,520]];
      
      public var isOpen:Boolean = false;
      
      public var isInside:Boolean;
      
      public var rewardCount:int;
      
      public var rewardStatus:int;
      
      public var progress:int;
      
      public var rewardTime:int;
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      private var m_answerPanel:BonFireAnswerPanel;
      
      private var m_questionDic:Dictionary;
      
      public var answerStatus:int;
      
      public var answerScore:int;
      
      public var answerRank:int;
      
      public var answerReward:int;
      
      public var questionStatus:int;
      
      public var statusEndTime:int;
      
      public var questionIndex:int;
      
      public var questionId:int;
      
      public var answerIndex:int;
      
      public var selectAnswerIndex:int;
      
      public var answerFinish:Boolean;
      
      public var needWait:Boolean = true;
      
      private var m_toastPanel:BonFireToastPanel;
      
      public var toastStatus:int;
      
      public var toastProgress:int;
      
      public var myToastValue:int;
      
      public var toastTime:int;
      
      public var toastRewardStatus:int;
      
      public var autoDrink:Boolean;
      
      private var m_deltaTime:int = 0;
      
      private var m_bonFirePanel:BonFirePanel;
      
      public function BonFireControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : BonFireControl
      {
         if(!m_instance)
         {
            m_instance = new BonFireControl();
         }
         return m_instance;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:Dictionary = null;
         var _loc3_:IDisplayData = null;
         var _loc5_:Player = null;
         var _loc4_:Boolean = false;
         m_deltaTime += param1;
         if(this.checkInBonFire())
         {
            if(this.isOpen)
            {
               frameCount = frameCount + 1;
               if(!HitTestCampManage.getCompanionMap(1))
               {
                  return;
               }
               frameTime += 33;
               if(frameTime >= 2000 || !needWait)
               {
                  frameTime = 0;
                  needWait = false;
                  _loc2_ = HitTestCampManage.getCompanionMap(1).content;
                  _loc4_ = false;
                  for each(_loc3_ in _loc2_)
                  {
                     if(_loc3_ is IroleData)
                     {
                        if(_loc3_.id > 0)
                        {
                           _loc5_ = RolePlayerControl.getInstance().getPlayer(_loc3_.id) as Player;
                           if(_loc5_.data.checkInBonFireAction())
                           {
                              _loc4_ = true;
                              if(_loc5_.data.actID == 80)
                              {
                                 if(_loc5_.checkFirstFrame())
                                 {
                                    playBonFireDance(_loc2_);
                                    break;
                                 }
                              }
                           }
                        }
                     }
                  }
                  if(!_loc4_)
                  {
                     playBonFireDance(_loc2_);
                  }
               }
               if(m_deltaTime >= 1000)
               {
                  if(this.m_bonFirePanel)
                  {
                     this.m_bonFirePanel.updateCookDrinkStatus();
                  }
                  if(this.m_toastPanel && this.m_toastPanel.isPopUp)
                  {
                     this.m_toastPanel.refreshTime();
                  }
               }
            }
         }
         if(m_deltaTime >= 1000)
         {
            if(this.m_answerPanel && this.m_answerPanel.isPopUp)
            {
               this.m_answerPanel.refreshTime();
            }
            m_deltaTime = 0;
         }
      }
      
      private function playBonFireDance(param1:Dictionary) : void
      {
         var _loc3_:IDisplayData = null;
         var _loc4_:Player = null;
         var _loc2_:ActionData = null;
         var _loc5_:int = new Date().getTime() / 1000;
         for each(_loc3_ in param1)
         {
            if(_loc3_ is IroleData)
            {
               if(_loc3_.id > 0)
               {
                  _loc4_ = RolePlayerControl.getInstance().getPlayer(_loc3_.id) as Player;
                  if((_loc4_.data.actID == 1 || _loc4_.data.actID == 4) && this.checkPlayerInBonFireArea(_loc4_.data))
                  {
                     _loc2_ = DataActionControl.getInstance().getPlayerActionData("ACT_body",_loc4_.data.classID,_loc4_.data.weaponSuitId,80);
                     if(_loc2_)
                     {
                        _loc4_.data.actID = 80;
                        _loc4_.data.panelDir = 1;
                     }
                     else
                     {
                        _loc4_.data.actID = 1;
                     }
                  }
               }
            }
         }
      }
      
      public function checkInBonFireArea() : Boolean
      {
         var _loc1_:Boolean = false;
         if(checkInBonFire())
         {
            _loc1_ = this.checkPlayerInBonFireArea(GameData.me);
            if(_loc1_ != this.isInside)
            {
               this.isInside = _loc1_;
               MapControl.getInstance().playMusic();
               this.showBonFirePanel();
            }
            this.autoGetDrinkReward();
            return _loc1_;
         }
         return false;
      }
      
      public function showBonFirePanel() : void
      {
         if(!this.m_bonFirePanel)
         {
            this.m_bonFirePanel = new BonFirePanel();
            this.m_bonFirePanel.x = 3090;
            this.m_bonFirePanel.y = 245;
            Global.g_SceneManager.addChildToScene(this.m_bonFirePanel,3);
         }
         this.m_bonFirePanel.visible = this.isInside;
         this.m_bonFirePanel.refreshBtnStatus();
         this.checkShowAnswerRed();
         this.refreshToast();
      }
      
      private function checkPlayerInBonFireArea(param1:PlayerData) : Boolean
      {
         var _loc2_:int = Math.abs(param1.x - BON_FIRE_POINT.x);
         var _loc3_:int = Math.abs(param1.y - BON_FIRE_POINT.y);
         return _loc2_ <= BON_FIRE_AREA_WIDTH && _loc3_ <= BON_FIRE_AREA_HEIGHT;
      }
      
      public function checkPlayBonFireMusic() : Boolean
      {
         checkInBonFireArea();
         return this.isOpen && this.isInside;
      }
      
      public function updateBonFireStatus() : void
      {
         if(!GameData.g_isClassicMode && Boolean(staticCFG.isHideScene()))
         {
            this.checkInBonFireArea();
            if(!this.isOpen)
            {
               this.isInside = false;
               this.resetAction();
               if(this.answerFinish)
               {
                  this.removeBonFirePanel();
               }
               MapControl.getInstance().playMusic();
            }
            else
            {
               BonFireSend.sendBonFireToastData();
            }
            if(this.m_bonFirePanel)
            {
               this.m_bonFirePanel.refreshBtnStatus();
            }
            MapDecorationControl.getInstance().showActivityDecoration(630037,this.isOpen);
         }
      }
      
      public function updateBonFirePanel() : void
      {
         if(this.isOpen && this.m_bonFirePanel)
         {
            this.m_bonFirePanel.updateCookDrinkStatus();
         }
      }
      
      public function removeBonFirePanel() : void
      {
         if(this.m_bonFirePanel)
         {
            if(this.m_bonFirePanel.parent)
            {
               this.m_bonFirePanel.parent.removeChild(this.m_bonFirePanel);
            }
            this.m_bonFirePanel = null;
         }
      }
      
      private function resetAction() : void
      {
         var _loc2_:IDisplayData = null;
         var _loc3_:Player = null;
         var _loc1_:Dictionary = HitTestCampManage.getCompanionMap(1).content;
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ is IroleData)
            {
               if(_loc2_.id > 0)
               {
                  _loc3_ = RolePlayerControl.getInstance().getPlayer(_loc2_.id) as Player;
                  if(_loc3_.data.checkInBonFireAction())
                  {
                     _loc3_.data.actID = 1;
                  }
               }
            }
         }
      }
      
      private function checkInBonFire() : Boolean
      {
         return !GameData.g_isClassicMode && Boolean(staticCFG.isHideScene());
      }
      
      public function updateCookDrinkStatus() : void
      {
         if(this.m_bonFirePanel && this.m_bonFirePanel.parent)
         {
            this.m_bonFirePanel.updateCookDrinkStatus();
            this.m_bonFirePanel.showCookDrinkRed(this.rewardStatus == 1);
            autoGetDrinkReward();
         }
      }
      
      public function autoGetDrinkReward() : void
      {
         if(this.m_bonFirePanel && this.m_bonFirePanel.parent && this.m_bonFirePanel.visible && this.rewardStatus == 1)
         {
            if(rewardCount >= REWARD_MAX)
            {
               return;
            }
            if(!autoDrink && this.isOpen)
            {
               BonFireSend.sendCookDrinkReward();
               this.autoDrink = true;
            }
         }
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propBonfireAskAward");
         m_questionDic = new Dictionary();
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               m_questionDic[int(_loc2_["Id"])] = _loc2_;
            }
         }
      }
      
      public function getQuestionDataById(param1:int) : Object
      {
         if(!m_questionDic)
         {
            initConfig();
         }
         return m_questionDic[param1];
      }
      
      public function openAnswerPanel() : void
      {
         if(!this.m_answerPanel)
         {
            this.m_answerPanel = new BonFireAnswerPanel();
         }
         this.m_answerPanel.show();
         BonFireSend.sendBonFireAnswerData();
      }
      
      public function updateAswerPanel() : void
      {
         if(this.m_answerPanel && this.m_answerPanel.isPopUp)
         {
            this.m_answerPanel.update();
         }
      }
      
      public function refreshSelectAnswer() : void
      {
         if(this.m_answerPanel && this.m_answerPanel.isPopUp)
         {
            this.m_answerPanel.refreshSelectAnswer();
         }
      }
      
      public function openAnswerSuccess() : void
      {
         if(this.m_bonFirePanel && this.m_bonFirePanel.visible)
         {
            this.m_bonFirePanel.doAnswer();
         }
      }
      
      public function checkShowAnswerRed() : void
      {
         if(this.checkInBonFire() && this.m_bonFirePanel)
         {
            if(!this.m_answerPanel || !this.m_answerPanel.isPopUp)
            {
               this.m_bonFirePanel.showAnswerRed(!this.answerFinish);
            }
         }
      }
      
      public function openToastPanel() : void
      {
         if(!this.m_toastPanel)
         {
            this.m_toastPanel = new BonFireToastPanel();
         }
         this.m_toastPanel.show();
         BonFireSend.sendBonFireToastData();
      }
      
      public function refreshToast() : void
      {
         if(this.isOpen)
         {
            if(this.m_toastPanel && this.m_toastPanel.isPopUp)
            {
               this.m_toastPanel.update();
            }
            if(this.m_bonFirePanel)
            {
               if(this.toastStatus == 1)
               {
                  this.m_bonFirePanel.showGoldRed(this.myToastValue == 0);
               }
               else if(this.toastStatus == 2)
               {
                  this.m_bonFirePanel.showGoldRed(this.toastRewardStatus == 1 && this.myToastValue > 0);
               }
               else
               {
                  this.m_bonFirePanel.showGoldRed();
               }
               this.m_bonFirePanel.showBox(this.toastRewardStatus >= 1);
            }
         }
      }
      
      private function okCallBack() : void
      {
         trace("okCallBackokCallBack");
         Send.sendSaveSceneMode(1);
         setTimeout(function():void
         {
            AdvertiseControl.returnLogin();
         },2000);
      }
      
      public function goToBonFire() : void
      {
         var _loc9_:String = null;
         var _loc4_:PromptMsgCanCallBack = null;
         var _loc3_:RolePosData = null;
         var _loc5_:Array = null;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         if(GameData.g_isClassicMode)
         {
            _loc9_ = "参加煮酒答题活动需要切换到新桃源村，是否马上切换并重新登录?";
            _loc4_ = new PromptMsgCanCallBack(_loc9_,"系统提示",1,okCallBack);
            PromptWindowControl.getInstance().prompt(_loc4_);
         }
         else if(staticCFG.isHideScene())
         {
            if(!this.checkInBonFireArea())
            {
               _loc3_ = new RolePosData();
               _loc5_ = FIND_POINT[int(Math.random() * 10)];
               _loc2_ = _loc5_[0] + int(Math.random() * 20);
               _loc1_ = _loc5_[1] + int(Math.random() * 20);
               _loc10_ = MapGridControl.getInstance().mapGridW;
               _loc11_ = MapGridControl.getInstance().mapGridH;
               _loc7_ = _loc2_ / _loc10_;
               _loc8_ = _loc1_ / _loc11_;
               _loc6_ = MapGridControl.getInstance().getCellValue(_loc7_,_loc8_);
               if(_loc6_ == 1)
               {
                  _loc2_ = int(_loc5_[0]);
                  _loc1_ = int(_loc5_[1]);
               }
               _loc3_.x = _loc2_;
               _loc3_.y = _loc1_;
               GameData.me.desPos = _loc3_;
               GameData.me.findPath = FindPathControl.getInstance().findPath(_loc3_.x,_loc3_.y);
               TopButtonControl.getInstance().onButtonHide(null);
               MissionModule.getInstance().hideMissionListPanel();
            }
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("返回到新桃源村才能参加该活动");
         }
      }
   }
}

