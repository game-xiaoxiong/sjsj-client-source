package newFunc.deityWeapon
{
   import control.AchieveRewardControl;
   import control.gp.GPControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import func.newOrbment.NewOrbmentControl;
   import net.Gateway;
   import newFunc.worldTreasure.WorldTreasureControl;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class DeityWeaponCallback
   {
      
      public function DeityWeaponCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1193,receiveDeityWeaponBagInfo);
         Gateway.register(1195,receiveEquipDeityWeapon);
         Gateway.register(1197,receiveWeaponSelectSkill);
         Gateway.register(1199,receiveWeaponMake);
         Gateway.register(1203,receivePassiveSkill);
         Gateway.register(1201,receiveWeaponDecompose);
         Gateway.register(1217,receiveWeaponMakeProtect);
         Gateway.register(1219,receiveOutOrbment);
         Gateway.register(1209,receiveHoleOpenData);
         Gateway.register(1211,receiveHoleInlayData);
         Gateway.register(8971,receiveWorldTreasureData);
         Gateway.register(8973,receiveSearchData);
         Gateway.register(5584,receiveWeaponPassCountData);
         Gateway.register(5586,receiveWeaponPassRewardData);
         Gateway.register(1336,receiveBuffData);
         Gateway.register(1338,receiveSelectBuff);
         Gateway.register(1341,receiveSkillData);
         Gateway.register(1343,receiveSelectSkill);
      }
      
      private static function receiveOutOrbment(param1:ByteArray) : void
      {
         var _loc3_:DeityWeaponData = null;
         var _loc5_:PropBaseData = null;
         var _loc4_:Array = null;
         var _loc8_:int = param1.readInt();
         var _loc2_:String = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc6_:String = param1.readUTF();
         switch(_loc8_)
         {
            case 0:
               prompt("卸下成功,星魂石已返还到星魂背包");
               _loc3_ = DeityWeaponControl.getInstance().getDeityWeaponData(_loc6_);
               _loc3_.orbmentList[_loc7_ - 1] = 0;
               _loc5_ = GameData.g_propList.getProp(_loc3_.itemId);
               _loc4_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "specId":_loc6_,
                  "hole":_loc7_,
                  "orbmentId":_loc2_
               });
               ReportLogUtils.send(_loc4_,"putOutOrbment");
               DeityWeaponControl.getInstance().closeOutPanel();
               DeityWeaponControl.getInstance().refreshHoleInlayList();
               SoulControl.getInstance().deityWeaponUpdate();
               SoulControl.getInstance().soulCombatUpdate();
               break;
            case 1:
               prompt("没有镶嵌星魂石");
               break;
            case 2:
               prompt("拆卸道具不足");
               break;
            case 3:
               prompt("星魂背包已满");
               break;
            default:
               prompt("拆卸失败" + _loc8_);
         }
      }
      
      private static function receivePassiveSkill(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Array = [];
         var _loc4_:int = param1.readInt();
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc3_ = param1.readInt();
            _loc2_.push(_loc3_);
            _loc5_++;
         }
         DeityWeaponControl.getInstance().updateSelectPassiveList(_loc2_);
      }
      
      private static function receiveDeityWeaponBagInfo(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc12_:String = null;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc13_:int = 0;
         var _loc10_:Array = null;
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = param1.readInt();
         var _loc11_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc11_)
         {
            _loc12_ = param1.readUTF();
            _loc5_ = param1.readInt();
            _loc2_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc6_ = param1.readInt();
            _loc13_ = param1.readInt();
            _loc10_ = [];
            _loc8_ = 0;
            while(_loc8_ < _loc13_)
            {
               _loc3_ = param1.readInt();
               _loc10_.push(_loc3_);
               _loc8_++;
            }
            if(_loc4_ == 1)
            {
               DeityWeaponControl.getInstance().addDeityWeapon(_loc12_,_loc5_,_loc2_,_loc9_,_loc6_,_loc10_);
            }
            else
            {
               DeityWeaponControl.getInstance().removeDeityWeapon(_loc12_);
            }
            _loc7_++;
         }
         SoulControl.getInstance().deityWeaponUpdate();
      }
      
      private static function receiveWeaponSelectSkill(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readByte();
         var _loc2_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               prompt("学习技能成功");
               DeityWeaponControl.getInstance().closeSelectSkillPanel();
               break;
            case 1:
               prompt("未配带神兵");
               break;
            case 2:
               prompt("学习技能失败");
               break;
            default:
               prompt("学习失败" + _loc4_);
         }
      }
      
      private static function receiveEquipDeityWeapon(param1:ByteArray) : void
      {
         var _loc2_:DeityWeaponData = null;
         var _loc4_:PropBaseData = null;
         var _loc3_:Array = null;
         var _loc8_:int = param1.readShort();
         var _loc5_:String = param1.readUTF();
         var _loc7_:int = param1.readByte();
         var _loc6_:String = param1.readUTF();
         switch(_loc8_)
         {
            case 0:
               prompt("配带成功");
               _loc2_ = DeityWeaponControl.getInstance().getDeityWeaponData(_loc5_);
               _loc4_ = GameData.g_propList.getProp(_loc2_.itemId);
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "specId":_loc5_,
                  "slot":_loc7_,
                  "itemName":_loc4_.name,
                  "itemId":_loc2_.itemId,
                  "isDefault":_loc2_.isDefault,
                  "qualit":_loc2_.quality
               });
               ReportLogUtils.send(_loc3_,"deityWeaponEquip");
               DeityWeaponControl.getInstance().changeWeaponWearSuit(_loc6_,0);
               DeityWeaponControl.getInstance().changeWeaponWearSuit(_loc5_,1);
               SoulControl.getInstance().deityWeaponUpdate();
               SoulControl.getInstance().soulCombatUpdate();
               break;
            case 1:
               prompt("传入值错误");
               break;
            case 2:
               prompt("神兵已经配带到其它武魂身上");
               break;
            case 3:
               prompt("神兵不属于该武魂");
               break;
            case 4:
               prompt("该品质无法配带到这个武魂上");
               break;
            case 5:
               prompt("学习技能失败");
               break;
            case 6:
               prompt("镶嵌星魂石的神兵需要武魂100级才能佩带");
               break;
            default:
               prompt("配带失败" + _loc8_);
         }
      }
      
      private static function receiveWeaponMakeProtect(param1:ByteArray) : void
      {
         var _loc5_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         DeityWeaponControl.getInstance().blueProtect = _loc7_;
         DeityWeaponControl.getInstance().luckBlueProtect = _loc6_;
         DeityWeaponControl.getInstance().luckPurpleProtect = _loc3_;
         DeityWeaponControl.getInstance().purpleProtect = _loc4_;
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "weaponId":_loc5_,
            "luckBlue":_loc6_,
            "blue":_loc7_,
            "luckPurple":_loc3_,
            "purple":_loc4_
         });
         ReportLogUtils.send(_loc2_,"deityWeaponMakeProtect");
         DeityWeaponControl.getInstance().refreshMakeProtect();
      }
      
      private static function receiveWeaponMake(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc7_:int = param1.readShort();
         var _loc5_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc4_:PropBaseData = GameData.g_propList.getProp(_loc5_);
         var _loc2_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         switch(_loc7_)
         {
            case 0:
               prompt("打造成功");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "weaponId":_loc5_,
                  "weaponName":_loc4_.name,
                  "quality":_loc2_,
                  "luckItemId":_loc6_,
                  "costMoney":_loc8_,
                  "account":GameData.me.account.toString(),
                  "createTime":GameData.g_createTime.toString(),
                  "GpLvl":GPControl.getInstance().myGPData.vipLevel,
                  "GpDay":GPControl.getInstance().myGPData.vipDays
               });
               ReportLogUtils.send(_loc3_,"deityWeaponMake");
               DeityWeaponControl.getInstance().makeWeaponSuccess();
               switch(_loc2_ - 96)
               {
                  case 0:
                     _loc4_.quality = 2;
                     break;
                  case 2:
                     _loc4_.quality = 3;
                     break;
                  case 4:
                     _loc4_.quality = 4;
                     break;
                  default:
                     _loc4_.quality = 1;
               }
               AchieveRewardControl.getInstance().openOneInfoPanel(_loc4_);
               break;
            case 1:
               prompt("专属材料不能使用");
               break;
            case 2:
               prompt("材料道具不足");
               break;
            case 3:
               prompt("背包已满");
               break;
            case 4:
               prompt("元宝不足");
               break;
            default:
               prompt("打造失败" + _loc7_);
         }
      }
      
      private static function receiveHoleOpenData(param1:ByteArray) : void
      {
         var _loc3_:DeityWeaponData = null;
         var _loc4_:Array = null;
         var _loc7_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc6_:String = param1.readUTF();
         switch(_loc7_)
         {
            case 0:
               _loc3_ = DeityWeaponControl.getInstance().getDeityWeaponData(_loc6_);
               _loc4_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "success":_loc2_,
                  "openHole":_loc5_,
                  "specId":_loc6_,
                  "weaponId":_loc3_.itemId,
                  "quality":_loc3_.quality,
                  "isWear":_loc3_.isWear,
                  "isDefault":_loc3_.isDefault
               });
               ReportLogUtils.send(_loc4_,"deityWeaponHoleOpen");
               if(_loc2_ == 1)
               {
                  prompt("开孔成功");
                  _loc3_.holeOpenCount = _loc5_;
                  SoulControl.getInstance().deityWeaponUpdate();
               }
               else
               {
                  prompt("你的神兵拼命抵抗，开孔失败，请稍后再试");
               }
               DeityWeaponControl.getInstance().refreshHoleInfo();
               break;
            case 1:
               prompt("开孔石不足");
               break;
            case 2:
               prompt("神兵材料道具不足");
               break;
            case 3:
               prompt("开孔已达最大数量");
               break;
            case 4:
               prompt("武魂需要达到100才能开孔");
               break;
            default:
               prompt("开孔失败" + _loc7_);
         }
      }
      
      private static function receiveHoleInlayData(param1:ByteArray) : void
      {
         var _loc4_:DeityWeaponData = null;
         var _loc5_:Array = null;
         var _loc7_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc6_:String = param1.readUTF();
         switch(_loc7_)
         {
            case 0:
               _loc4_ = DeityWeaponControl.getInstance().getDeityWeaponData(_loc6_);
               _loc4_.orbmentList[_loc3_ - 1] = _loc2_;
               prompt("镶嵌成功");
               _loc5_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "orbmentId":_loc2_,
                  "holeIndex":_loc3_,
                  "specId":_loc6_,
                  "weaponId":_loc4_.itemId,
                  "quality":_loc4_.quality,
                  "isWear":_loc4_.isWear,
                  "isDefault":_loc4_.isDefault
               });
               ReportLogUtils.send(_loc5_,"deityWeaponHoleInlay");
               DeityWeaponControl.getInstance().refreshHoleInlayList();
               SoulControl.getInstance().deityWeaponUpdate();
               SoulControl.getInstance().soulCombatUpdate();
               NewOrbmentControl.getInstance().openStonePanel();
               NewOrbmentControl.getInstance().closeStonePanel();
               break;
            case 1:
               prompt("当前孔位未开启");
               break;
            case 2:
               prompt("星魂石不存在");
               break;
            case 3:
               prompt("已镶嵌星魂石");
               break;
            case 4:
               prompt("武魂需要达到100级才能镶嵌");
               break;
            default:
               prompt("镶嵌失败" + _loc7_);
         }
      }
      
      private static function receiveWeaponDecompose(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc7_:int = param1.readShort();
         var _loc4_:String = param1.readUTF();
         var _loc6_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc5_:PropBaseData = GameData.g_propList.getProp(_loc6_);
         switch(_loc7_)
         {
            case 0:
               prompt("分解成功");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "weaponId":_loc6_,
                  "weaponName":_loc5_.name,
                  "quality":_loc2_,
                  "specId":_loc4_
               });
               ReportLogUtils.send(_loc3_,"deityWeaponDecompose");
               DeityWeaponControl.getInstance().decomposeWeaponSuccess(_loc4_);
               break;
            case 1:
               prompt("道具不存在");
               break;
            case 2:
               prompt("神兵已配带");
               break;
            case 3:
               prompt("极神兵不能分解");
               break;
            case 4:
               prompt("背包已满");
               break;
            case 5:
               prompt("分解失败");
               break;
            case 6:
               prompt("神兵已镶嵌星魂石");
               break;
            default:
               prompt("分解失败" + _loc7_);
         }
      }
      
      private static function receiveWorldTreasureData(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         WorldTreasureControl.getInstance().adventureId = _loc4_;
         WorldTreasureControl.getInstance().showStory = _loc5_;
         WorldTreasureControl.getInstance().searchCount = _loc3_;
         WorldTreasureControl.getInstance().updatePanel();
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "adventrueId":_loc4_,
            "showStory":_loc5_,
            "searchCount":_loc3_
         });
         ReportLogUtils.send(_loc2_,"worldTreasureInfo");
      }
      
      private static function receiveSearchData(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:String = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               prompt("探索成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "adventrueId":_loc3_,
                  "ret":_loc4_
               });
               ReportLogUtils.send(_loc2_,"worldTreasureSearch");
               break;
            case 1:
               prompt("探索失败，次数不足");
               break;
            case 2:
               prompt("通关远航剧情副本“大漠孤烟”-“神兵之谜”后才能进入");
               break;
            default:
               prompt("打造失败" + _loc4_);
         }
         if(_loc4_ != 0)
         {
            WorldTreasureControl.getInstance().updatePanel();
         }
      }
      
      private static function receiveWeaponPassCountData(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         WorldTreasureControl.getInstance().weaponPassCount = _loc3_;
         WorldTreasureControl.getInstance().weaponPassReward = _loc4_;
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "count":_loc3_,
            "status":_loc4_
         });
         ReportLogUtils.send(_loc2_,"weaponPassData");
         RoomControl.getInstance().updateWeaponPass();
      }
      
      private static function receiveWeaponPassRewardData(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               prompt("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "ret":_loc3_
               });
               ReportLogUtils.send(_loc2_,"weaponPassRewardGet");
               WorldTreasureControl.getInstance().weaponPassReward = 1;
               RoomControl.getInstance().updateWeaponPass();
               break;
            case 1:
               prompt("进度未完成");
               break;
            case 2:
               prompt("已领取奖励");
               break;
            case 3:
               prompt("背包已满");
               break;
            default:
               prompt("领取失败" + _loc3_);
         }
      }
      
      private static function receiveBuffData(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = param1.readInt();
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = param1.readInt();
            _loc2_.push(_loc4_);
            _loc5_++;
         }
         if(_loc2_.length > 0)
         {
            WorldTreasureControl.getInstance().openBuffSelectPanel(_loc2_);
         }
      }
      
      private static function receiveSelectBuff(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:String = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               prompt("使用成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "adventrueId":GameData.me.mapID,
                  "buffId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"buffSelect");
               WorldTreasureControl.getInstance().closeBuffSelectPanel();
               break;
            case 1:
               prompt("使用失败，Buff不存在");
               break;
            default:
               prompt("使用失败" + _loc4_);
         }
      }
      
      private static function receiveSkillData(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = param1.readInt();
         var _loc6_:String = param1.readUTF();
         var _loc5_:int = param1.readInt();
         var _loc8_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            _loc3_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc8_.push([_loc3_,_loc4_]);
            _loc7_++;
         }
         if(_loc8_.length > 0)
         {
            WorldTreasureControl.getInstance().openSkillSelectPanel(_loc8_,_loc2_,_loc6_);
         }
      }
      
      private static function receiveSelectSkill(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc2_:String = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               prompt("选择成功");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "adventrueId":GameData.me.mapID,
                  "skillId":_loc2_
               });
               ReportLogUtils.send(_loc3_,"buffSelect");
               WorldTreasureControl.getInstance().closeSkillSelectPanel();
               break;
            case 1:
               prompt("使用失败，技能不存在");
               break;
            case 2:
               prompt("请继续为成员选择技能");
               break;
            default:
               prompt("使用失败" + _loc4_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

