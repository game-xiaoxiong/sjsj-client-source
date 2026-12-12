package net.protocol.godSelected
{
   import cfg.Global;
   import control.data.DataSoulPalace;
   import control.data.DataWeaponGhostControl;
   import data.GameData;
   import data.ServerList;
   import data.propData.WeaponGhostData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.godSelected.GodSelectedControl;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class CallbackReceiver
   {
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1112,receiveWeaponGhostBag);
         Gateway.register(1114,receiveWeaponGhostBagAdjust);
         Gateway.register(1115,receiveWeaponGhostBagSet);
         Gateway.register(1117,receiveWeaponGhostEquip);
         Gateway.register(1121,receiveWeaponGhostUnequip);
         Gateway.register(1119,receiveWeaponGhostMerge);
         Gateway.register(1125,receiveWeaponGhostSearch);
         Gateway.register(1127,receiveWeaponGhostSearchData);
         Gateway.register(1139,receiveWeaponGhostEquipSwap);
         Gateway.register(1145,receiveSwapWeaponGhost);
         Gateway.register(1143,receivedecomposeRet);
         Gateway.register(8650,receiveUnequipSpirit);
         Gateway.register(8652,receiveUnequipSpiritReward);
      }
      
      private static function receiveWeaponGhostBag(param1:ByteArray) : void
      {
         var _loc5_:WeaponGhostData = null;
         DataWeaponGhostControl.getInstance().clearAllStation();
         var _loc3_:int = param1.readInt();
         DataWeaponGhostControl.getInstance().maxItemNum = _loc3_;
         var _loc4_:int = param1.readInt();
         DataWeaponGhostControl.getInstance().curItemNum = _loc4_;
         var _loc6_:Array = [];
         while(_loc4_-- > 0)
         {
            _loc5_ = readOneWeaponGhost(param1);
            DataWeaponGhostControl.getInstance().addItem(_loc5_.index,_loc5_);
            _loc6_.push(_loc5_);
         }
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "maxCount":_loc3_,
            "weaponGhostData":_loc6_
         });
         ReportLogUtils.send(_loc2_,"receiveWeaponGhost1");
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("WeaponGhostBagChange"));
      }
      
      private static function readOneWeaponGhost(param1:ByteArray) : WeaponGhostData
      {
         var _loc3_:int = int(param1.readUnsignedInt());
         var _loc5_:int = int(param1.readUnsignedInt());
         var _loc6_:int = int(param1.readUnsignedInt());
         var _loc4_:int = int(param1.readUnsignedInt());
         var _loc2_:WeaponGhostData = GameData.g_weaponGhostList.getProp(_loc5_);
         if(!_loc2_)
         {
            _loc2_ = new WeaponGhostData();
         }
         _loc2_.soulId = _loc6_;
         _loc2_.level = _loc4_;
         _loc2_.index = _loc3_;
         return _loc2_;
      }
      
      private static function readSimpleWeaponGhost(param1:ByteArray) : WeaponGhostData
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc2_:WeaponGhostData = GameData.g_weaponGhostList.getProp(_loc3_);
         if(_loc2_)
         {
            _loc2_.soulId = _loc4_;
            _loc2_.level = 1;
         }
         return _loc2_;
      }
      
      private static function receiveWeaponGhostBagAdjust(param1:ByteArray) : void
      {
         PromptControl.getInstance().autoDestroyText("整理背包");
      }
      
      private static function receiveWeaponGhostBagSet(param1:ByteArray) : void
      {
         var _loc4_:WeaponGhostData = null;
         var _loc2_:int = 0;
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         switch(_loc3_ - 1)
         {
            case 0:
               _loc4_ = readOneWeaponGhost(param1);
               DataWeaponGhostControl.getInstance().addItem(_loc4_.index,_loc4_);
               DataWeaponGhostControl.getInstance().curItemNum++;
               break;
            case 1:
               _loc2_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
               DataWeaponGhostControl.getInstance().delProp(_loc2_);
               DataWeaponGhostControl.getInstance().curItemNum--;
               break;
            case 2:
               _loc4_ = readOneWeaponGhost(param1);
               DataWeaponGhostControl.getInstance().addItem(_loc4_.index,_loc4_);
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("WeaponGhostBagChange"));
      }
      
      private static function receiveWeaponGhostEquip(param1:ByteArray) : void
      {
         var _loc9_:SoulSlotData = null;
         var _loc3_:Array = null;
         var _loc7_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc11_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc10_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc8_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc13_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc12_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         if(_loc10_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("操作成功");
            if(_loc7_ == GameData.me.slotID)
            {
               _loc9_ = SoulModel.getInstance().getSoul(_loc7_);
               if(_loc9_)
               {
                  GameData.me.weaponGhost = _loc9_.ball.weaponGhost;
               }
            }
            GodSelectedControl.getInstance().closeGoldSelectSoulSwapPanel();
            _loc3_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "soulId":_loc8_,
               "qihunBeforeId":_loc2_,
               "qihunBeforeLv":_loc13_,
               "qihunAfterId":_loc5_,
               "qihunAfterLv":_loc12_,
               "server":CommonUtils.getServerDesc()
            });
            ReportLogUtils.send(_loc3_,"WeaponGhostEquip");
         }
         else
         {
            switch(_loc10_ - 1)
            {
               case 0:
                  PromptControl.getInstance().autoDestroyText("武魂不存在");
                  break;
               case 1:
                  PromptControl.getInstance().autoDestroyText("器魂不存在");
                  break;
               case 2:
                  PromptControl.getInstance().autoDestroyText("武魂没有器魂");
                  break;
               case 3:
                  PromptControl.getInstance().autoDestroyText("武魂没有开放器魂");
                  break;
               case 4:
                  PromptControl.getInstance().autoDestroyText("器魂不存在");
                  break;
               case 5:
                  PromptControl.getInstance().autoDestroyText("专属武魂不符合");
                  break;
               case 6:
                  PromptControl.getInstance().autoDestroyText("资源不足");
                  break;
               case 7:
                  PromptControl.getInstance().autoDestroyText("同一类型器魂只能镶嵌一个");
                  break;
               case 8:
                  PromptControl.getInstance().autoDestroyText("只能装备防御类型的器魂");
                  break;
               case 9:
                  PromptControl.getInstance().autoDestroyText("武魂未开放器魂");
                  break;
               case 10:
                  PromptControl.getInstance().autoDestroyText("只能装备攻击类型的器魂");
                  break;
               default:
                  PromptControl.getInstance().autoDestroyText("操作失败");
            }
         }
      }
      
      private static function receiveWeaponGhostUnequip(param1:ByteArray) : void
      {
         var _loc7_:SoulSlotData = null;
         var _loc3_:Array = null;
         var _loc6_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc8_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc9_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         if(_loc8_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("操作成功");
            if(_loc6_ == GameData.me.slotID)
            {
               _loc7_ = SoulModel.getInstance().getSoul(_loc6_);
               if(_loc7_)
               {
                  GameData.me.weaponGhost = _loc7_.ball.weaponGhost;
               }
            }
            _loc3_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "qihunSoulId":_loc9_,
               "qihunBeforeId":_loc2_,
               "qihunBeforeLv":_loc5_,
               "server":CommonUtils.getServerDesc()
            });
            ReportLogUtils.send(_loc3_,"WeaponGhostUnequip");
         }
         else
         {
            switch(_loc8_ - 1)
            {
               case 0:
                  PromptControl.getInstance().autoDestroyText("武魂不存在");
                  break;
               case 1:
                  PromptControl.getInstance().autoDestroyText("武魂没有开放器魂");
                  break;
               case 2:
                  PromptControl.getInstance().autoDestroyText("器魂不存在");
                  break;
               case 3:
                  PromptControl.getInstance().autoDestroyText("器魂背包满");
                  break;
               case 4:
                  PromptControl.getInstance().autoDestroyText("资源不足");
                  break;
               case 5:
                  PromptControl.getInstance().autoDestroyText("武魂未开放器魂");
               default:
                  PromptControl.getInstance().autoDestroyText("操作失败");
            }
         }
      }
      
      private static function receiveWeaponGhostMerge(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc11_:SoulSlotData = null;
         var _loc13_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc7_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc12_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc10_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc8_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc14_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc9_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         switch(_loc12_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("操作成功");
               GodSelectedControl.getInstance().receiveSynthSuccess(_loc6_);
               GodSelectedControl.getInstance().playLevelUpMovie();
               GodSelectedControl.getInstance().closeGoldSelectSoulLvUpPanel();
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "soulId":_loc10_,
                  "qihunId":_loc8_,
                  "lv1":_loc4_,
                  "lv2":_loc5_,
                  "q1":_loc14_,
                  "q2":_loc3_,
                  "afterLv":_loc9_,
                  "server":CommonUtils.getServerDesc()
               });
               ReportLogUtils.send(_loc2_,"WeaponGhostMerge");
               if(_loc7_ > 0)
               {
                  if(_loc7_ == GameData.me.slotID)
                  {
                     _loc11_ = SoulModel.getInstance().getSoul(_loc7_);
                     if(_loc11_)
                     {
                        GameData.me.weaponGhost = _loc11_.ball.weaponGhost;
                     }
                  }
               }
               break;
            case 1:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("位置重叠");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("武魂不存在");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("源或目标器魂不存在");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("不是相同器魂");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("非专属武魂只能由非专属武魂升级");
               break;
            case 6:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("器魂已满级");
               break;
            case 7:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("升级灵砂不够");
         }
      }
      
      private static function receiveWeaponGhostSearch(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:Array = [];
         var _loc6_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc5_:int = 0;
         var _loc9_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc8_:int = param1.readInt();
         var _loc3_:String = "";
         _loc7_ = 0;
         while(_loc7_ < _loc8_)
         {
            _loc10_ = param1.readInt();
            _loc4_.push(_loc10_);
            _loc3_ = _loc3_ + _loc10_ + ",";
            _loc7_++;
         }
         GodSelectedControl.getInstance().m_lotteryResultList = _loc4_;
         if(_loc9_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("成功召唤");
            GodSelectedControl.getInstance().searchLotteryNum = _loc8_;
            if(GodSelectedControl.getInstance().searchSkipAnim == 0)
            {
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("WeaponGhostSearchResult",_loc6_));
            }
            else
            {
               GodSelectedControl.getInstance().openSearchLotteryByNum(_loc8_,"QiHunlottery");
            }
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "_qiHunId":_loc3_,
               "server":CommonUtils.getServerDesc()
            });
            ReportLogUtils.send(_loc2_,"WeaponGhostSearch");
         }
         else if(_loc9_ == 1)
         {
            GodSelectedControl.getInstance().endSearch();
            PromptControl.getInstance().autoDestroyText("资源不足");
         }
         else if(_loc9_ == 2)
         {
            GodSelectedControl.getInstance().endSearch();
            PromptControl.getInstance().autoDestroyText("背包满");
         }
         else if(_loc9_ == 3)
         {
            GodSelectedControl.getInstance().endSearch();
            PromptControl.getInstance().autoDestroyText("抽取类型错误");
         }
         else if(_loc9_ == 4)
         {
            GodSelectedControl.getInstance().endSearch();
            PromptControl.getInstance().autoDestroyText("超过每天次数");
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("操作失败");
            GodSelectedControl.getInstance().endSearch();
         }
      }
      
      private static function receiveWeaponGhostSearchData(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         GodSelectedControl.getInstance().m_sand = _loc2_;
         GodSelectedControl.getInstance().m_stone1 = _loc5_;
         GodSelectedControl.getInstance().m_stone2 = _loc3_;
         DataSoulPalace.getInstance().m_qiHunSand = _loc2_;
         DataSoulPalace.getInstance().m_qiHunStone1 = _loc5_;
         DataSoulPalace.getInstance().m_qiHunStone2 = _loc3_;
         GodSelectedControl.getInstance().m_lotteryPurple = _loc6_;
         GodSelectedControl.getInstance().m_lotteryGold = _loc4_;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("WeaponGhostSearchTimes"));
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("QiHunItemCountUpdate"));
      }
      
      private static function receiveWeaponGhostEquipSwap(param1:ByteArray) : void
      {
         var _loc7_:SoulSlotData = null;
         var _loc2_:Array = null;
         var _loc5_:Array = null;
         var _loc8_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         if(_loc8_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("操作成功");
            _loc7_ = SoulModel.getInstance().getSoul(_loc6_);
            if(_loc7_)
            {
               _loc2_ = _loc7_.ball.weaponGhost;
               _loc5_ = _loc2_[_loc4_];
               _loc2_[_loc4_] = _loc2_[_loc3_];
               _loc2_[_loc3_] = _loc5_;
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("updatePackNum",_loc7_.ball.itemId));
            }
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("操作失败");
         }
      }
      
      private static function receiveSwapWeaponGhost(param1:ByteArray) : void
      {
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         if(_loc4_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("操作成功");
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("WeaponGhostBagChange"));
         }
         else if(_loc4_ == 1)
         {
            PromptControl.getInstance().autoDestroyText("源位置没器魂");
         }
         else if(_loc4_ == 2)
         {
            PromptControl.getInstance().autoDestroyText("源或目标位置超出合法格子位置");
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("操作失败");
         }
      }
      
      private static function receivedecomposeRet(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         switch(_loc3_)
         {
            case 0:
               _loc2_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
               PromptControl.getInstance().autoDestroyText("分解成功");
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("WeaponGhostBagChange"));
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("器魂不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("不能分解");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("能量满");
         }
      }
      
      private static function receiveUnequipSpirit(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         GodSelectedControl.getInstance().setCharmState(_loc2_);
      }
      
      private static function receiveUnequipSpiritReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               GodSelectedControl.getInstance().updateCharms();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
   }
}

