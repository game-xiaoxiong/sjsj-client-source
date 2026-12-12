package net.protocol.soul
{
   import cfg.Global;
   import control.AchieveRewardControl;
   import control.DelayManage;
   import control.QuickKeyControl;
   import control.TimeManage;
   import control.data.DataSkillControl;
   import control.data.DataSoulControl;
   import control.gp.GPControl;
   import control.player.ActionControl;
   import control.player.me.SkillMeActControl;
   import control.skill.SkillActControl;
   import data.GameData;
   import data.PlayerData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.skill.SkillData;
   import data.soul.SoulAbilityExtend;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.events.Event;
   import flash.utils.ByteArray;
   import func.BeastRace.BeastRaceControl;
   import func.PKRace.PKRaceControl;
   import func.changesoul.ChangeSoulControl;
   import func.chuochuowo.changeAbility.ChangeAbilityModule;
   import func.horseactivity.HorseController;
   import func.soulSkin.SoulSkinModule;
   import func.specialReward.SpecialRewardControl;
   import func.traveler.TravelerControll;
   import net.Gateway;
   import net.protocol.goods.Send;
   import newFunc.thousandTower.ThousandTowerControl;
   import signal.NetData;
   import signal.SignalManager;
   import ui.adventure.AdventureMapContorl;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   import ui.room.PKKing.PKKingControl;
   import ui.sceneMovie.SoulSwitchMovie;
   import ui.shortcut.ShortcutControl;
   import ui.soul.SoulControl;
   import ui.soul.SoulForceUnleashedControl;
   import ui.soul.soulForce.RollAbilityControl;
   import ui.soul.soulForce.RollAbilityPanel;
   import ui.soul.soulInfo.weaponSoul.SoulTreasureControl;
   import ui.soul.soulInfo.weaponSoul.soulTreasure.SoulTreasureSearchData;
   import ui.topButton.TopButtonControl;
   import ui.uiEffect.UIEffectManage;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "net.protocol.soul.CallbackReceiver";
      
      private static const SOUL_QUALITY:Array = ["未知","一般","良","优+","极","金"];
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5632,receiveCurSoul);
         Gateway.register(5634,receiveSoulList);
         Gateway.register(5636,onActivateSoul);
         Gateway.register(5638,onSwitchSoul);
         Gateway.register(5641,onUpdateSkill);
         Gateway.register(5739,onSkillLevelDown);
         Gateway.register(5645,onSoulFeed);
         Gateway.register(5647,onUpdateSoulball);
         Gateway.register(5649,onLockSwitchSoul);
         Gateway.register(5652,onSwitchSoulLocked);
         Gateway.register(5654,onLockEquipSoulball);
         Gateway.register(5657,onSetCurSoulFailed);
         Gateway.register(5659,onSealSoulBall);
         NetData.register(5661,onSoulUpInt);
         Gateway.register(5670,onCanExtendAbility);
         Gateway.register(5666,onExtendAbility);
         Gateway.register(5672,onRollSoulForce);
         Gateway.register(5668,onRollResult);
         Gateway.register(5678,onChooseAbility);
         Gateway.register(5676,onCloseRollSoulForce);
         Gateway.register(5674,onClearAbilityOffline);
         Gateway.register(1053,onAddSoulForceExp);
         Gateway.register(5640,onSwitchSoulInMultisoulScene);
         Gateway.register(5680,onSoulExchange);
         Gateway.register(5717,onWeaponSoulLevelUp);
         Gateway.register(5719,onInscriptionAddHole);
         Gateway.register(5721,onInscriptionOpen);
         Gateway.register(1842,onGetSoulTreasureData);
         Gateway.register(1844,onSoulTreasureSearchOK);
         Gateway.register(1850,onSoulTreasureLogin);
         Gateway.register(1846,onSoulTreasureOut);
         Gateway.register(1848,onSoulTreasureSetUseful);
         Gateway.register(5723,onSoulTreasureUse);
         Gateway.register(1852,onSoulTreasureSmelt);
         Gateway.register(5725,onSoulTreasureLevelUp);
         Gateway.register(1854,onOldBarrackReward);
         Gateway.register(1855,onOldBarrackData);
         Gateway.register(1857,onSoulTreasureMakeGod);
         Gateway.register(1151,onSpiritCompensateData);
         Gateway.register(1153,onSpiritCompensateGet);
         Gateway.register(5707,onLearnAwakeSkill);
         Gateway.register(1155,onSoulSkinUpdate);
         Gateway.register(1157,onSoulSkinEquip);
         Gateway.register(1159,onSoulSkinUnEquip);
         Gateway.register(5729,onSoulRebirth);
         Gateway.register(5731,onSoulRebirthSeal);
         Gateway.register(5733,onSoulRebirthAddPoint);
         Gateway.register(5735,onRebirthSoulGetBuff);
         Gateway.register(30281,onSoulSealData);
         Gateway.register(30283,onSoulSealLottery);
         Gateway.register(30285,onSoulSealExchange);
         Gateway.register(5737,onSoulResetPoint);
         Gateway.register(5789,onActiveComboSkill);
         Gateway.register(5791,onSoulMaskStatus);
         Gateway.register(1175,onBeastLevelUp);
         Gateway.register(1177,onBeastBroken);
         Gateway.register(1179,onBeastRelease);
         Gateway.register(1191,onBeastBattle);
         Gateway.register(1205,onUpdateDiyBag);
         Gateway.register(1207,onUpdateDiyItem);
         Gateway.register(1583,onSoulSlotLockState);
      }
      
      private static function onUpdateDiyBag(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc7_:String = null;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc7_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc2_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc6_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc8_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc9_.push([_loc7_,_loc2_,_loc6_,_loc8_]);
            _loc5_++;
         }
         SoulSkinModule.getInstance().receiveSoulDiyData(_loc4_,_loc9_);
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SOULSKIN_CHANGED"));
      }
      
      private static function onSoulSkinUpdate(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc2_:int = 0;
         var _loc7_:int = 0;
         PromptControl.getInstance().debugText("收到武魂皮肤数量更新");
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc2_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc7_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            SoulSkinModule.getInstance().receiveSoulSkinData(_loc4_,_loc6_,_loc2_,_loc7_);
            _loc5_++;
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SOULSKIN_CHANGED"));
      }
      
      private static function onUpdateDiyItem(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readByte(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc7_:String = ByteArrayUtilsForRead.readUTF(param1);
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("穿戴成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("道具不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("配置不存在");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("卸载失败");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("该武魂不能穿戴");
               break;
            case 10:
               PromptControl.getInstance().autoDestroyText("脱下成功");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc2_);
         }
         var _loc4_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "soulSlot":_loc3_,
            "type":_loc6_,
            "itemId":_loc5_,
            "uid":_loc7_,
            "ret":_loc2_
         });
         ReportLogUtils.send(_loc4_,"receiveDIY");
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SOULSKIN_CHANGED"));
      }
      
      private static function onSoulSkinEquip(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc2_ == 0)
         {
            prompt("穿戴成功");
         }
         else
         {
            prompt("穿戴失败");
         }
      }
      
      private static function onSoulMaskStatus(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc2_ == 0)
         {
            prompt("设置成功");
         }
         else
         {
            prompt("未获得");
         }
      }
      
      private static function onSoulSkinUnEquip(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc2_ == 0)
         {
            prompt("成功脱下");
         }
         else
         {
            prompt("脱下失败");
         }
      }
      
      private static function receiveCurSoul(param1:ByteArray) : void
      {
      }
      
      private static function receiveSoulList(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc4_:SoulSlotData = null;
         var _loc2_:int = param1.readByte();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = readSoulData(param1);
            SoulModel.getInstance().addSoul(_loc4_);
            _loc3_++;
         }
         RoleInfoManager.updateMineAttr();
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SOUL_LIST_CHANGED"));
         var _loc5_:SoulSlotData = SoulModel.getInstance().getSoul(GameData.me.slotID);
         if(_loc5_)
         {
            GameData.me.weaponGhost = _loc5_.ball.weaponGhost;
         }
      }
      
      private static function onActivateSoul(param1:ByteArray) : void
      {
         var _loc2_:SoulSlotData = readSoulData(param1);
         SoulModel.getInstance().addSoul(_loc2_);
         PKRaceControl.getInstance().updatePanelData();
         ThousandTowerControl.getInstance().closeSoulClassPanel();
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SOUL_LIST_CHANGED"));
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
      
      private static function onSoulExchange(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = param1.readInt();
         ChangeSoulControl.getInstance().updateCurSlot();
         _loc4_ = 0;
         while(_loc4_ < _loc6_)
         {
            _loc7_ = param1.readInt();
            _loc3_ = param1.readInt();
            _loc2_ = param1.readInt();
            _loc8_ = param1.readInt();
            ChangeSoulControl.getInstance().updateSlotStatus(_loc7_,_loc3_,_loc8_,_loc2_);
            _loc4_++;
         }
      }
      
      private static function onSwitchSoulInMultisoulScene(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               GameData.me.skinItem = _loc2_;
               break;
            case 1:
               prompt("所选武魂槽没有武魂出战");
               break;
            case 2:
               prompt("当前场景不能切换武魂");
               break;
            case 3:
               prompt("所选武魂不存在");
               break;
            case 4:
               ChangeSoulControl.getInstance().updateCoolDown(_loc3_,_loc2_);
               prompt("所选武魂正在冷却");
               break;
            case 5:
               prompt("所选武魂HP为0");
               break;
            case 6:
               prompt("所选武魂已经出战");
               break;
            case 7:
               prompt("切换武魂的冷却时间未达到");
               break;
            case 8:
               prompt("死亡状态不能切换武魂");
               break;
            case 9:
               prompt("切换的武魂不是转生武魂");
               break;
            case 10:
               prompt("不能出战没有天命兽的武魂");
               break;
            case 11:
               prompt("选择切换的武魂已过期");
         }
      }
      
      private static function onWeaponSoulLevelUp(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         if(_loc2_ != 0)
         {
            switch(_loc2_ - 1)
            {
               case 0:
                  prompt("器灵已经满级了");
                  break;
               case 1:
                  prompt("资源不足");
                  break;
               case 2:
                  prompt("这个物品不是武魂");
            }
         }
         else
         {
            Global.g_LocalEvents.dispatchEvent(new Event("WEAPON_SOUL_CHANGE"));
            SoulControl.getInstance().weaponSoulOK();
         }
         SoulControl.getInstance().updateSoulPanel();
      }
      
      private static function onInscriptionAddHole(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         if(_loc2_ != 0)
         {
            switch(_loc2_ - 1)
            {
               case 0:
                  prompt("这个物品不是武魂");
                  break;
               case 1:
                  prompt("武魂还没到50级");
                  break;
               case 2:
                  prompt("铭文已满");
                  break;
               case 3:
                  prompt("铜币不足");
            }
            Global.g_LocalEvents.dispatchEvent(new Event("INSCRIPTION_ROLL_STOP"));
         }
         else
         {
            Global.g_LocalEvents.dispatchEvent(new Event("INSCRIPTION_ROLL_RESULT"));
         }
      }
      
      private static function onInscriptionOpen(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         if(_loc2_ != 0)
         {
            switch(_loc2_ - 1)
            {
               case 0:
                  prompt("这个物品不是武魂");
                  break;
               case 1:
                  prompt("已经解封,请不要重复解封");
                  break;
               case 2:
                  prompt("等级不足");
                  break;
               case 3:
                  prompt("铜币不足");
            }
         }
         else
         {
            SoulControl.getInstance().updateSoulPanel();
         }
      }
      
      private static function onSpiritCompensateData(param1:ByteArray) : void
      {
         GameData.weaponGhostReward = param1.readInt();
         Global.g_LocalEvents.dispatchEvent(new Event("WEAPON_GHOST_REWARD_DATA"));
      }
      
      private static function onSpiritCompensateGet(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         switch(_loc2_)
         {
            case 0:
            case 1:
               break;
            case 2:
               prompt("背包已满");
         }
      }
      
      private static function onSwitchSoul(param1:ByteArray) : void
      {
         var _loc3_:SoulSlotData = null;
         var _loc2_:int = param1.readInt();
         if(_loc2_ != 0)
         {
            _loc3_ = SoulModel.getInstance().getSoul(_loc2_);
            GameData.me.weaponGhost = _loc3_.ball.weaponGhost;
            GameData.me.slotID = _loc2_;
            RoleInfoManager.updateMineAttr();
            UIEffectManage.addSwitchSoulEffect();
            SoulSwitchMovie.getInstance().start(_loc2_);
            SkillActControl.getInstance().killActWhenChangeSoul(GameData.me);
            GameData.me.checkActionWhenSwitchSoul();
            if(GameData.me.y != 0)
            {
               ActionControl.getInstance().startJumpDown(GameData.me);
            }
            Global.g_LocalEvents.dispatchEvent(new GameEvent("NEW_GUIDE_CHANGE_SOUL"));
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SOUL_LIST_CHANGED"));
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SOUL_SUIT_CHANGE"));
            SkillMeActControl.getInstance().checkMeSkillCdAddBuff();
         }
         PKKingControl.getInstance().changingSoul = false;
      }
      
      private static function onUpdateSkill(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readByte();
         var _loc4_:int = param1.readByte();
         var _loc3_:int = param1.readInt();
         sendReportData(_loc2_,_loc4_,_loc3_);
         SoulModel.getInstance().updateSkill(_loc2_,_loc4_,_loc3_);
         QuickKeyControl.getInstance().setSkillQuick(_loc2_,_loc3_);
         HorseController.getInstance().updateData();
      }
      
      private static function onSkillLevelDown(param1:ByteArray) : void
      {
         var _loc8_:String = null;
         var _loc4_:Array = null;
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("技能降级成功");
               SoulSkillControl.getInstance().closePanel();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("参数错误");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("技能位置错误");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("武魂位置错误");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包没有技能降级秘卷");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("技能大于1级才能降级");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("降级失败" + _loc2_);
         }
         if(_loc5_ > 2)
         {
            _loc5_ -= 5;
         }
         var _loc6_:SkillData = SoulSkillControl.getInstance().panelData.getSkillByIndex(_loc5_);
         var _loc7_:SoulSlotData = SoulModel.getInstance().getSoul(_loc3_);
         if(_loc6_)
         {
            _loc8_ = "";
            if(_loc7_.ball.soulRebirth > 0)
            {
               _loc8_ = "转·";
            }
            _loc4_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "ret":_loc2_,
               "server":CommonUtils.getServerDesc(),
               "soulName":SOUL_QUALITY[_loc7_.ball.quality] + "|" + _loc8_ + _loc7_.ball.name + "|" + _loc7_.ball.specId,
               "skill":_loc6_.id + "|" + _loc6_.name,
               "level":_loc6_.level
            });
            ReportLogUtils.send(_loc4_,"soulSkillLevelDown");
         }
      }
      
      private static function sendReportData(param1:int, param2:int, param3:int) : void
      {
         var _loc7_:String = null;
         var _loc4_:Array = null;
         var _loc6_:SoulSlotData = SoulModel.getInstance().getSoul(param1);
         if(_loc6_ == null)
         {
            return;
         }
         var _loc5_:SkillData = DataSkillControl.getInstance().readSimpleSkill(param3);
         if(_loc5_)
         {
            _loc7_ = "";
            if(_loc6_.ball.soulRebirth > 0)
            {
               _loc7_ = "转·";
            }
            _loc4_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "soulName":SOUL_QUALITY[_loc6_.ball.quality] + "|" + _loc7_ + _loc6_.ball.name + "|" + _loc6_.ball.specId,
               "skill":param3 + "|" + _loc5_.name,
               "level":_loc5_.level,
               "account":GameData.me.account.toString(),
               "createTime":GameData.g_createTime.toString(),
               "GpLvl":GPControl.getInstance().myGPData.vipLevel,
               "GpDay":GPControl.getInstance().myGPData.vipDays
            });
            ReportLogUtils.send(_loc4_,"soulSkillLevelUp");
         }
      }
      
      private static function onSoulFeed(param1:ByteArray) : void
      {
         var _loc2_:int = int(param1.readUnsignedShort());
         if(_loc2_ > 0 && _loc2_ < 10000)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("FEED_SELF_SUCESS",_loc2_));
         }
         RoleInfoManager.updateMineAttr();
      }
      
      private static function onUpdateSoulball(param1:ByteArray) : void
      {
         var _loc6_:SoulSlotData = null;
         var _loc4_:String = null;
         var _loc2_:Array = null;
         var _loc3_:int = param1.readByte();
         var _loc7_:int = param1.readInt();
         var _loc5_:int = param1.readByte();
         if(_loc3_ < 1 || _loc3_ > 10000)
         {
            return;
         }
         if(_loc3_ <= 10000)
         {
            _loc6_ = SoulModel.getInstance().getSoul(_loc3_);
            if(_loc3_ == GameData.me.slotID)
            {
               if(_loc5_ > _loc6_.ball.soulBallLv)
               {
                  UIEffectManage.addSoulLvUpEffect();
               }
            }
            _loc4_ = "";
            if(_loc6_.ball.soulRebirth > 0)
            {
               _loc4_ = "转·";
            }
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "soulName":SOUL_QUALITY[_loc6_.ball.quality] + "|" + _loc4_ + _loc6_.ball.name + "|" + _loc6_.ball.specId,
               "level":_loc5_,
               "oldLevel":_loc6_.ball.soulBallLv,
               "account":GameData.me.account.toString(),
               "createTime":GameData.g_createTime.toString(),
               "GpLvl":GPControl.getInstance().myGPData.vipLevel,
               "GpDay":GPControl.getInstance().myGPData.vipDays
            });
            ReportLogUtils.send(_loc2_,"soulLevelUp");
            _loc6_.ball.soulBallExp = _loc7_;
            _loc6_.ball.soulBallLv = _loc5_;
            if(TopButtonControl.getInstance().openTraveler == true)
            {
               if(_loc6_.ball && _loc6_.ball.soulBallLv >= 50 && _loc6_.ball.soulBallLv <= 60 && _loc6_.ball.iTraveler == 0)
               {
                  TravelerControll.instance.onShowTravelerPanel(1,_loc3_,_loc6_.ball);
               }
            }
            ShortcutControl.getInstance().updateExp();
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SOUL_LEVEL_CHANGED",_loc3_));
         }
         RoleInfoManager.updateMineAttr();
      }
      
      private static function onLockSwitchSoul(param1:ByteArray) : void
      {
         var _loc2_:int = int(param1.readUnsignedByte());
      }
      
      private static function onLockEquipSoulball(param1:ByteArray) : void
      {
         var _loc2_:int = int(param1.readUnsignedByte());
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SOUL_LOCK_EQUIPED",_loc2_));
      }
      
      private static function onSetCurSoulFailed(param1:ByteArray) : void
      {
         GameData.me.soulID = 0;
         GameData.me.slotID = 0;
      }
      
      private static function onSwitchSoulLocked(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
      }
      
      private static function readSoulData(param1:ByteArray) : SoulSlotData
      {
         var _loc2_:SoulSlotData = new SoulSlotData();
         _loc2_.slotId = param1.readByte();
         var _loc3_:String = param1.readUTF();
         _loc2_.ball = GameData.g_goodsList.getItem(_loc3_);
         if(!_loc2_.ball.hasAllActiveSkill())
         {
            DataSoulControl.getInstance().readActiveSkill(_loc2_.ball);
         }
         if(!_loc2_.ball.hasTalantSkill())
         {
            DataSoulControl.getInstance().readTalentSkill(_loc2_.ball);
         }
         _loc2_.itemId = _loc2_.ball.itemId;
         return _loc2_;
      }
      
      private static function onSealSoulBall(param1:ByteArray) : void
      {
         var _loc4_:SoulSlotData = null;
         var _loc2_:int = param1.readByte();
         var _loc3_:int = param1.readByte();
         if(_loc3_ == 0)
         {
            _loc4_ = SoulModel.getInstance().getSoul(_loc2_);
            _loc4_.itemId = 0;
            _loc4_.ball = null;
            SoulModel.getInstance().removeSoul(_loc2_);
            PKRaceControl.getInstance().updatePanelData();
         }
         else if(_loc3_ == 1)
         {
            PromptControl.getInstance().autoDestroyText("该武魂正在洗魂中，不可被封印");
            RollAbilityControl.getInstance().openRollPanel();
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SOUL_LIST_CHANGED"));
      }
      
      private static function readSoulEquipData(param1:ByteArray) : PropFitData
      {
         var _loc2_:int = 0;
         var _loc3_:PropFitData = new PropFitData();
         _loc3_.itemId = param1.readInt();
         _loc3_ = GameData.g_propList.getProp(_loc3_.itemId) as PropFitData;
         param1.readByte();
         ByteArrayUtils.readLeaveDay(_loc3_,param1);
         _loc3_.holeCount = param1.readByte();
         _loc2_ = 0;
         while(_loc2_ < _loc3_.holeCount)
         {
            _loc3_.holeList[_loc2_] = param1.readInt();
            _loc2_++;
         }
         _loc3_.star = param1.readByte();
         return _loc3_;
      }
      
      private static function onSoulUpInt(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc6_:SoulSlotData = SoulModel.getInstance().getSoul(_loc4_);
         _loc6_.ball.soulBallInt = _loc5_;
         var _loc2_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc6_.ball.itemId);
         if(_loc6_.ball.soulBallInt + 3 > _loc2_.intMax)
         {
            _loc3_ = [];
            _loc3_.push(String(_loc6_.ball.soulBallInt));
            _loc3_.push(_loc6_.ball.name);
            _loc3_.push(GameData.me.name);
            SignalManager.getLoaclSignal(515).dispatch(525,_loc3_,null);
         }
         Global.g_LocalEvents.dispatchEvent(new GameEvent("update_soul_int",_loc4_));
      }
      
      private static function onCanExtendAbility(param1:ByteArray) : void
      {
         var _loc2_:int = int(param1.readUnsignedByte());
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         PromptControl.getInstance().debugText("可以魂力解放，随机数：" + _loc3_);
         SoulAbilityExtend.g_rand = _loc3_;
         SoulAbilityExtend.g_slot = _loc4_;
         SoulForceUnleashedControl.getInstance().openSoulForce();
      }
      
      private static function onExtendAbility(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:* = null;
         var _loc7_:* = null;
         _loc3_ = param1.readInt();
         if(_loc3_ == 0)
         {
            _loc2_ = param1.readInt();
            _loc5_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc5_ = _loc5_;
            SoulForceUnleashedControl.getInstance().onSoulForceSuccess(_loc2_,_loc5_,_loc4_);
            SoulForceUnleashedControl.getInstance().showMovie(_loc2_);
         }
         else
         {
            PromptControl.getInstance().debugText("魂力解放失败");
         }
      }
      
      private static function onCloseRollSoulForce(param1:ByteArray) : void
      {
      }
      
      private static function onChooseAbility(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         var _loc5_:int = param1.readShort();
         var _loc3_:int = param1.readShort();
         var _loc4_:PlayerData = GameData.me;
         if(_loc2_ == 0)
         {
            return;
         }
         if(_loc2_ == _loc4_.slotID)
         {
            _loc4_.elementBuffEffect = SoulAbilityExtend.getInstance().getBuffEff(_loc5_,_loc3_);
            _loc4_.elementHurtEffect = SoulAbilityExtend.getInstance().getHitEff(_loc5_,_loc3_);
         }
         var _loc6_:SoulSlotData = SoulModel.getInstance().getSoul(_loc2_);
         _loc6_.ball.setExtendAbility(_loc5_,_loc3_);
         SoulModel.getInstance().curShowSoul = _loc6_;
         SoulControl.getInstance().openPanel();
         SoulControl.getInstance().updateSoulPanel();
         ChangeAbilityModule.getInstance().changeSuccess();
      }
      
      private static function onAddSoulForceExp(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc10_:int = 0;
         var _loc8_:int = 0;
         var _loc11_:SoulSlotData = null;
         var _loc2_:Array = null;
         _loc2_ = null;
         var _loc9_:int = param1.readByte();
         var _loc5_:int = param1.readByte();
         var _loc4_:int = param1.readByte();
         var _loc3_:int = param1.readByte();
         if(_loc3_ == 0 || _loc3_ == 10)
         {
            _loc6_ = param1.readByte();
            _loc7_ = param1.readByte();
            _loc10_ = param1.readInt();
            _loc11_ = SoulModel.getInstance().getSoul(_loc9_);
            _loc8_ = int(_loc11_.ball.getExtendAbilityIndex());
            _loc11_.ball.setExtendAbility(_loc8_,_loc7_);
            _loc11_.ball.soulBallAbilityExp = _loc10_;
            if(_loc3_ == 10)
            {
               prompt("突破成功");
               _loc11_.ball.abilityBrokenLvl = _loc7_;
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "brokenLvl":_loc7_,
                  "currExp":_loc10_,
                  "soulId":_loc11_.ball.itemId,
                  "quality":_loc11_.ball.quality
               });
               ReportLogUtils.send(_loc2_,"soulForceBroken");
            }
            else
            {
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "lastLvl":_loc6_,
                  "currLvl":_loc7_,
                  "currExp":_loc10_,
                  "soulId":_loc11_.ball.itemId,
                  "quality":_loc11_.ball.quality,
                  "account":GameData.me.account.toString(),
                  "createTime":GameData.g_createTime.toString(),
                  "GpLvl":GPControl.getInstance().myGPData.vipLevel,
                  "GpDay":GPControl.getInstance().myGPData.vipDays
               });
               ReportLogUtils.send(_loc2_,"addSoulForceExp");
            }
            SoulControl.getInstance().updateSoulPanel();
         }
         else if(_loc3_ == 1)
         {
            prompt("收到增加魂力经验结果：物品不存在");
         }
         else if(_loc3_ == 2)
         {
            prompt("收到增加魂力经验结果：类型不对");
         }
         else if(_loc3_ == 3)
         {
            prompt("收到增加魂力经验结果：等级已满");
         }
         else if(_loc3_ == 11)
         {
            prompt("当前等级已突破");
         }
         else if(_loc3_ == 12)
         {
            prompt("未达到突破等级");
         }
         else if(_loc3_ == 13)
         {
            prompt("突破材料不足");
         }
         else if(_loc3_ == 14)
         {
            prompt("武魂流派等级不够");
         }
      }
      
      private static function onRollSoulForce(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         if(_loc2_ != 1)
         {
            if(_loc2_ == 2)
            {
            }
         }
         if(_loc2_ != 0)
         {
            return;
         }
         var _loc7_:int = param1.readInt();
         var _loc3_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc7_)
         {
            _loc6_ = param1.readInt();
            _loc3_.push(_loc6_);
            _loc4_++;
         }
         RollAbilityControl.g_highter = _loc5_;
         RollAbilityControl.g_consumeptionTimes = _loc9_;
         RollAbilityPanel.m_elements = _loc3_;
         RollAbilityControl.getInstance().openRollPanel();
         RollAbilityControl.getInstance().refresh();
         var _loc8_:int = param1.readInt();
         var _loc10_:int = param1.readInt();
         RollAbilityPanel.g_freeSeal = _loc8_;
         RollAbilityPanel.m_itemNums = _loc10_;
      }
      
      private static function onRollResult(param1:ByteArray) : void
      {
         var _loc10_:SoulSlotData = null;
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         RollAbilityControl.getInstance().rollSoulForceResult(_loc6_,_loc5_);
         var _loc7_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         RollAbilityPanel.m_itemNums = _loc8_;
         RollAbilityControl.g_consumeptionTimes1 = _loc7_;
         RollAbilityControl.getInstance().refresh();
         var _loc9_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc3_ - 7)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("稀有魂解概率提升后，无法封印稀有魂解");
         }
         if(_loc6_ > 0)
         {
            _loc10_ = SoulModel.getInstance().getSoul(SoulModel.getInstance().getCurSoulId());
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "abilityId":_loc6_,
               "level":_loc5_,
               "Soul":_loc10_.ball.name,
               "Times":_loc7_,
               "itemNums":_loc8_,
               "itemCost":_loc9_,
               "sealCost":_loc4_
            });
            ReportLogUtils.send(_loc2_,"rarelyChooseAbility");
         }
         SoulControl.getInstance().updateSoulPanel();
      }
      
      private static function onClearAbilityOffline(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc11_:int = 0;
         var _loc3_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc6_)
         {
            _loc11_ = param1.readInt();
            _loc2_.push(_loc11_);
            _loc5_++;
         }
         if(_loc6_ == 0)
         {
            return;
         }
         var _loc4_:int = param1.readInt();
         var _loc10_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc12_:int = param1.readInt();
         RollAbilityControl.g_highter = _loc12_;
         RollAbilityControl.g_consumeptionTimes = _loc9_;
         RollAbilityControl.g_consumeptionTimes1 = _loc9_;
         RollAbilityControl.g_currentSlotID = _loc8_;
         RollAbilityPanel.m_elements = _loc2_;
         RollAbilityPanel.g_rollResult = _loc4_;
         RollAbilityPanel.g_abilityLevel = _loc10_;
         RollAbilityControl.getInstance().openRollPanel();
         RollAbilityControl.getInstance().refresh();
         var _loc13_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         RollAbilityPanel.g_freeSeal = _loc13_;
         RollAbilityPanel.m_itemNums = _loc7_;
      }
      
      private static function onLearnAwakeSkill(param1:ByteArray) : void
      {
         var _loc5_:Array = null;
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc6_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(_loc4_);
         if(_loc3_)
         {
            _loc5_ = _loc3_.ball.soulBallSkillArr;
            if(_loc5_)
            {
               _loc5_[5] = _loc2_;
            }
         }
      }
      
      private static function onGetSoulTreasureData(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc2_:SoulTreasureSearchData = null;
         SoulTreasureControl.getInstance.clearSearch();
         SoulTreasureControl.getInstance.usefulQuality = ByteArrayUtilsForRead.readInt(param1);
         SoulTreasureControl.getInstance.smeltValue = ByteArrayUtilsForRead.readInt(param1);
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = new SoulTreasureSearchData();
            _loc2_.level = ByteArrayUtilsForRead.readInt(param1);
            _loc2_.itemID = ByteArrayUtilsForRead.readUTF(param1);
            _loc2_.lastTime = ByteArrayUtilsForRead.readInt(param1);
            SoulTreasureControl.getInstance.addSearch(_loc2_);
            _loc4_++;
         }
      }
      
      private static function onSoulTreasureSearchOK(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc2_ != 0)
         {
            switch(_loc2_ - 1)
            {
               case 0:
                  prompt("物品错误");
                  break;
               case 1:
                  prompt("物品已经被锁定了");
                  break;
               case 2:
                  prompt("武魂等级不足");
                  break;
               case 3:
                  prompt("gp等级不足");
            }
         }
         else
         {
            SoulTreasureControl.getInstance.updateMainPanle();
         }
      }
      
      private static function onSoulTreasureLogin(param1:ByteArray) : void
      {
         SoulTreasureControl.getInstance.updateMainPanle();
         SoulTreasureControl.getInstance.ReadDataOK = true;
         TimeManage.getInstance().add(5000,SoulTreasureControl.getInstance.checkTreasureOut);
      }
      
      private static function onSoulTreasureSetUseful(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc2_ != 0)
         {
            switch(_loc2_ - 1)
            {
               case 0:
                  prompt("品质错误");
            }
         }
         else
         {
            SoulTreasureControl.getInstance.updateMainPanle();
         }
      }
      
      private static function onSoulTreasureUse(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc2_ != 0)
         {
            switch(_loc2_ - 1)
            {
               case 0:
                  prompt("该物品不是异宝");
                  break;
               case 1:
                  prompt("异宝已经装备,不要重复装备");
                  break;
               case 2:
                  prompt("异宝的位置错了");
                  break;
               case 4:
                  prompt("已经是最高配置了");
            }
            SoulControl.getInstance().setTreasureProp(null);
         }
         else
         {
            SoulControl.getInstance().updateSoulPanel();
            SoulControl.getInstance().createSendData();
         }
      }
      
      private static function onSoulTreasureOut(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc2_ != 0)
         {
            switch(_loc2_ - 1)
            {
               case 0:
               case 1:
                  net.protocol.soul.Send.sendGetSoulTreasureData();
                  break;
               case 2:
                  net.protocol.goods.Send.getGoodsInfo(6);
            }
         }
         else
         {
            SoulTreasureControl.getInstance.updateMainPanle();
         }
      }
      
      private static function onSoulTreasureSmelt(param1:ByteArray) : void
      {
         var _loc2_:String = null;
         var _loc7_:int = 0;
         var _loc4_:PropBaseData = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            if(_loc5_ == 0)
            {
               _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc2_ = "熔炼值 + " + _loc6_;
               SoulTreasureControl.getInstance.createSmeltReport(_loc6_);
            }
            else
            {
               _loc7_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc4_ = GameData.g_propList.getProp(_loc7_);
               _loc2_ = "获得物品:" + _loc4_.soulTreasureShow.Name;
            }
            DelayManage.getInstance().doDelay(500 * _loc5_,SoulTreasureControl.getInstance.showSmeltTips,_loc2_);
            _loc5_++;
         }
         SoulTreasureControl.getInstance.updateMainPanle();
      }
      
      private static function onSoulTreasureLevelUp(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc2_ != 0)
         {
            switch(_loc2_ - 1)
            {
               case 0:
                  prompt("该物品不是异宝");
                  break;
               case 1:
                  prompt("已经满级");
                  break;
               case 2:
                  prompt("熔炼值不足");
            }
         }
         else
         {
            SoulTreasureControl.getInstance.updateMainPanle();
         }
         SoulTreasureControl.getInstance.createLevelUpReport(_loc2_ == 0);
      }
      
      private static function onOldBarrackData(param1:ByteArray) : void
      {
         SoulTreasureControl.getInstance.oldBarrackReward = ByteArrayUtilsForRead.readInt(param1);
      }
      
      private static function onOldBarrackReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc2_ != 0)
         {
            switch(_loc2_ - 1)
            {
               case 0:
                  prompt("该物品不是异宝");
                  break;
               case 1:
                  prompt("背包已满");
            }
         }
         else
         {
            SoulTreasureControl.getInstance.oldBarrackReward = 1;
         }
      }
      
      private static function onSoulTreasureMakeGod(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc2_ != 0)
         {
            switch(_loc2_ - 1)
            {
               case 0:
               case 1:
                  prompt("该物品不是异宝");
                  break;
               case 2:
                  prompt("异宝等级不足");
                  break;
               case 3:
                  prompt("品质不足");
                  break;
               case 4:
                  prompt("位置错误");
                  break;
               case 5:
                  prompt("资源不足");
            }
         }
         else
         {
            SoulTreasureControl.getInstance.updateMainPanle();
         }
         SoulTreasureControl.getInstance.createMakeGodReport(_loc2_ == 0);
      }
      
      private static function onSoulRebirth(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               prompt("转生成功");
               SoulControl.getInstance().soulRebirthUpdate();
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("SOUL_LIST_CHANGED"));
               break;
            case 5:
               prompt("因你对前生还存有一丝执念，转生失败，请稍后再试。");
               break;
            case 6:
               prompt("优+或者极品质才能转生");
               break;
            case 8:
               prompt("当前武魂不能进行转生哦");
               break;
            default:
               prompt("转生失败");
         }
      }
      
      private static function onSoulRebirthSeal(param1:ByteArray) : void
      {
         var _loc8_:SoulSlotData = null;
         var _loc6_:String = null;
         var _loc5_:Array = null;
         var _loc4_:String = null;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:Array = null;
         var _loc10_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc11_:int = param1.readInt();
         switch(_loc10_)
         {
            case 0:
               prompt("封印成功");
               SoulControl.getInstance().closeSelectSealPanel();
               SoulControl.getInstance().soulRebirthUpdate();
               _loc8_ = SoulModel.getInstance().getSoul(_loc9_);
               _loc6_ = "";
               if(_loc8_.ball.soulRebirth > 0)
               {
                  _loc6_ = "转·";
               }
               _loc5_ = _loc8_.ball.soulSealList;
               _loc4_ = "";
               _loc3_ = 0;
               _loc7_ = 0;
               while(_loc7_ < 6)
               {
                  if(_loc5_[_loc7_ + 1] > 0)
                  {
                     if(_loc4_ != "")
                     {
                        _loc4_ += ",";
                     }
                     _loc4_ += (_loc7_ + 1).toString();
                     _loc3_ += 1;
                  }
                  _loc7_++;
               }
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "soulName":SOUL_QUALITY[_loc8_.ball.quality] + "|" + _loc6_ + _loc8_.ball.name + "|" + _loc8_.ball.specId,
                  "currGrid":_loc11_,
                  "sealGrid":_loc4_,
                  "sealCount":_loc3_
               });
               ReportLogUtils.send(_loc2_,"soulSealDetail");
               break;
            default:
               prompt("封印失败");
         }
      }
      
      private static function onSoulRebirthAddPoint(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               prompt("加点成功");
               SoulControl.getInstance().soulRebirthUpdate();
               break;
            case 3:
               prompt("属性不可进行加点");
               break;
            default:
               prompt("加点失败");
         }
      }
      
      private static function onRebirthSoulGetBuff(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc2_ - 1)
         {
            case 0:
               if(_loc4_ == 0)
               {
                  prompt("领取成功，洪荒之力即时生效");
               }
         }
         if(_loc3_ > 0)
         {
            AdventureMapContorl.getInstance().expBuffState = false;
         }
         else
         {
            AdventureMapContorl.getInstance().expBuffState = true;
         }
         AdventureMapContorl.getInstance().resetMap();
      }
      
      private static function onSoulSealData(param1:ByteArray) : void
      {
         SoulControl.getInstance().freeLotteryCount = param1.readInt();
         SoulControl.getInstance().todayLotteryCount = param1.readInt();
         SoulControl.getInstance().updateSealLottery();
         SpecialRewardControl.getInstance().updateCount(39,SoulControl.getInstance().freeLotteryCount);
      }
      
      private static function onSoulSealLottery(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc11_:* = null;
         var _loc10_:PropBaseData = null;
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc13_:String = "";
         SoulControl.getInstance().lotteryList = [];
         switch(_loc2_)
         {
            case 0:
               _loc5_ = [];
               _loc4_ = 0;
               _loc8_ = 0;
               _loc9_ = 0;
               while(_loc9_ < _loc6_)
               {
                  _loc7_ = param1.readInt();
                  _loc4_ = param1.readInt();
                  _loc8_ = param1.readInt();
                  _loc10_ = GameData.g_propList.getProp(_loc4_);
                  if(_loc10_)
                  {
                     _loc10_.curHeapNum = _loc8_;
                     SoulControl.getInstance().lotteryItem = _loc10_;
                     if(_loc9_ > 0)
                     {
                        _loc13_ += ",";
                     }
                     _loc13_ += _loc10_.name + "x" + _loc10_.curHeapNum;
                     _loc5_.push(_loc10_);
                  }
                  SoulControl.getInstance().lotteryList.push(_loc7_);
                  _loc9_++;
               }
               if(_loc5_.length > 1)
               {
                  AchieveRewardControl.getInstance().openInfoPanel(_loc5_);
               }
               break;
            case 1:
               prompt("抽奖次数不对");
               break;
            case 2:
               prompt("今日次数已用完");
               break;
            case 3:
               prompt("舍利子不足");
               break;
            case 4:
               prompt("背包已满");
               break;
            case 5:
               prompt("鬼花酿已满，请先消耗鬼花酿再抽奖");
               break;
            default:
               prompt("抽奖失败" + _loc2_);
         }
         SoulControl.getInstance().updateLotteryData();
         var _loc12_:String = "否";
         if(SoulControl.getInstance().freeLottery)
         {
            _loc12_ = "是";
         }
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "lottery":_loc13_,
            "code":_loc2_,
            "isFree":_loc12_
         });
         ReportLogUtils.send(_loc3_,"soulSealLottery");
      }
      
      private static function onSoulSealExchange(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               prompt("兑换成功");
               SoulControl.getInstance().updateSealExchange(_loc5_,_loc3_,_loc6_,_loc4_);
               break;
            case 1:
               prompt("该兑换不存在");
               break;
            case 2:
               prompt("兑换材料数量不够");
               break;
            case 3:
               prompt("兑换奖励不存在");
               break;
            case 4:
               prompt("背包已满");
               break;
            default:
               prompt("兑换失败");
         }
      }
      
      private static function onSoulResetPoint(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               prompt("重置成功");
               SoulControl.getInstance().soulRebirthUpdate();
               break;
            case 1:
               prompt("没有该武魂");
               break;
            case 2:
               prompt("该武魂不是转生武魂");
               break;
            case 3:
               prompt("消耗物（孟婆糕）不够");
               break;
            default:
               prompt("重置失败");
         }
      }
      
      private static function onActiveComboSkill(param1:ByteArray) : void
      {
         var _loc6_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         switch(_loc6_)
         {
            case 0:
               prompt("激活成功");
               SoulSkillControl.getInstance().closeActiveComboSkill();
               break;
            case 1:
               prompt("该武魂不能激活H技能");
               break;
            case 2:
               prompt("选择武魂不是极武魂");
               break;
            case 3:
               prompt("已激活H技能");
               break;
            case 4:
               prompt("选择消耗的武魂装有星魂石");
               break;
            case 5:
               prompt("异宝背包已满");
               break;
            case 6:
               prompt("材料背包已满");
               break;
            case 7:
               prompt("激活材料不足");
               break;
            default:
               prompt("激活失败" + _loc6_);
         }
         var _loc8_:SoulSlotData = SoulModel.getInstance().getSoul(_loc2_);
         var _loc7_:int = 0;
         if(_loc8_)
         {
            _loc7_ = int(_loc8_.ball.itemId);
         }
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "soulSlot":_loc2_,
            "activeSoul":_loc7_,
            "costSoulIndex":_loc4_,
            "costSoulItemId":_loc5_,
            "account":GameData.me.account,
            "server":CommonUtils.getServerDesc(),
            "result":_loc6_
         });
         ReportLogUtils.send(_loc3_,"activeHSkill");
      }
      
      private static function onBeastLevelUp(param1:ByteArray) : void
      {
         var _loc12_:int = param1.readInt();
         var _loc2_:int = param1.readByte();
         var _loc11_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc10_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc12_)
         {
            case 0:
               prompt("升级成功");
               SoulControl.getInstance().getSoulPanel().closeBeastLevelPanel();
               SoulControl.getInstance().getSoulPanel().refreshBeastPanel();
               SoulControl.getInstance().updateSoulAttr(false);
               break;
            case 1:
               prompt("没有该武魂");
               break;
            case 2:
               prompt("没有天命兽");
               break;
            case 3:
               prompt("已满级");
               break;
            case 4:
               prompt("道具错误");
               break;
            case 5:
               prompt("道具数量不足");
               break;
            default:
               prompt("激活失败" + _loc12_);
         }
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "beastLvl":_loc10_,
            "_beastAbiliy":_loc9_,
            "beastExp":_loc8_,
            "soulId":_loc11_,
            "soulSlot":_loc2_,
            "itemId":_loc5_,
            "count":_loc6_,
            "beastId":_loc7_,
            "account":GameData.me.account,
            "server":CommonUtils.getServerDesc(),
            "result":_loc12_
         });
         ReportLogUtils.send(_loc3_,"beastLevelUp");
      }
      
      private static function onBeastBroken(param1:ByteArray) : void
      {
         var _loc10_:int = param1.readInt();
         var _loc2_:int = param1.readByte();
         var _loc9_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc10_)
         {
            case 0:
               prompt("突破成功");
               SoulControl.getInstance().getSoulPanel().closeBeastBrokenPanel();
               SoulControl.getInstance().getSoulPanel().refreshBeastPanel();
               break;
            case 1:
               prompt("没有该武魂");
               break;
            case 2:
               prompt("没有天命兽");
               break;
            case 3:
               prompt("该等级无需突破");
               break;
            case 4:
               prompt("道具数量不足");
               break;
            default:
               prompt("激活失败" + _loc10_);
         }
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "beastLvl":_loc8_,
            "_beastAbiliy":_loc7_,
            "soulId":_loc9_,
            "soulSlot":_loc2_,
            "beastId":_loc5_,
            "account":GameData.me.account,
            "server":CommonUtils.getServerDesc(),
            "result":_loc10_
         });
         ReportLogUtils.send(_loc3_,"beastBroken");
      }
      
      private static function onBeastBattle(param1:ByteArray) : void
      {
         var _loc5_:int = param1.readInt();
         var _loc2_:int = param1.readByte();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               prompt("出战成功");
               if(SoulControl.getInstance().getSoulPanel())
               {
                  SoulControl.getInstance().getSoulPanel().refreshBeastBattle();
               }
               BeastRaceControl.getInstance().refreshBeastInfo();
               break;
            case 1:
               prompt("出战位置错误");
         }
      }
      
      private static function onBeastRelease(param1:ByteArray) : void
      {
         var _loc11_:SoulSlotData = null;
         var _loc10_:int = param1.readInt();
         var _loc2_:int = param1.readByte();
         var _loc9_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc10_)
         {
            case 0:
               prompt("放生成功");
               _loc11_ = SoulModel.getInstance().getSoul(SoulModel.getInstance().getCurSoulId());
               if(_loc11_ && _loc11_.ball.beastSlot == 0)
               {
                  SoulControl.getInstance().getSoulPanel().updateCurView();
               }
               else
               {
                  SoulControl.getInstance().getSoulPanel().refreshBeastPanel(true);
                  SoulControl.getInstance().getSoulPanel().refreshBeastBattle();
               }
               break;
            case 1:
               prompt("没有该武魂");
               break;
            case 2:
               prompt("没有天命兽");
               break;
            case 3:
               prompt("背包满");
               break;
            default:
               prompt("激活失败" + _loc10_);
         }
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "beastLvl":_loc8_,
            "_beastAbiliy":_loc7_,
            "beastExp":_loc6_,
            "soulId":_loc9_,
            "soulSlot":_loc2_,
            "beastId":_loc5_,
            "account":GameData.me.account,
            "server":CommonUtils.getServerDesc(),
            "result":_loc10_
         });
         ReportLogUtils.send(_loc3_,"beastRelease");
      }
      
      private static function onSoulSlotLockState(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc3_:Boolean = param1.readBoolean();
         switch(_loc4_)
         {
            case 0:
               prompt("成功锁定");
               break;
            case 1:
               prompt("武魂错误");
               break;
            case 2:
               prompt("请勾选等级小于或等于50级的武魂");
               break;
            case 3:
               prompt("取消锁定");
               break;
            default:
               prompt("锁定失败" + _loc4_);
         }
         Global.g_LocalEvents.dispatchEvent(new GameEvent("CHANGE_SOULLOCK",_loc2_));
         Global.g_LocalEvents.dispatchEvent(new GameEvent("CHANGE_SOULLOCK_STATE",_loc3_));
      }
   }
}

