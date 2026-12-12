package net.protocol.kingdom
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.HintTextControl;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import func.kingdom.KingdomModule;
   import func.kingdom.PlayerKingdomControl;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.donateRank.KingdomDonateControl;
   import func.kingdom.donateRank.OneDonateData;
   import func.kingdom.ghostInvasion.GhostInvasionControl;
   import func.kingdom.other.OtherKingdomModule;
   import func.kingdom.protocal.KingdomTowerCallback;
   import func.kingdom.protocal.KingdomWallCallback;
   import func.planttree.PlantTreeData;
   import func.rewardBubble.RewardBubbleControl;
   import func.weddingSnow.WeddingSnowControl;
   import net.Gateway;
   import ui.activity.PromptMsgCanCallBack;
   import ui.backpack.BackpackControl;
   import ui.exChange.ExChangeControl;
   import ui.prompt.PromptControl;
   import ui.prompt.PromptHintText;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class KingdomCallback
   {
      
      private static const PACKAGE_STR:String = "protocol.kingdom.CallbackReceiver";
      
      public function KingdomCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30477,receiveKingdomStatus);
         Gateway.register(30465,receiveCreateRes);
         Gateway.register(30467,receiveKingdomData);
         Gateway.register(30474,receiveResData);
         Gateway.register(30475,receiveBuildingData);
         Gateway.register(30469,receiveUpgradeBuildingRes);
         Gateway.register(30471,receiveSetProductRes);
         Gateway.register(30473,receiveRetriveProductRes);
         Gateway.register(30479,receiveExpedtionID);
         Gateway.register(30481,receiveDonateStoneRes);
         Gateway.register(30491,receiveDonate);
         Gateway.register(30484,receiveUseBackgroundResult);
         Gateway.register(8340,receiveInvadeData);
         Gateway.register(8343,receiveLoss);
         Gateway.register(8342,receiveDefeate);
         Gateway.register(30501,receiveUnifyRet);
         Gateway.register(8318,receiveMoonCakeData);
         Gateway.register(30487,receiveRetMoonCakeDonate);
         Gateway.register(30485,receiveMoonCakeDonateData);
         Gateway.register(30489,onRetExchange);
         Gateway.register(28929,onExChangeResult);
         Gateway.register(1147,onItemExchangeResult);
         Gateway.register(28931,onExchange4399Result);
      }
      
      private static function onRetExchange(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc2_)
         {
            case 1:
               PromptControl.getInstance().autoDestroyText("兑换成功");
               break;
            case 101:
               PromptControl.getInstance().autoDestroyText("没这兑换");
               break;
            case 102:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 103:
               PromptControl.getInstance().autoDestroyText("限兑");
         }
      }
      
      private static function receiveRetMoonCakeDonate(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         switch(_loc3_ - 1)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("捐献成功");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败");
         }
      }
      
      private static function onExchange4399Result(param1:ByteArray) : void
      {
         var _loc4_:Object = null;
         var _loc5_:Array = null;
         var _loc3_:PromptHintText = null;
         var _loc7_:PropBaseData = null;
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc8_:int;
         switch(_loc8_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1)))
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("兑换成功");
               ExChangeControl.getInstance().closeInputPanel();
               _loc4_ = ExChangeControl.getInstance().getExchangeDataById(_loc2_);
               _loc5_ = StringUtil.extractStringToArrayInArray(_loc4_["rewardItems"]);
               _loc3_ = HintTextControl.getInstance().getHintTextMsg(1707,[_loc4_["name"]]);
               for each(var _loc6_:Array in _loc5_)
               {
                  _loc7_ = GameData.g_propList.getProp(_loc6_[0]);
                  if(_loc7_)
                  {
                     _loc7_.curHeapNum = _loc6_[1];
                     _loc3_.pustProp(_loc7_);
                  }
               }
               PromptWindowControl.getInstance().prompt(_loc3_);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("兑换物品不存在");
               break;
            case 2:
               HintTextControl.getInstance().showMsgById(1705);
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("密码错误");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包已满");
         }
      }
      
      private static function onItemExchangeResult(param1:ByteArray) : void
      {
         var _loc3_:Object = null;
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         if(_loc5_ == 0)
         {
            switch(_loc2_ - 4)
            {
               case 0:
               case 1:
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("转移成功，可在城池里进行净化");
                  break;
               default:
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("兑换成功");
                  ExChangeControl.getInstance().closeItemInputPanel();
                  _loc3_ = ExChangeControl.getInstance().getItemExchangeDataById(_loc2_);
                  RewardBubbleControl.getInstance().addBubble(_loc3_["ItemDst"],_loc4_);
            }
         }
         else
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("兑换失败");
         }
      }
      
      public static function onExChangeResult(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc12_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc14_:* = null;
         var _loc11_:PromptHintText = null;
         var _loc9_:PropBaseData = null;
         var _loc2_:int = 0;
         var _loc8_:String = null;
         var _loc6_:PromptMsgCanCallBack = null;
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc7_:int = int(ByteArrayUtilsForRead.readByte(param1));
         var _loc13_:Object = ExChangeControl.getInstance().getExchangeDataById(_loc10_);
         if(_loc7_ == 0)
         {
            _loc11_ = HintTextControl.getInstance().getHintTextMsg(1707,[_loc13_["name"]]);
            _loc5_ = param1.readInt();
            _loc3_ = 0;
            while(_loc3_ < _loc5_)
            {
               _loc12_ = param1.readInt();
               _loc4_ = param1.readInt();
               _loc2_ = param1.readInt();
               _loc9_ = GameData.g_propList.getProp(_loc12_);
               _loc9_.curHeapNum = _loc4_;
               _loc9_.quality = _loc2_;
               _loc11_.pustProp(_loc9_);
               _loc3_++;
            }
            PromptWindowControl.getInstance().prompt(_loc11_);
            ExChangeControl.getInstance().closeInputPanel();
         }
         else
         {
            switch(_loc7_ - 1)
            {
               case 0:
                  HintTextControl.getInstance().showMsgByIdArg(1701,[staticCFG.count_ExChange]);
                  break;
               case 1:
                  HintTextControl.getInstance().showMsgById(1702);
                  break;
               case 2:
                  HintTextControl.getInstance().showMsgById(1703);
                  break;
               case 3:
                  if(_loc13_.limitType == 2)
                  {
                     _loc8_ = "此兑换码每天只能兑换一次";
                     _loc6_ = new PromptMsgCanCallBack(_loc8_,"系统提示",3);
                     _loc6_.tipContent = "请明天再来兑换吧~";
                     PromptWindowControl.getInstance().prompt(_loc6_);
                  }
                  else
                  {
                     HintTextControl.getInstance().showMsgById(1705);
                  }
                  break;
               case 4:
                  HintTextControl.getInstance().showMsgById(1706,BackpackControl.getInstance().openPanel);
                  break;
               case 5:
                  HintTextControl.getInstance().showMsgById(1704);
            }
         }
      }
      
      private static function receiveKingdomStatus(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         KingdomDataControl.kingdom_status = _loc2_;
         KingdomModule.getInstance().resetMainButtonReward();
         KingdomModule.getInstance().requestAllData();
      }
      
      private static function receiveCreateRes(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         if(_loc3_ == 1)
         {
            KingdomModule.getInstance().openLiberateCityAfterReward();
         }
         else
         {
            getErrorMessage(_loc3_);
         }
      }
      
      private static function receiveKingdomData(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         if(_loc3_ == 1)
         {
            PlayerKingdomControl.getInstance().receiveKingdomData(_loc2_,param1);
            KingdomWallCallback.receive_sub_expedition_data(param1,_loc2_);
            KingdomWallCallback.receive_unify_report(param1,_loc2_);
            KingdomTowerCallback.revceive_sub_tower_data(param1,_loc2_);
            PlantTreeData.instance.getPlayerData(_loc2_,param1);
            OtherKingdomModule.getInstance().receiveAllData(_loc2_);
            PlayerKingdomControl.getInstance().receiveKingdomStatus(_loc2_,4);
         }
         else
         {
            OtherKingdomModule.getInstance().reRequestAllData(_loc2_,_loc3_);
            getErrorMessage(_loc3_);
         }
         if(GameData.g_id == _loc2_)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("UPDATE_KINGDOM_INFO"));
         }
      }
      
      private static function receiveDonate(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         ByteArrayUtilsForRead.readInt(param1);
         receiveMoonCakeDonateData(param1);
      }
      
      private static function receiveMoonCakeData(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:Array = ByteArrayUtils.readArrayInfo(param1,2,2);
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc7_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc8_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
            _loc7_[_loc3_] = _loc8_;
            _loc5_++;
         }
         WeddingSnowControl.getInstance().dataIsland.exchangeArr = _loc7_;
         KingdomDonateControl.getInstance().receiveMyDonateInfo(_loc6_,_loc2_);
         WeddingSnowControl.getInstance().updatePanel(8);
      }
      
      private static function receiveMoonCakeDonateData(param1:ByteArray) : void
      {
         var _loc4_:OneDonateData = null;
         PromptControl.getInstance().debugText("安抚之后收到的");
         var _loc3_:Array = [];
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc5_-- > 0)
         {
            _loc4_ = new OneDonateData();
            _loc4_.pid = ByteArrayUtilsForRead.readInt(param1);
            _loc4_.times = ByteArrayUtilsForRead.readShort(param1);
            _loc4_.isVip = ByteArrayUtilsForRead.readShort(param1);
            _loc4_.vipLevel = ByteArrayUtilsForRead.readShort(param1);
            _loc4_.sex = ByteArrayUtilsForRead.readShort(param1);
            _loc4_.name = ByteArrayUtilsForRead.readUTF(param1);
            _loc3_.push(_loc4_);
         }
         if(_loc2_ == GameData.me.id)
         {
            KingdomDonateControl.getInstance().receiveDonateList(_loc3_);
         }
      }
      
      private static function receiveResData(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         if(_loc3_ == 1)
         {
            PlayerKingdomControl.getInstance().receiveResData(_loc2_,param1);
         }
      }
      
      private static function receiveBuildingData(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         if(_loc3_ == 1)
         {
            PlayerKingdomControl.getInstance().receiveBuildingData(_loc2_,param1);
         }
      }
      
      private static function receiveUpgradeBuildingRes(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         if(_loc3_ == 1)
         {
            PromptControl.getInstance().autoDestroyText("升级成功");
         }
         else
         {
            getErrorMessage(_loc3_);
         }
      }
      
      private static function receiveSetProductRes(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         if(_loc3_ == 1)
         {
            PromptControl.getInstance().autoDestroyText("操作成功");
         }
         else
         {
            getErrorMessage(_loc3_);
         }
      }
      
      private static function receiveRetriveProductRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         if(_loc2_ == 1)
         {
            PromptControl.getInstance().autoDestroyText("领取成功");
            if(GameData.me.account == "foxxof")
            {
               KingdomModule.getInstance().addSeedAuto();
            }
         }
         else
         {
            getErrorMessage(_loc2_);
         }
      }
      
      private static function receiveExpedtionID(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         if(_loc4_ == 1)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            RoomControl.getInstance().requestAccessToOnePass(_loc2_);
         }
         else
         {
            getErrorMessage(_loc4_);
         }
      }
      
      private static function receiveDonateStoneRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         if(_loc2_ == 1)
         {
            PromptControl.getInstance().autoDestroyText("捐赠成功");
         }
         else
         {
            getErrorMessage(_loc2_);
         }
      }
      
      private static function getErrorMessage(param1:int) : void
      {
         switch(param1)
         {
            case 2:
               PromptControl.getInstance().autoDestroyText("开始获取玩家主城数据");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("正在获取玩家主城数据");
               break;
            case -1:
               PromptControl.getInstance().autoDestroyText("玩家不存在");
               break;
            case -5:
               PromptControl.getInstance().debugText("未创建");
               if(KingdomDataControl.kingdom_status > 1)
               {
                  KingdomSend.requestKingdomDataStatus();
               }
               else if(KingdomDataControl.kingdom_status == 1)
               {
                  KingdomSend.createUnifyData();
               }
               break;
            case -8:
               PromptControl.getInstance().autoDestroyText("建筑升级错误");
               break;
            case -9:
               PromptControl.getInstance().autoDestroyText("生产资源的建筑错误");
               break;
            case -10:
               PromptControl.getInstance().autoDestroyText("建筑不存在");
               break;
            case -11:
               PromptControl.getInstance().autoDestroyText("无法采集");
               break;
            case -12:
               PromptControl.getInstance().autoDestroyText("建筑等级与生产资源等级不不符");
               break;
            case -13:
               PromptControl.getInstance().autoDestroyText("该生产已存在，不能重复添加");
               break;
            case -14:
               PromptControl.getInstance().autoDestroyText("该生产不存在或时间未到");
               break;
            case -15:
               PromptControl.getInstance().autoDestroyText("资源满");
               break;
            case -16:
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            case -17:
               PromptControl.getInstance().autoDestroyText("仓库容量不足");
               break;
            case -18:
               PromptControl.getInstance().autoDestroyText("兵种升级等级错误");
               break;
            case -19:
               PromptControl.getInstance().autoDestroyText("兵种升级资源错误");
               break;
            default:
               PromptControl.getInstance().debugText("操作出现错误：" + param1);
         }
      }
      
      private static function receiveUseBackgroundResult(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         PlayerKingdomControl.getInstance().receiveBackGroundData(_loc2_,param1);
      }
      
      private static function receiveInvadeData(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc6_:Vector.<int> = new Vector.<int>();
         _loc7_ = 0;
         while(_loc7_ < _loc3_)
         {
            _loc2_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc5_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            if(DateManage.getInstance().getCheckedTime().hoursUTC == 13)
            {
               if(_loc4_ == 1)
               {
                  _loc6_.push(_loc2_);
               }
            }
            if(DateManage.getInstance().getCheckedTime().hoursUTC == 19)
            {
               if(_loc5_ == 1)
               {
                  _loc6_.push(_loc2_);
               }
            }
            _loc7_++;
         }
         GhostInvasionControl.getInstance().receiveInvadeData(_loc6_);
      }
      
      private static function receiveLoss(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         GhostInvasionControl.getInstance().receiveLoss(_loc2_);
      }
      
      private static function receiveDefeate(param1:ByteArray) : void
      {
         PromptControl.getInstance().debugText("打败了");
      }
      
      private static function receiveUnifyRet(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         switch(_loc3_)
         {
            case 1:
               PromptControl.getInstance().debugText("成功");
               break;
            case 2:
               PromptControl.getInstance().debugText("开始加载备份数据");
               break;
            case 3:
               PromptControl.getInstance().debugText("正在加载备份数据");
               break;
            case 4:
               PromptControl.getInstance().debugText("未知");
               break;
            case -1:
               PromptControl.getInstance().debugText("空玩家");
               break;
            case -2:
               PromptControl.getInstance().debugText("空memcached");
               break;
            case -3:
               PromptControl.getInstance().debugText("空gs缓存");
               break;
            case -4:
               PromptControl.getInstance().debugText("空玩家缓存(本地备份)");
               break;
            case -5:
               PromptControl.getInstance().debugText("未创建");
               break;
            case -6:
               PromptControl.getInstance().debugText("已创建");
               break;
            case -7:
               PromptControl.getInstance().debugText("创建失败");
               break;
            case -8:
               PromptControl.getInstance().debugText("建筑升级等级错误");
               break;
            case -9:
               PromptControl.getInstance().debugText("生产资源的建筑错误");
               break;
            case -10:
               PromptControl.getInstance().debugText("空建筑数据");
               break;
            case -11:
               PromptControl.getInstance().debugText("空生产数据");
               break;
            case -12:
               PromptControl.getInstance().debugText("建筑等级与生产资源等级不不符");
               break;
            case -13:
               PromptControl.getInstance().debugText("已存在生产资源");
               break;
            case -14:
               PromptControl.getInstance().debugText("不存在生产或未到时间");
               break;
            case -15:
               PromptControl.getInstance().debugText("资源满");
               PromptControl.getInstance().autoDestroyText("资源满");
               break;
            case -16:
               PromptControl.getInstance().debugText("资源不足");
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            case -17:
               PromptControl.getInstance().debugText("转移容量不足");
               break;
            case -18:
               PromptControl.getInstance().debugText("兵种升级等级错误");
               break;
            case -19:
               PromptControl.getInstance().debugText("兵种升级资源错误");
               break;
            case -20:
               PromptControl.getInstance().debugText("时间戳过期了");
               break;
            case -21:
               PromptControl.getInstance().debugText("超过最大生产数(一次)");
               break;
            case -22:
               PromptControl.getInstance().debugText("捐赠满了");
               break;
            case -23:
               PromptControl.getInstance().debugText("已经捐赠过了");
               break;
            case -24:
               PromptControl.getInstance().debugText("领取天狗出错");
               break;
            case -25:
               PromptControl.getInstance().debugText("未开启");
               PromptControl.getInstance().autoDestroyText("未开启");
               break;
            case -26:
               PromptControl.getInstance().debugText("非法操作");
               break;
            case -27:
               PromptControl.getInstance().debugText("士兵数量已达上限");
               PromptControl.getInstance().autoDestroyText("士兵数量已达上限");
               break;
            case -28:
               PromptControl.getInstance().debugText("士兵不足");
               PromptControl.getInstance().autoDestroyText("士兵不足");
               break;
            case -29:
               PromptControl.getInstance().autoDestroyText("资源仓库满，无法征战");
            case -30:
               PromptControl.getInstance().debugText("征战匹配失败");
               break;
            case -31:
               PromptControl.getInstance().debugText("耐久值过低");
               break;
            case -32:
               PromptControl.getInstance().debugText("已经领取过奖励了");
               break;
            case -33:
               PromptControl.getInstance().debugText("没有奖励");
               break;
            case -34:
               PromptControl.getInstance().debugText("世界事件ID错误");
               break;
            case -35:
               PromptControl.getInstance().debugText("世界事件领奖重复");
               break;
            default:
               PromptControl.getInstance().debugText("未处理的错误码,_ret:" + _loc3_ + "，请爆葛滔",1);
         }
      }
   }
}

