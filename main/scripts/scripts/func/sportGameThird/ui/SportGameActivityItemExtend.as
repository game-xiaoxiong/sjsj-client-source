package func.sportGameThird.ui
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.conquer.ConquerControl;
   import control.map.MapControl;
   import control.practiceTower.PracticeTowerControl;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import data.Adventure.AdventureModel;
   import data.ButtonLogCfg;
   import data.GameData;
   import event.LocalEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.BeastRace.BeastRaceControl;
   import func.PKRace.PKRaceControl;
   import func.barracks.godCamp.GodCampControl;
   import func.chuoPaoPao.ChuoPaoPaoControl;
   import func.dragonBoat.typingGame.DragonBoatController;
   import func.driveYearBeast.DriveYearBeastControl;
   import func.expedTreeman.ExpedTreemanControl;
   import func.fishGame.FishGameControl;
   import func.fishinginsongjiang.FishingInSongJiangControll;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportGameActivityConfigData;
   import func.sportGameThird.data.SportGameActivityConfigDataItem;
   import func.sportGameThird.protocal.SportSend;
   import newFunc.bonFire.BonFireControl;
   import newFunc.fairRace.FairRaceControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonSubUI;
   import ui.movetostop.MoveToStopControll;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.DateManage;
   import wx.core.UIComponent;
   
   public class SportGameActivityItemExtend extends CommonSubUI
   {
      
      private var m_txtNotice:F_label;
      
      private var m_txtRule:F_label;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_btnAttend:SimpleButton;
      
      private var m_iShowIdx:int;
      
      public function SportGameActivityItemExtend(param1:DisplayObjectContainer, param2:UIComponent, param3:int, param4:int)
      {
         m_iShowIdx = param4;
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_txtNotice = new F_label(m_content["fla_txtNotice"]);
         m_txtRule = new F_label(m_content["fla_txtRule"]);
         m_btnAttend = m_content["fla_btnAttend"];
         m_gridVec = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_gridVec.push(new F_absGrid(_loc1_,m_content["fla_grid" + _loc1_]));
            _loc1_++;
         }
         m_btnAttend.addEventListener("click",onMouseClick);
         m_txtNotice.text = m_uiIndex.toString();
      }
      
      private function goToRace() : Boolean
      {
         var _loc2_:Date = DateManage.getInstance().getTime();
         var _loc1_:int = _loc2_.dayUTC;
         switch(_loc1_)
         {
            case 0:
            case 1:
            case 3:
            case 5:
               if(FairRaceControl.getInstance().checkOpenTime())
               {
                  FairRaceControl.getInstance().openPanel();
                  break;
               }
               PromptControl.getInstance().autoDestroyText("还未到活动开启时间");
               return undefined;
            case 2:
            case 4:
            case 6:
               if(BeastRaceControl.getInstance().checkOpenTime())
               {
                  BeastRaceControl.getInstance().openBeastRacePanel();
                  break;
               }
               PromptControl.getInstance().autoDestroyText("还未到活动开启时间");
               return undefined;
         }
         return false;
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         var _loc4_:SportGameActivityConfigDataItem = null;
         switch(m_iShowIdx)
         {
            case 1:
               goToRace();
               break;
            case 2:
               PracticeTowerControl.getInstance().onOpenSpeed();
               break;
            case 4:
               SportGameThirdControl.getInstance().openChiBiPanel();
               break;
            case 6:
               PracticeTowerControl.getInstance().onOpenJianzhong();
               break;
            case 9:
               PracticeTowerControl.getInstance().openPrepareFight();
               break;
            case 26:
               MoveToStopControll.instance.onOpenMoveToStopPanle();
               break;
            case 29:
               DragonBoatController.instance.onOpenStartPanel();
               break;
            case 31:
               ExpedTreemanControl.getInatance().openPanelMainView();
               break;
            case 32:
               PKRaceControl.getInstance().openPKRacePanel();
               break;
            case 33:
               FishGameControl.getInstance().openFishGamePanel();
               break;
            case 133:
               ChuoPaoPaoControl.getInstance().openStartPanel();
               break;
            case 220:
               if(AdventureModel.getInstance().checkAdventureOpenStatus(200401))
               {
                  if(AdventureModel.getInstance().checkAdventureOpenStatus(181232) && Boolean(AdventureModel.getInstance().checkAdventureOpenStatus(181222)) && DriveYearBeastControl.getInstance().m_isPlay)
                  {
                     AdventureMapContorl.getInstance().openToPass(200411);
                  }
                  else
                  {
                     PromptControl.getInstance().autoDestroyText("请通关过活动副本【异族军营】【兵器库】且至少在烽火潜行中完成一次森林采集");
                  }
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("通关活动烽火潜行【北境狼烟】后解锁");
               }
               break;
            case 219:
               if(AdventureModel.getInstance().checkAdventureOpenStatus(200401))
               {
                  AdventureMapContorl.getInstance().openToPass(181232);
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("通关活动烽火潜行【北境狼烟】后解锁");
               }
               break;
            case 218:
               if(AdventureModel.getInstance().checkAdventureOpenStatus(200401))
               {
                  AdventureMapContorl.getInstance().openToPass(181222);
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("通关活动烽火潜行【北境狼烟】后解锁");
               }
               break;
            case 37:
               ConquerControl.getInstance().openPanel(false,true,3);
               break;
            case 60:
               if(RoomControl.getInstance().open1V1Room())
               {
                  Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.PK]));
               }
               break;
            case 61:
               BeastRaceControl.getInstance().openBeastRacePanel();
               break;
            case 89:
               if(MapControl.getInstance().redPacketStatus == 0)
               {
                  PromptControl.getInstance().autoDestroyText("还未到活动开启时间");
                  return;
               }
               if(GameData.g_isClassicMode)
               {
                  _loc3_ = "参加活动需要切换到新桃源村，是否马上切换并重新登录?";
                  _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",1,okCallBack);
                  PromptWindowControl.getInstance().prompt(_loc2_);
               }
               else if(!staticCFG.isHideScene())
               {
                  PromptControl.getInstance().autoDestroyText("返回到新桃源村才能参加该活动");
               }
               break;
            case 90:
               break;
            case 119:
               FishingInSongJiangControll.instance.showFishingPanel();
               break;
            case 120:
               SportSend.request_chest_pass_enter();
               break;
            default:
               if(m_iShowIdx >= 105 && m_iShowIdx <= 107)
               {
                  if(!GodCampControl.getInstance().checkSomeOneIsInCamp(GameData.me.id))
                  {
                     PromptControl.getInstance().autoDestroyText("需加入神军营才能参与活动");
                     return;
                  }
               }
               _loc4_ = SportGameActivityConfigData.getInstance().getItem(m_iShowIdx);
               if(_loc4_ && _loc4_.adventure)
               {
                  AdventureMapContorl.getInstance().openToPass(_loc4_.adventure);
               }
               else
               {
                  BonFireControl.getInstance().goToBonFire();
               }
         }
         m_parentPanel.hide();
      }
      
      override public function abs_update() : void
      {
         var _loc1_:int = 0;
         super.abs_update();
         var _loc2_:SportGameActivityConfigDataItem = SportGameActivityConfigData.getInstance().getItem(m_iShowIdx);
         if(_loc2_)
         {
            m_content.visible = true;
            m_txtNotice.text = _loc2_.notice;
            m_txtRule.text = _loc2_.rule;
            _loc1_ = 0;
            while(_loc1_ < m_gridVec.length)
            {
               if(_loc1_ < _loc2_.propRewardVec.length)
               {
                  m_gridVec[_loc1_].addOrUpdateIcon(_loc2_.propRewardVec[_loc1_]);
               }
               _loc1_++;
            }
         }
         else
         {
            m_content.visible = false;
         }
      }
   }
}

