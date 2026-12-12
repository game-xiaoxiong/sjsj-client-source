package net.protocol.goods
{
   import cfg.Global;
   import control.MoneyControl;
   import control.QuickKeyControl;
   import control.SoulChoice.SoulChoiceControl;
   import control.data.DataBackpackControl;
   import control.data.DataEquipmentControl;
   import control.gp.GPControl;
   import control.pass.PassControl;
   import control.ui.ChatControl;
   import data.DataChatMsg;
   import data.GameData;
   import data.ServerList;
   import data.passData.PassData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.soul.SoulModel;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import func.chuochuowo.changeAbility.ChangeAbilityModule;
   import func.chuochuowo.changeEnhance.ChangeEnhanceControl;
   import func.expedTreeman.ExpedTreemanControl;
   import func.fashionRoom.FashionDataControl;
   import func.fashionRoom.FashionRoomControl;
   import func.hunterCard.HunterCardControl;
   import func.kingdom.KingdomModule;
   import func.luckySoul.LuckySoulControl;
   import func.shootGame.ShootGameControl;
   import func.traveler.TravelerControll;
   import net.Gateway;
   import ui.backpack.BackpackControl;
   import ui.prompt.PromptControl;
   import ui.sceneMovie.ItemToBackpack;
   import ui.shortcut.ShortcutControl;
   import ui.soul.SoulControl;
   import ui.soul.soulInfo.weaponSoul.SoulTreasureControl;
   import ui.topButton.TopButtonControl;
   import uiComponent.grid.F_absGrid;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   import utils.SoulGoodsLogUtils;
   import utils.StringUtil;
   
   public class GoodsCallback
   {
      
      public function GoodsCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1033,receiveAllGoods);
         Gateway.register(1036,receiveCreateItem);
         Gateway.register(1039,receiveSetItem);
         Gateway.register(1035,receiveDelItem);
         Gateway.register(1037,receiveEquipItem);
         Gateway.register(1038,receiveUnEquipItem);
         Gateway.register(1050,receiveItemCD);
         Gateway.register(1060,receiveUseItemResult);
         Gateway.register(1040,receiveExtendBag);
         Gateway.register(1110,receiveSoulFragSynth);
         Gateway.register(1068,receiveAllGoodsInfo);
         Gateway.register(1069,receiveGoodsHandler);
         Gateway.register(1070,receiveGoodsNumChange);
         Gateway.register(1095,receiveModifQuality);
         Gateway.register(8530,receiveRecoupData);
         Gateway.register(8532,receiveRecoupRewardRes);
      }
      
      private static function receiveIndebtData(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         MoneyControl.getInstance().indebtLogList = [];
         var _loc2_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc2_)
         {
            _loc9_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc5_ = param1.readInt();
            _loc7_ = param1.readInt();
            MoneyControl.getInstance().indebtLogList[_loc6_] = [_loc9_,_loc4_,_loc5_,_loc7_];
            _loc6_++;
         }
         MoneyControl.getInstance().indebtLogList.sort(compare);
         MoneyControl.getInstance().indebt = _loc8_;
         MoneyControl.getInstance().totalIndebt = _loc3_;
         if(BackpackControl.getInstance().getBackpack() && BackpackControl.getInstance().getBackpack().isPopUp)
         {
         }
      }
      
      private static function compare(param1:Array, param2:Array) : int
      {
         return param2[0] - param1[0];
      }
      
      private static function receiveIndebtDataReport(param1:ByteArray) : void
      {
         var _loc5_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc3_:int = -param1.readInt();
         var _loc4_:Date = new Date();
         _loc4_.setTime(_loc7_ * 1000);
         var _loc8_:String = _loc4_.fullYear.toString() + "年" + (_loc4_.month + 1).toString() + "月" + _loc4_.date.toString() + "日" + _loc4_.hours + "时" + _loc4_.minutes + "分" + _loc4_.seconds + "秒";
         var _loc2_:Array = new Array({
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "server":CommonUtils.getServerDesc(),
            "total":_loc5_.toString(),
            "left":_loc6_.toString(),
            "time":_loc8_,
            "charge":_loc3_.toString()
         });
         ReportLogUtils.send(_loc2_,"indebtChargeLog");
      }
      
      private static function receiveAllGoodsInfo(param1:ByteArray) : void
      {
         var _loc5_:String = null;
         var _loc6_:PropBaseData = null;
         var _loc2_:Array = null;
         _loc2_ = null;
         var _loc8_:int = int(param1.length);
         var _loc3_:Array = [];
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:String = "";
         var _loc10_:String = "";
         var _loc11_:String = "";
         var _loc7_:int = 0;
         while(_loc4_-- > 0)
         {
            _loc5_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc6_ = ByteArrayUtils.readGoodsInfo(param1,_loc5_);
            GameData.g_goodsList.addItem(_loc5_,_loc6_);
            if(checkSoulIsError(_loc6_))
            {
               _loc3_.push(_loc6_.specId);
            }
            if(_loc6_.ItemKind2 == 16 && _loc6_.quality >= 3)
            {
               _loc9_ += SoulGoodsLogUtils.createSoulData(_loc6_);
               _loc7_++;
            }
            if(_loc6_.id == 37 || _loc6_.id == 37 || _loc6_.id == 38 || _loc6_.id == 39 || _loc6_.id == 40 || _loc6_.id == 41 || _loc6_.id == 12037 || _loc6_.id == 12047 || _loc6_.id == 12055)
            {
               if(_loc6_.curHeapNum >= 999)
               {
                  _loc10_ += _loc6_.id + ":" + _loc6_.curHeapNum + "+" + _loc5_ + ":" + _loc6_.index + "|";
               }
            }
            if(_loc6_.id == 36 || _loc6_.id == 42 || _loc6_.id == 12058)
            {
               if(_loc6_.curHeapNum >= 99)
               {
                  _loc10_ += _loc6_.id + ":" + _loc6_.curHeapNum + "+" + _loc5_ + ":" + _loc6_.index + "|";
               }
            }
            if(_loc6_.id == 12056 || _loc6_.id == 12057)
            {
               if(_loc6_.curHeapNum >= 300)
               {
                  _loc10_ += _loc6_.id + ":" + _loc6_.curHeapNum + "+" + _loc5_ + ":" + _loc6_.index + "|";
               }
            }
            if(_loc6_.id == 18155 && _loc6_.curHeapNum >= 2)
            {
               _loc10_ += _loc6_.id + ":" + _loc6_.curHeapNum + "+" + _loc5_ + ":" + _loc6_.index + "|";
            }
            if(_loc6_.curHeapNum > 2000)
            {
               _loc11_ += _loc6_.id + ":" + _loc6_.curHeapNum + "+" + _loc5_ + ":" + _loc6_.index + "|";
            }
            if((_loc6_.id == 12057 || _loc6_.id == 12058) && _loc6_.curHeapNum >= 10)
            {
               _loc2_ = new Array({
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "server":CommonUtils.getServerDesc(),
                  "itemId":_loc6_.id,
                  "itemNum":_loc6_.curHeapNum
               });
               ReportLogUtils.send(_loc2_,"checkPropNumLog");
               SoulGoodsLogUtils.createSendData(_loc9_,_loc7_);
            }
         }
         _loc2_ = new Array({
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "server":CommonUtils.getServerDesc(),
            "checkProp":_loc10_,
            "prop":_loc11_
         });
         ReportLogUtils.send(_loc2_,"checkPropNumLog");
         SoulGoodsLogUtils.createSendData(_loc9_,_loc7_);
         if(_loc3_.length > 0)
         {
            Send.requestChangeQuality(_loc3_);
         }
         Send.requestRecoupData();
      }
      
      private static function receiveModifQuality(param1:ByteArray) : void
      {
         var _loc3_:String = null;
         var _loc4_:PropBaseData = null;
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc2_-- > 0)
         {
            _loc3_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc4_ = GameData.g_goodsList.getItem(_loc3_);
            if(_loc4_)
            {
               _loc4_.soulBallQuality = 98;
            }
         }
      }
      
      private static function checkSoulIsError(param1:PropBaseData) : Boolean
      {
         var _loc2_:int = 0;
         if(param1.ItemKind2 != 16)
         {
            return false;
         }
         if(param1.soulBallQuality == 98)
         {
            return false;
         }
         if(param1.itemId == 10046)
         {
            _loc2_ = int(StringUtil.extractStringToIntArray(param1.specId,":")[0]);
            if(_loc2_ >= 1396548000 && _loc2_ <= 1396623600)
            {
               return true;
            }
         }
         return false;
      }
      
      private static function receiveRecoupData(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         if(_loc2_ == 0)
         {
            checkBagShouldRecoup();
         }
      }
      
      private static function checkBagShouldRecoup() : void
      {
         var _loc1_:Array = GameData.g_goodsList.getAllItemsByItemId(10045);
         for each(var _loc2_:PropBaseData in _loc1_)
         {
            if(checkOneItemShouldRecoup(_loc2_))
            {
               Send.requestRecoupReward(_loc2_.specId,1);
               return;
            }
         }
         Send.requestRecoupReward("",2);
      }
      
      private static function checkOneItemShouldRecoup(param1:PropBaseData) : Boolean
      {
         if(param1.awakeLevel >= 4)
         {
            return true;
         }
         if(param1.awakeLevel == 3)
         {
            if(int(param1.awakeBallList[2]) > 0 || int(param1.awakeBallList[3]) > 0)
            {
               return true;
            }
         }
         return false;
      }
      
      private static function receiveRecoupRewardRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         BackpackControl.getInstance().showHint(_loc2_);
      }
      
      private static function receiveGoodsByUID(param1:ByteArray) : void
      {
         var _loc3_:String = null;
         var _loc4_:PropBaseData = null;
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc2_-- > 0)
         {
            _loc3_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc4_ = ByteArrayUtils.readGoodsInfo(param1);
            GameData.g_goodsList.addItem(_loc3_,_loc4_);
         }
      }
      
      private static function receiveGoodsByItemId(param1:ByteArray) : void
      {
         var _loc4_:String = null;
         var _loc5_:PropBaseData = null;
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc3_-- > 0)
         {
            _loc4_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc5_ = ByteArrayUtils.readGoodsInfo(param1);
            GameData.g_goodsList.addItem(_loc4_,_loc5_);
         }
      }
      
      private static function receiveGoodsHandler(param1:ByteArray) : void
      {
         var _loc7_:PropBaseData = null;
         var _loc9_:PropBaseData = null;
         var _loc2_:int = 0;
         var _loc10_:String = null;
         var _loc3_:Array = null;
         var _loc11_:String = null;
         _loc3_ = null;
         var _loc5_:PropBaseData = null;
         var _loc8_:String = null;
         _loc3_ = null;
         var _loc6_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc4_:String = ByteArrayUtilsForRead.readUTF(param1);
         switch(_loc6_ - 1)
         {
            case 0:
            case 2:
               _loc7_ = ByteArrayUtils.readGoodsInfo(param1);
               _loc9_ = GameData.g_goodsList.getItem(_loc4_);
               _loc2_ = 0;
               if(_loc9_)
               {
                  _loc2_ = int(_loc9_.quality);
               }
               GameData.g_goodsList.addItem(_loc4_,_loc7_);
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("updatePackNum",_loc7_.itemId));
               if(TopButtonControl.getInstance().openTraveler == true)
               {
                  if(_loc7_ && _loc7_.soulBallLv >= 50 && _loc7_.soulBallLv <= 60 && _loc7_.iTraveler == 0)
                  {
                     TravelerControll.instance.onShowTravelerPanel(2,_loc7_.index,_loc7_);
                  }
               }
               if(_loc7_.ItemKind2 == 16)
               {
                  if(_loc7_.quality == 4 && _loc2_ != _loc7_.quality)
                  {
                     _loc10_ = "开宝箱";
                     if(_loc9_)
                     {
                        _loc10_ = "突破";
                     }
                     else if(LuckySoulControl.getInstance().checkOpenPanel())
                     {
                        _loc10_ = "天降武魂";
                     }
                     else if(ExpedTreemanControl.getInatance().checkOpenExchangePanel())
                     {
                        _loc10_ = "兑换";
                     }
                     _loc3_ = new Array({
                        "lineId":ServerList.lineId,
                        "pid":GameData.me.id.toString(),
                        "name":GameData.me.name,
                        "time":CommonUtils.getTimeDesc(),
                        "server":CommonUtils.getServerDesc(),
                        "num":1,
                        "soulName":_loc7_.itemId + "|" + _loc7_.name + "|" + _loc7_.specId,
                        "way":_loc10_,
                        "account":GameData.me.account.toString(),
                        "createTime":GameData.g_createTime.toString(),
                        "GpLvl":GPControl.getInstance().myGPData.vipLevel,
                        "GpDay":GPControl.getInstance().myGPData.vipDays
                     });
                     ReportLogUtils.send(_loc3_,"jiSoulGet");
                  }
                  if(_loc7_.deityWeaponPassiveSkillId > 0)
                  {
                     Global.g_LocalEvents.dispatchEvent(new LocalEvent("Soul_Skill_Change"));
                  }
                  if(SoulModel.getInstance().curShowSoul)
                  {
                     if(_loc7_.itemId == SoulModel.getInstance().curShowSoul.ball.itemId)
                     {
                        SoulControl.getInstance().updateSoulAttr(false);
                     }
                  }
               }
               else if(_loc7_.ItemKind1 == 24)
               {
                  if(_loc6_ == 1)
                  {
                     _loc11_ = _loc7_.soulTreasureShow.Name + "|" + _loc7_.itemId + "|" + _loc7_.specId;
                     _loc3_ = new Array({
                        "lineId":ServerList.lineId,
                        "pid":GameData.me.id.toString(),
                        "name":GameData.me.name,
                        "time":CommonUtils.getTimeDesc(),
                        "server":CommonUtils.getServerDesc(),
                        "treasureLvl":_loc7_.treasureLevel * 10 + "级",
                        "typeAndQuality":_loc7_.name,
                        "num":1,
                        "treasureName":_loc11_
                     });
                     ReportLogUtils.send(_loc3_,"treasureGet");
                  }
               }
               break;
            case 1:
               _loc5_ = GameData.g_goodsList.getItem(_loc4_);
               GameData.g_goodsList.deleteItem(_loc4_);
               if(_loc5_)
               {
                  if(_loc5_.ItemKind2 == 16)
                  {
                     if(_loc5_.quality == 4)
                     {
                        _loc8_ = "";
                        if(_loc5_.soulRebirth > 0)
                        {
                           _loc8_ = "转·";
                        }
                        _loc3_ = new Array({
                           "lineId":ServerList.lineId,
                           "pid":GameData.me.id.toString(),
                           "name":GameData.me.name,
                           "time":CommonUtils.getTimeDesc(),
                           "server":CommonUtils.getServerDesc(),
                           "server":CommonUtils.getServerDesc(),
                           "num":1,
                           "soulLevel":_loc5_.soulBallLv,
                           "soulName":_loc5_.itemId + "|" + _loc8_ + _loc5_.name + "|" + _loc5_.specId,
                           "way":"出售"
                        });
                        ReportLogUtils.send(_loc3_,"jiSoulSell");
                     }
                  }
                  Global.g_LocalEvents.dispatchEvent(new LocalEvent("updatePackNum",_loc5_.itemId));
               }
         }
      }
      
      private static function receiveGoodsNumChange(param1:ByteArray) : void
      {
         var _loc2_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:PropBaseData = GameData.g_goodsList.getItem(_loc2_);
         if(_loc3_)
         {
            _loc3_.curHeapNum = _loc4_;
            BackpackControl.getInstance().initAllIcons(false);
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("updatePackNum",_loc3_.itemId));
            if(_loc3_.ItemKind1 == 2)
            {
               QuickKeyControl.getInstance().updatePropsCountInQuickKeys();
            }
         }
         else
         {
            PromptControl.getInstance().debugText("收到背包物品数量更改，但物品不存在");
         }
      }
      
      private static function receiveAllGoods(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedByte(param1));
         switch(_loc2_ - 1)
         {
            case 0:
               receiveBackpackGoods(param1);
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("RECEIVE_BACKPACK_INFO"));
               break;
            case 1:
               receiveEquipmentGoods(param1);
               break;
            case 4:
               receiveFashionShow(param1);
               break;
            case 5:
               receiveTreasure(param1);
         }
      }
      
      private static function receiveEquipmentGoods(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:String = null;
         var _loc2_:int = int(param1.readUnsignedShort());
         var _loc5_:int = int(param1.readUnsignedShort());
         var _loc6_:DataEquipmentControl = DataEquipmentControl.getInstance();
         _loc6_.clearAllStation();
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            _loc3_ = int(param1.readUnsignedShort());
            _loc7_ = param1.readUTF();
            _loc6_.addProp(_loc3_,_loc7_);
            _loc4_++;
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("player_suit_equip_change"));
      }
      
      private static function receiveBackpackGoods(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:String = null;
         var _loc2_:int = int(param1.readUnsignedShort());
         var _loc5_:int = int(param1.readUnsignedShort());
         var _loc6_:DataBackpackControl = DataBackpackControl.getInstance();
         _loc6_.clearAllStation();
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            _loc3_ = int(param1.readUnsignedShort());
            _loc7_ = param1.readUTF();
            _loc6_.addProp(_loc3_,_loc7_);
            _loc4_++;
         }
         _loc6_.maxItemNum = _loc2_;
         _loc6_.curItemNum = _loc5_;
         BackpackControl.getInstance().initAllIcons(true);
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("updatePackNum"));
      }
      
      private static function receiveFashionShow(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:String = null;
         var _loc2_:int = int(param1.readUnsignedShort());
         var _loc5_:int = int(param1.readUnsignedShort());
         var _loc6_:FashionDataControl = FashionDataControl.getInstance();
         _loc6_.clearAllStation();
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            _loc3_ = int(param1.readUnsignedShort());
            _loc7_ = param1.readUTF();
            _loc6_.addProp(_loc3_,_loc7_);
            _loc4_++;
         }
         _loc6_.maxItemNum = _loc2_;
         _loc6_.curItemNum = _loc5_;
         FashionRoomControl.getInstance().initAllIcons(true);
      }
      
      private static function receiveTreasure(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:String = null;
         var _loc2_:int = int(param1.readUnsignedShort());
         var _loc5_:int = int(param1.readUnsignedShort());
         var _loc6_:SoulTreasureControl = SoulTreasureControl.getInstance;
         _loc6_.clearAllStation();
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            _loc3_ = int(param1.readUnsignedShort());
            _loc7_ = param1.readUTF();
            _loc6_.addProp(_loc3_,_loc7_);
            _loc4_++;
         }
         _loc6_.maxCount = _loc2_;
         _loc6_.curCount = _loc5_;
         SoulTreasureControl.getInstance.updateMainPanle();
      }
      
      private static function receiveCreateItem(param1:ByteArray) : void
      {
         var _loc7_:PropBaseData = null;
         var _loc8_:DataChatMsg = null;
         var _loc6_:F_absGrid = null;
         var _loc5_:Boolean = param1.readBoolean();
         var _loc3_:int = int(param1.readUnsignedByte());
         var _loc2_:int = param1.readInt();
         if(_loc3_ == 1)
         {
            _loc7_ = DataBackpackControl.getInstance().getPropDataBySubType(_loc2_);
         }
         else
         {
            if(_loc3_ != 5)
            {
               return;
            }
            _loc7_ = FashionDataControl.getInstance().getPropByItemId(_loc2_);
         }
         if(!_loc7_)
         {
            PromptControl.getInstance().debugText("收到新物品，但物品在配置中不存在",1);
            return;
         }
         var _loc4_:int = param1.readInt();
         if(_loc5_ && !KingdomModule.getInstance().isOpen())
         {
            _loc8_ = new DataChatMsg();
            _loc8_.channelId = 5;
            _loc8_.goodsArr[0] = _loc7_;
            _loc8_.msgStr = "获得[" + _loc7_.name + "]";
            if(_loc4_ > 1)
            {
               _loc8_.msgStr += "x" + _loc4_;
            }
            ChatControl.getInstance().addChatMsg(_loc8_);
            if(_loc3_ == 1 && !ShootGameControl.getInstance().HIDE_MSG)
            {
               ItemToBackpack.getInstance().addItem(_loc7_.icon);
            }
            else if(_loc3_ == 5)
            {
            }
         }
         if(_loc3_ == 1)
         {
            if(_loc7_.ItemKind1 == 2 && (_loc7_.ItemKind2 == 19 || _loc7_.ItemKind2 == 50) && !QuickKeyControl.IsForbiddenQuick(_loc7_.itemId))
            {
               if(!QuickKeyControl.getInstance().checkInside(_loc7_.itemId))
               {
                  _loc6_ = ShortcutControl.getInstance().getShortcutView().getFirstEmptyItemGrid();
                  if(_loc6_)
                  {
                     QuickKeyControl.getInstance().addToKeyFromBackpack(_loc6_.gridID,_loc7_.index,false);
                  }
               }
            }
         }
      }
      
      private static function receiveSetItem(param1:ByteArray) : void
      {
         var _loc5_:PropBaseData = null;
         _loc5_ = null;
         var _loc3_:int = int(param1.readUnsignedByte());
         var _loc6_:int = int(param1.readUnsignedByte());
         var _loc2_:int = int(param1.readUnsignedShort());
         var _loc4_:String = param1.readUTF();
         switch(_loc3_ - 1)
         {
            case 0:
               DataBackpackControl.getInstance().addProp(_loc2_,_loc4_);
               _loc5_ = GameData.g_goodsList.getItem(_loc4_);
               if(_loc5_.id == 22050)
               {
                  Send.useRenew(_loc5_.index);
               }
               if(_loc5_.autoUse == 1)
               {
                  Send.useRenew(_loc5_.index);
               }
               if(_loc6_ > 0)
               {
                  DataBackpackControl.getInstance().curItemNum++;
               }
               BackpackControl.getInstance().initAllIcons(true);
               QuickKeyControl.getInstance().updatePropsCountInQuickKeys();
               break;
            case 4:
               FashionDataControl.getInstance().addProp(_loc2_,_loc4_);
               if(_loc6_ > 0)
               {
                  FashionDataControl.getInstance().curItemNum++;
               }
               FashionRoomControl.getInstance().initAllIcons(true);
               break;
            case 5:
               SoulTreasureControl.getInstance.addProp(_loc2_,_loc4_);
               if(_loc6_ > 0)
               {
                  SoulTreasureControl.getInstance.curCount++;
               }
               SoulTreasureControl.getInstance.updateMainPanle();
         }
         _loc5_ = GameData.g_goodsList.getItem(_loc4_);
         if(_loc5_)
         {
            if(_loc6_)
            {
               if(_loc5_.ItemKind1 == 17 && (_loc5_.ItemKind2 == 103 || _loc5_.ItemKind2 == 105 || _loc5_.ItemKind2 == 106))
               {
                  KingdomModule.getInstance().useBgItem(_loc5_.index,_loc5_.itemId);
                  return;
               }
            }
         }
      }
      
      private static function receiveDelItem(param1:ByteArray) : void
      {
         var _loc2_:int = int(param1.readUnsignedByte());
         var _loc4_:int = int(param1.readUnsignedByte());
         var _loc3_:int = int(param1.readUnsignedShort());
         var _loc5_:int = int(param1.readUnsignedShort());
         switch(_loc4_ - 1)
         {
            case 0:
               if(_loc5_ == 0)
               {
                  DataBackpackControl.getInstance().delProp(_loc3_);
                  DataBackpackControl.getInstance().curItemNum--;
               }
               BackpackControl.getInstance().initAllIcons(true);
               QuickKeyControl.getInstance().updatePropsCountInQuickKeys();
               break;
            case 4:
               if(_loc5_ == 0)
               {
                  FashionDataControl.getInstance().delProp(_loc3_);
                  FashionDataControl.getInstance().curItemNum--;
               }
               FashionRoomControl.getInstance().initAllIcons(true);
               break;
            case 5:
               if(_loc5_ == 0)
               {
                  SoulTreasureControl.getInstance.delProp(_loc3_);
                  SoulTreasureControl.getInstance.curCount--;
               }
               SoulTreasureControl.getInstance.updateMainPanle();
         }
      }
      
      private static function receiveEquipItem(param1:ByteArray) : void
      {
         var _loc3_:PropBaseData = null;
         var _loc7_:PropBaseData = null;
         var _loc2_:int = int(param1.readUnsignedByte());
         var _loc5_:int = int(param1.readUnsignedShort());
         var _loc6_:int = int(param1.readUnsignedByte());
         var _loc4_:int = int(param1.readUnsignedByte());
         if(_loc2_ == 1)
         {
            _loc3_ = FashionDataControl.getInstance().getProp(_loc5_);
            _loc7_ = DataEquipmentControl.getInstance().getProp(_loc6_);
            if(_loc3_)
            {
               FashionDataControl.getInstance().delProp(_loc5_);
               _loc3_.index = _loc6_;
               DataEquipmentControl.getInstance().addProp(_loc6_,_loc3_.specId);
            }
            if(_loc7_)
            {
               _loc7_.index = _loc5_;
               FashionDataControl.getInstance().addProp(_loc5_,_loc7_.specId);
            }
            else
            {
               FashionDataControl.getInstance().curItemNum--;
            }
            FashionRoomControl.getInstance().initAllIcons(true);
            FashionDataControl.getInstance().changeEquipedProp(_loc3_,true);
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("player_suit_equip_change"));
         }
      }
      
      private static function receiveUnEquipItem(param1:ByteArray) : void
      {
         var _loc3_:PropBaseData = null;
         var _loc7_:PropBaseData = null;
         var _loc2_:int = int(param1.readUnsignedByte());
         var _loc5_:int = int(param1.readUnsignedShort());
         var _loc6_:int = int(param1.readUnsignedByte());
         var _loc4_:int = int(param1.readUnsignedByte());
         if(_loc2_ == 1)
         {
            _loc3_ = DataEquipmentControl.getInstance().getProp(_loc5_);
            _loc7_ = FashionDataControl.getInstance().getProp(_loc6_);
            if(_loc3_)
            {
               DataEquipmentControl.getInstance().delProp(_loc5_);
               _loc3_.index = _loc6_;
               FashionDataControl.getInstance().addProp(_loc6_,_loc3_.specId);
            }
            if(_loc7_)
            {
               PromptControl.getInstance().debugText("警告：脱下时装时，目标背包格子上有物品",1);
            }
            FashionDataControl.getInstance().changeEquipedProp(_loc3_,false);
            FashionRoomControl.getInstance().initAllIcons(true);
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("player_suit_equip_change"));
         }
      }
      
      private static function receiveItemCD(param1:ByteArray) : void
      {
         var _loc3_:int = int(param1.readUnsignedShort());
         var _loc2_:int = param1.readInt();
         var _loc4_:int = int(DataBackpackControl.getInstance().getProp(_loc3_).itemId);
         DataBackpackControl.getInstance().addNewCD(_loc4_,true,_loc2_);
         PromptControl.getInstance().autoDestroyText("物品尚未冷却");
      }
      
      private static function getPropBackPack(param1:int) : int
      {
         switch(param1)
         {
            case 18164:
            case 18165:
            case 12203:
            case 12204:
            case 12205:
            case 12206:
            case 12207:
               break;
            default:
               return 1;
         }
         return 3;
      }
      
      private static function receiveUseItemResult(param1:ByteArray) : void
      {
         var _loc7_:PropBaseData = null;
         var _loc11_:Array = null;
         var _loc4_:String = null;
         var _loc15_:Array = null;
         var _loc13_:int = 0;
         var _loc16_:PropBaseData = null;
         var _loc8_:PassData = null;
         var _loc2_:Boolean = false;
         var _loc12_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:int = param1.readInt();
         var _loc10_:int = param1.readInt();
         var _loc9_:int = param1.readShort();
         var _loc6_:int = param1.readInt();
         if(_loc9_ != 1)
         {
            _loc7_ = GameData.g_propList.getProp(_loc10_);
            if(!_loc7_)
            {
               return;
            }
            if(_loc7_.usePanel)
            {
               PromptControl.getInstance().autoDestroyText("使用成功");
               return;
            }
            if(_loc10_ == 12154)
            {
               HunterCardControl.getInstance().showRewardDialog();
            }
            if(_loc10_ == 12211 || _loc10_ == 12219 || _loc10_ == 12220 || _loc10_ == 12221 || _loc10_ == 12250)
            {
               PromptControl.getInstance().autoDestroyText("替换成功");
               ChangeAbilityModule.getInstance().closePanel();
            }
            if(_loc10_ == 12217)
            {
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("SOUL_LIST_CHANGED"));
               PromptControl.getInstance().autoDestroyText("降级成功");
               SoulChoiceControl.getInstance().closePanel();
            }
            if(_loc10_ == 18337 || _loc10_ == 18404 || _loc10_ == 18779)
            {
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("SOUL_LIST_CHANGED"));
               PromptControl.getInstance().autoDestroyText("升级成功");
               SoulChoiceControl.getInstance().closePanel();
            }
            if(_loc10_ == 710001 || _loc10_ == 550000 || _loc10_ >= 410000 && _loc10_ <= 410009)
            {
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("SOUL_LIST_CHANGED"));
               PromptControl.getInstance().autoDestroyText("激活成功");
               SoulChoiceControl.getInstance().closePanel();
            }
            if(getPropBackPack(_loc10_) == 3)
            {
               PromptControl.getInstance().autoDestroyText("异宝物品请在兵营异宝背包中查看");
            }
            if(_loc7_.ItemKind1 == 7 && _loc7_.ItemKind2 == 21)
            {
               _loc11_ = PropFitData(_loc7_).descString;
               if(_loc10_ == 12076 || _loc10_ == 12077)
               {
                  PromptControl.getInstance().autoDestroyText("获得星魂碎片x" + int(_loc11_) * _loc6_);
               }
               else if(_loc10_ >= 800028 && _loc10_ <= 800033)
               {
                  PromptControl.getInstance().autoDestroyText("获得表情【" + _loc7_.name + "x1】");
               }
               else
               {
                  _loc4_ = "";
                  for each(var _loc14_:String in _loc11_)
                  {
                     _loc15_ = _loc14_.split(",");
                     if(_loc15_.length == 2)
                     {
                        _loc13_ = int(_loc15_[0]);
                        _loc16_ = GameData.g_propList.getProp(_loc13_);
                        if(_loc16_ && (_loc16_.ItemKind2 == 42 || _loc16_.ItemKind2 == 41))
                        {
                           _loc4_ += "【" + _loc16_.name + "】x" + _loc15_[1] * _loc6_ + ", ";
                        }
                     }
                  }
                  if(_loc4_ != "")
                  {
                     PromptControl.getInstance().autoDestroyText(_loc4_);
                  }
               }
            }
            if(_loc7_.ItemKind1 == 21)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("获得：" + _loc7_.name);
            }
            if(_loc7_.ItemKind2 == 228)
            {
               PromptControl.getInstance().autoDestroyText("替换成功");
               ChangeEnhanceControl.getInstance().closePanel();
            }
            _loc8_ = PassControl.getInstance().cachePassData;
            if(_loc9_ == 0 && _loc8_)
            {
               _loc2_ = true;
               _loc5_ = 0;
               while(_loc5_ < _loc8_.useItemList.length)
               {
                  _loc12_ = _loc8_.useItemList[_loc5_];
                  if(_loc12_[0] == _loc10_)
                  {
                     _loc2_ = false;
                     _loc12_[1] += _loc6_;
                     break;
                  }
                  _loc5_++;
               }
               if(_loc2_)
               {
                  _loc8_.useItemList.push([_loc10_,_loc6_]);
               }
            }
         }
         else
         {
            if(_loc10_ == 640021)
            {
               SoulChoiceControl.getInstance().itemGmTxtBtnEnabled();
            }
            if(getPropBackPack(_loc10_) == 1)
            {
               PromptControl.getInstance().autoDestroyText("使用失败，需要去对应的系统中使用");
            }
            else if(getPropBackPack(_loc10_) == 3)
            {
               PromptControl.getInstance().autoDestroyText("使用失败，有可能异宝背包满");
            }
         }
      }
      
      private static function receiveExtendBag(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readByte(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_ - 1)
         {
            case 0:
               DataBackpackControl.getInstance().maxItemNum = _loc2_;
               BackpackControl.getInstance().initAllIcons(false);
               break;
            case 4:
               FashionDataControl.getInstance().maxItemNum = _loc2_;
               FashionRoomControl.getInstance().initAllIcons(false);
         }
      }
      
      private static function receiveSoulFragSynth(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("合成成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("碎片不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("不是武魂碎片");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("碎片数量不够");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("材料背包满");
         }
      }
   }
}

