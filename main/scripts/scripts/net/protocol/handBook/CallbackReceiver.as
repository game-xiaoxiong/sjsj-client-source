package net.protocol.handBook
{
   import cfg.Global;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import func.handBook.HandBookModule;
   import func.handBook.ui.soulCollect.HandBookCollectControl;
   import func.handBook.ui.soulCollect.HandBookCollectData;
   import func.handBook.ui.soulHall.HandBookHallControl;
   import func.handBook.ui.soulLog.SoulSectData;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtils;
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
         Gateway.register(1072,receiveSoulCollectInfo);
         Gateway.register(1074,receiveSoulHallInfo);
         Gateway.register(1076,receiveHandBookPassInfo);
         Gateway.register(1087,receiveChangeSoulInBookRes);
         Gateway.register(1088,receiveChangeSoulInHallRes);
         Gateway.register(1089,receiveSoulTaskChangedHandler);
         Gateway.register(1090,receivePassChangedHandler);
         Gateway.register(1078,receiveAdd2BookRes);
         Gateway.register(1080,receiveAdd2ShowRes);
         Gateway.register(1082,receivePassRewardRes);
         Gateway.register(1084,receiveSoulRewardRes);
         Gateway.register(1086,receiveOthersHandBookInfo);
         Gateway.register(9169,receiveSectData);
         Gateway.register(9171,receivePutSoulSectData);
         Gateway.register(9173,receiveActiveSoulSect);
         Gateway.register(9175,receiveWindCloudRewardData);
         Gateway.register(9177,receiveGetWindCloudReward);
      }
      
      private static function receiveSectData(param1:ByteArray) : void
      {
         var _loc2_:SoulSectData = null;
         var _loc4_:int = 0;
         var _loc3_:int = param1.readInt();
         HandBookModule.getInstance().soulSectActiveList = [];
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = new SoulSectData();
            _loc2_.initData(param1);
            HandBookModule.getInstance().soulSectActiveList.push(_loc2_);
            _loc4_++;
         }
      }
      
      private static function receivePutSoulSectData(param1:ByteArray) : void
      {
         var _loc3_:SoulSectData = null;
         var _loc4_:Array = null;
         var _loc7_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         switch(_loc7_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("放置成功");
               _loc3_ = HandBookModule.getInstance().getSoulSectData(_loc6_);
               if(!_loc3_)
               {
                  _loc3_ = new SoulSectData();
                  HandBookModule.getInstance().soulSectActiveList.push(_loc3_);
               }
               _loc3_.resetData(_loc6_,_loc2_,_loc5_);
               HandBookModule.getInstance().closeSoulChoosePanel();
               _loc4_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "soulId":_loc6_,
                  "quality":_loc3_.quality,
                  "sectId":_loc5_
               });
               ReportLogUtils.send(_loc4_,"soulPutInSect");
               HandBookModule.getInstance().refreshSectList();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("没有该武魂");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("武魂还没有流派");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("武魂不到100级");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("武魂战力不到2200");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("放置失败" + _loc7_);
         }
      }
      
      private static function receiveActiveSoulSect(param1:ByteArray) : void
      {
         var _loc2_:SoulSectData = null;
         var _loc3_:Array = null;
         var _loc6_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc6_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("启用成功");
               _loc2_ = HandBookModule.getInstance().getSoulSectData(_loc5_);
               if(_loc2_)
               {
                  _loc2_.sectId = _loc4_;
               }
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "soulId":_loc5_,
                  "sectId":_loc4_
               });
               ReportLogUtils.send(_loc3_,"selectSoulSect");
               HandBookModule.getInstance().setSelectSoul(_loc5_);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("武魂没有该流派");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("武魂还未放置");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已启用该流派");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("启用失败" + _loc6_);
         }
      }
      
      private static function receiveWindCloudRewardData(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Array = [];
         var _loc3_:int = param1.readInt();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_[param1.readInt()] = param1.readInt();
            _loc4_++;
         }
         HandBookModule.getInstance().windCloudRewardData = _loc2_;
         HandBookModule.getInstance().refreshWindCloudPanel();
      }
      
      private static function receiveGetWindCloudReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               HandBookModule.getInstance().windCloudRewardData[_loc3_] = 1;
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "rewardId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"getWindCloudReward");
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("WIND_CLOUD_REWARD_UPDATE",_loc3_));
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("风华值不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("奖励已领取");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _loc4_);
         }
      }
      
      private static function receiveSoulCollectInfo(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc6_:HandBookCollectData = null;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc9_:Array = null;
         var _loc2_:int = 0;
         var _loc10_:int = 0;
         var _loc8_:HandBookCollectControl = HandBookCollectControl.getInstance();
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc3_-- > 0)
         {
            _loc7_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_ = _loc8_.getDataBySoulId(_loc7_);
            _loc4_ = ByteArrayUtilsForRead.readUTF(param1);
            if(_loc6_)
            {
               _loc6_.specId = _loc4_;
            }
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc9_ = [];
            while(_loc5_-- > 0)
            {
               _loc2_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
               _loc10_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
               _loc9_[_loc2_] = _loc10_;
            }
            if(_loc6_)
            {
               _loc6_.collectInfo = _loc9_;
               if(_loc6_.ownSoul)
               {
                  _loc8_.addOwnSoulNum(_loc7_);
               }
            }
         }
      }
      
      private static function receiveSoulHallInfo(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:Array = [0,0,0,0,0];
         while(_loc2_-- > 0)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_[_loc3_] = _loc4_;
         }
         HandBookHallControl.getInstance().DisplayList = _loc5_;
      }
      
      private static function receiveHandBookPassInfo(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc3_-- > 0)
         {
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
         }
      }
      
      private static function receiveChangeSoulInBookRes(param1:ByteArray) : void
      {
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc3_:HandBookCollectData = HandBookCollectControl.getInstance().getDataBySoulId(_loc4_);
         _loc3_.specId = _loc2_;
         HandBookModule.getInstance().refreshPanel(2);
         HandBookModule.getInstance().refreshSoulInfoPanel();
      }
      
      private static function receiveChangeSoulInHallRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         HandBookHallControl.getInstance().setShowSlotSoul(_loc2_,_loc3_);
         HandBookModule.getInstance().refreshPanel(1);
      }
      
      private static function receiveSoulTaskChangedHandler(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         HandBookCollectControl.getInstance().changeSoulTaskStatus(_loc3_,_loc2_,_loc4_);
         HandBookModule.getInstance().refreshPanel(2);
         HandBookModule.getInstance().refreshSoulInfoPanel();
      }
      
      private static function receivePassChangedHandler(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
      }
      
      private static function receiveAdd2BookRes(param1:ByteArray) : void
      {
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:String = ByteArrayUtilsForRead.readUTF(param1);
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("操作成功");
               HandBookModule.getInstance().closeSoulChoosePanel();
               HandBookModule.getInstance().refreshSoulHallSetPanel(_loc3_);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("选中的武魂不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("选中的武魂ID不对");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("选中的武魂已经在武魂录里");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("你不是GP，不能选择GP专属武魂");
         }
      }
      
      private static function receiveAdd2ShowRes(param1:ByteArray) : void
      {
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc4_)
         {
            case 0:
               HandBookHallControl.getInstance().saveListSuccess();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("选中的武魂ID与引用的ID不符合");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("选中的武魂不存在");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("选中的武魂已经在展示厅了");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("展示的位置超过最大值");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("你不是GP，不能选择GP专属武魂");
         }
      }
      
      private static function receivePassRewardRes(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("任务未完成");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包已满");
         }
      }
      
      private static function receiveSoulRewardRes(param1:ByteArray) : void
      {
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("任务未完成");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包已满");
         }
      }
      
      private static function receiveOthersHandBookInfo(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc3_:String = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:PropBaseData = null;
         var _loc7_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         if(_loc7_ == 0)
         {
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc3_ = ByteArrayUtilsForRead.readUTF(param1);
            try
            {
               _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            }
            catch(err:Error)
            {
            }
            HandBookHallControl.getInstance().otherName = _loc3_;
            _loc4_ = 0;
            while(_loc4_ < _loc2_)
            {
               _loc6_ = ByteArrayUtils.readGoodsInfo(param1);
               _loc6_.combat = param1.readInt();
               HandBookHallControl.getInstance().pushOtherSoul(_loc6_);
               _loc4_++;
            }
            if(_loc2_ > 0)
            {
               HandBookModule.getInstance().openPanel(1);
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("这位小武将没有设置展示武魂");
            }
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("玩家不存在或者不在线");
         }
      }
   }
}

