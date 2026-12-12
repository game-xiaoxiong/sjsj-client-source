package func.changesoul
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.KeyControl;
   import control.pass.PassControl;
   import control.pass.normalPass.NormalPassData;
   import control.room.RoomControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.hunterSoul.HunterData;
   import data.hunterSoul.HunterDataModel;
   import data.passData.PassData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.GameEvent;
   import func.PKRace.PKRaceControl;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportChiBiData;
   import net.protocol.soul.Send;
   import newFunc.fairRace.FairRaceControl;
   import newFunc.thousandTower.ThousandTowerControl;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   
   public class ChangeSoulControl
   {
      
      private static var m_instance:ChangeSoulControl;
      
      public var m_changesoul:ChangeSoulPanel;
      
      public var m_chiBiSoul:ChiBiSoulPanel;
      
      public var isQuicklyOpen:Boolean = false;
      
      public var isQuicklyClose:Boolean = false;
      
      private var m_prepareNum:int;
      
      private var m_prepareArr:Array;
      
      private var m_prepareChosen:int;
      
      private var m_curSlotId:int;
      
      public function ChangeSoulControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : ChangeSoulControl
      {
         if(!m_instance)
         {
            m_instance = new ChangeSoulControl();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         m_prepareArr = [];
         m_changesoul = new ChangeSoulPanel();
         m_changesoul.y = 457;
         m_chiBiSoul = new ChiBiSoulPanel();
         m_chiBiSoul.y = 457;
      }
      
      public function onKeyDown(param1:int) : void
      {
         if(staticCFG.guideStopKey)
         {
            return;
         }
         if(staticCFG.otherStopKey)
         {
            return;
         }
         switch(param1)
         {
            case 55:
               m_prepareChosen = 1;
               break;
            case 56:
               m_prepareChosen = 2;
               break;
            case 57:
               m_prepareChosen = 3;
               break;
            case 48:
               m_prepareChosen = 4;
               break;
            case 9:
               if(isQuicklyOpen)
               {
                  if(isQuicklyClose)
                  {
                     SoulSkillControl.getInstance().closePanel();
                  }
                  else
                  {
                     SoulSkillControl.getInstance().switchTab(1);
                     SoulSkillControl.getInstance().isBanEnhancePanel(true);
                     SoulSkillControl.getInstance().openPanel();
                     isQuicklyClose = !isQuicklyClose;
                  }
               }
            default:
               return;
         }
         tryChangeSoul(m_prepareChosen);
      }
      
      public function tryChangeSoul(param1:int) : void
      {
         var _loc4_:AdventureData = null;
         var _loc5_:int = 0;
         m_prepareChosen = param1;
         m_curSlotId = GameData.me.slotID;
         if(PassControl.getInstance().isSuccess)
         {
            PromptControl.getInstance().autoDestroyText("已经通关，无需切换武魂");
            return;
         }
         if(m_prepareChosen == m_curSlotId)
         {
            PromptControl.getInstance().autoDestroyText("所选武魂已出战");
            return;
         }
         if(m_prepareArr[m_prepareChosen] == 0)
         {
            PromptControl.getInstance().autoDestroyText("所选武魂槽没有武魂");
            return;
         }
         if(!m_changesoul.isCooledDown(m_prepareChosen))
         {
            PromptControl.getInstance().autoDestroyText("所选武魂正在冷却");
            return;
         }
         var _loc7_:SoulSlotData = SoulModel.getInstance().getSoul(m_prepareChosen);
         if(RoomControl.getInstance().isInRoom)
         {
            _loc4_ = AdventureModel.getInstance().getDataById(RoomControl.getInstance().stateData.roomType);
            if(_loc7_ && _loc4_)
            {
               if(_loc7_.ball.soulBallLv < _loc4_.minLevel)
               {
                  PromptControl.getInstance().autoDestroyText("你的武魂到达" + _loc4_.minLevel + "级后方能出战");
                  return;
               }
               if(_loc7_.ball.soulBallLv > _loc4_.maxLevel)
               {
                  PromptControl.getInstance().autoDestroyText("你的出战武魂不能超过" + _loc4_.maxLevel + "级");
                  return;
               }
            }
         }
         var _loc2_:PassData = PassControl.getInstance().cachePassData;
         if(_loc2_.lvS > 0)
         {
            if(_loc7_ && _loc7_.ball.soulBallLv < _loc2_.lvS)
            {
               if(staticCFG.currentFightArea == 9)
               {
                  PromptControl.getInstance().autoDestroyText("兵贵神速中武魂到达" + _loc2_.lvS + "才能出战");
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("你的武魂到达" + _loc2_.lvS + "后方能出战");
               }
               return;
            }
         }
         Send.sendChangeSoulInMultiSoulScene(m_prepareChosen);
         var _loc6_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc3_:AdventureData = AdventureModel.getInstance().getDataById(RoomControl.getInstance().stateData.roomType);
         _loc5_ = 1;
         while(_loc5_ <= 4)
         {
            if(m_prepareArr[_loc5_] != 0)
            {
               if(_loc3_ && _loc3_.ilimitBeast == 1 || ThousandTowerControl.getInstance().checkThousandTowerIsPop())
               {
                  m_changesoul.setFinishTime(_loc5_,_loc6_ + 1);
               }
               else
               {
                  m_changesoul.setFinishTime(_loc5_,_loc6_ + 5);
               }
            }
            else
            {
               m_changesoul.setFinishTime(_loc5_,0);
            }
            _loc5_++;
         }
      }
      
      public function resetSoul() : void
      {
         var _loc2_:SportChiBiData = null;
         var _loc8_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:String = null;
         var _loc6_:Boolean = false;
         var _loc7_:PropBaseData = null;
         var _loc9_:SoulSlotData = null;
         var _loc3_:int = 0;
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
         if(SportGameThirdControl.getInstance().dataChiBi.checkIsChiBi(PassControl.getInstance().cachePassData))
         {
            _loc2_ = SportGameThirdControl.getInstance().dataChiBi;
            _loc8_ = [];
            _loc4_ = _loc2_.curSoulIndex - 1;
            while(_loc4_ < _loc2_.fightSoulList.length)
            {
               _loc8_.push({
                  "content":_loc2_.fightSoulList[_loc4_],
                  "dead":0
               });
               _loc4_++;
            }
            _loc5_ = 0;
            while(_loc5_ < _loc2_.curSoulIndex - 1)
            {
               _loc8_.push({
                  "content":_loc2_.fightSoulList[_loc5_],
                  "dead":1
               });
               _loc5_++;
            }
            m_chiBiSoul.setEnable(true);
            _loc3_ = 1;
            while(_loc3_ <= 4)
            {
               _loc1_ = "";
               _loc6_ = false;
               if(_loc8_[_loc3_ - 1] != null)
               {
                  _loc1_ = _loc8_[_loc3_ - 1]["content"];
                  _loc6_ = _loc8_[_loc3_ - 1]["dead"] == 1;
               }
               _loc7_ = GameData.g_goodsList.getItem(_loc1_);
               if(_loc7_)
               {
                  m_chiBiSoul.setSoul(_loc3_,_loc7_.icon,_loc6_);
               }
               else
               {
                  m_chiBiSoul.setSoul(_loc3_,"");
               }
               _loc3_++;
            }
            return;
         }
         m_chiBiSoul.setEnable(false);
         if(this.checkCanChangeSoul())
         {
            KeyControl.addKeyDownListener(onKeyDown);
            m_changesoul.setEnable(true);
         }
         else
         {
            m_changesoul.setEnable(false);
         }
         if(RoomControl.getInstance().checkInWheelRoom())
         {
            PKRaceControl.getInstance().showWarSoulPanel(true);
         }
         else
         {
            PKRaceControl.getInstance().showWarSoulPanel(false);
            if(RoomControl.getInstance().checkInRoomType(53))
            {
               FairRaceControl.getInstance().showFairRaceSoulPanel(true);
            }
            else
            {
               FairRaceControl.getInstance().showFairRaceSoulPanel(false);
            }
         }
         m_curSlotId = GameData.me.slotID;
         m_changesoul.chooseSoulAsCurrent(m_curSlotId);
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            m_changesoul.setFinishTime(_loc3_,0);
            _loc9_ = SoulModel.getInstance().getSoul(_loc3_);
            if(_loc9_ == null || _loc9_.ball == null)
            {
               m_prepareArr[_loc3_] = 0;
               m_changesoul.setSoul(_loc3_,"");
            }
            else
            {
               m_prepareArr[_loc3_] = _loc3_;
               m_changesoul.setSoul(_loc3_,_loc9_.ball.icon);
            }
            _loc3_++;
         }
      }
      
      private function checkCanChangeSoul() : Boolean
      {
         var _loc1_:HunterData = null;
         if(PassControl.getInstance().cachePassData.id == 800000)
         {
            trace("mapId:",staticCFG.g_mapID);
            _loc1_ = HunterDataModel.getInstance().getHunterDataBySceneId(staticCFG.g_mapID) as HunterData;
            if(_loc1_ && _loc1_.canChangeSoul)
            {
               return true;
            }
         }
         else
         {
            if(PassControl.getInstance().cachePassData.id == 181432 && NormalPassData.memberCount > 1)
            {
               return false;
            }
            if(PassControl.getInstance().cachePassData.CanExchangeSoul == 1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function onSwitchMap(param1:GameEvent) : void
      {
         if(staticCFG.currentFightArea == 0)
         {
            Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
            this.m_changesoul.setEnable(false);
            KeyControl.removeKeyDownListener(onKeyDown);
         }
      }
      
      public function updateCoolDown(param1:int, param2:int) : void
      {
         m_changesoul.setFinishLeftTime(m_curSlotId,param2,param2);
      }
      
      public function updateSlotStatus(param1:int, param2:int, param3:int, param4:int = 0) : void
      {
         if(SportGameThirdControl.getInstance().dataChiBi.checkIsChiBi(PassControl.getInstance().cachePassData))
         {
            m_chiBiSoul.updateHpBar(1,param3);
         }
         else
         {
            m_changesoul.updateHpBar(param1,param3);
            m_changesoul.setFinishLeftTime(param1,param2,param4);
         }
      }
      
      public function updateCurSlot() : void
      {
         m_changesoul.chooseSoulAsCurrent(GameData.me.slotID,m_curSlotId);
      }
      
      public function destroy() : void
      {
         KeyControl.removeKeyDownListener(onKeyDown);
      }
   }
}

