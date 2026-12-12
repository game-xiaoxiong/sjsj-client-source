package net.protocol.achieve
{
   import cfg.Global;
   import control.AchieveAniControl;
   import control.AchieveControl;
   import data.GameData;
   import data.ServerList;
   import data.achieveData.AchieveDataModel;
   import data.medal.MedalModel;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import func.specialReward.SpecialRewardControl;
   import net.Gateway;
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
         Gateway.register(4365,onPassListUpdate);
         Gateway.register(4366,onRemainTime);
         Gateway.register(4367,onOpenTime);
         Gateway.register(4363,receiveMedalList);
         Gateway.register(4369,onActListUpdate);
         Gateway.register(4353,onMedListUpdate);
         Gateway.register(4359,onAchListUpdate);
         Gateway.register(4373,onAchieveDegreeRewardInfo);
         Gateway.register(4361,onAchieveLevelRewardInfo);
         Gateway.register(4354,onNotifyFinishAchieve);
         Gateway.register(4355,onNotifyAchieveProgress);
         Gateway.register(4374,onMedUpdate);
         Gateway.register(4375,onAchieveDegreeChanged);
         Gateway.register(9026,onPassMissData);
         Gateway.register(9028,onPassMissRetrieve);
      }
      
      public static function onPassListUpdate(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = param1.readInt();
         var _loc2_:Dictionary = new Dictionary();
         var _loc4_:Dictionary = new Dictionary();
         _loc8_ = 0;
         while(_loc8_ < _loc7_)
         {
            _loc3_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc6_ = param1.readInt();
            _loc2_[_loc3_] = _loc9_;
            _loc4_[_loc3_] = _loc6_;
            _loc8_++;
         }
         var _loc5_:int = param1.readInt();
         var _loc10_:int = param1.readInt();
         AchieveDataModel.getInstance().updatePassList(_loc2_,_loc4_,_loc5_,_loc10_);
      }
      
      public static function onRemainTime(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = param1.readInt();
         _loc3_ = param1.readInt();
         AchieveDataModel.getInstance().updateRemain(_loc2_,_loc3_);
      }
      
      public static function onOpenTime(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = param1.readInt();
         _loc3_ = param1.readInt();
         AchieveDataModel.getInstance().updateOpen(_loc2_,_loc3_);
      }
      
      private static function receiveMedalList(param1:ByteArray) : void
      {
         var _loc4_:Array = null;
         var _loc6_:Array = null;
         var _loc5_:int = 0;
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         _loc4_ = [];
         _loc6_ = [];
         var _loc3_:int = param1.readInt();
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc9_ = param1.readInt();
            _loc4_.push(_loc9_);
            _loc5_++;
         }
         MedalModel.getInstance().updateMedalArr(_loc4_);
         var _loc8_:int = param1.readInt();
         MedalModel.getInstance().updatePoint(_loc8_);
         _loc7_ = 0;
         while(_loc7_ < 3)
         {
            _loc2_ = param1.readInt();
            _loc6_.push(_loc2_);
            _loc7_++;
         }
         MedalModel.getInstance().updateMedalRec(_loc6_);
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("MEDAL_LIST_CHANGED"));
      }
      
      public static function onActListUpdate(param1:ByteArray) : void
      {
         var _loc20_:int = 0;
         var _loc10_:int = 0;
         var _loc19_:int = 0;
         var _loc11_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc12_:Array = null;
         var _loc21_:int = 0;
         var _loc8_:int = 0;
         var _loc13_:Array = null;
         var _loc7_:int = param1.readInt();
         var _loc15_:Array = [];
         var _loc17_:Array = [];
         var _loc16_:Array = [];
         _loc20_ = 0;
         while(_loc20_ < _loc7_)
         {
            _loc10_ = param1.readInt();
            _loc19_ = param1.readInt();
            _loc11_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc2_ = [];
            _loc2_.push(_loc10_,_loc19_,_loc11_,_loc9_);
            _loc15_.push(_loc2_);
            _loc20_++;
         }
         var _loc18_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         _loc20_ = 0;
         while(_loc20_ < _loc6_)
         {
            _loc5_ = param1.readInt();
            _loc3_ = param1.readInt();
            _loc12_ = [];
            _loc12_.push(_loc5_,_loc3_);
            _loc17_.push(_loc12_);
            _loc20_++;
         }
         var _loc14_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         _loc20_ = 0;
         while(_loc20_ < _loc4_)
         {
            _loc21_ = param1.readInt();
            _loc8_ = param1.readInt();
            _loc13_ = [];
            _loc13_.push(_loc21_,_loc8_);
            _loc16_.push(_loc13_);
            _loc20_++;
         }
         MedalModel.getInstance().updateActDegree(_loc15_,_loc17_,_loc16_,_loc18_,_loc14_);
      }
      
      public static function onMedListUpdate(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc9_:int = 0;
         var _loc3_:Array = null;
         var _loc5_:int = param1.readInt();
         var _loc2_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc5_)
         {
            _loc7_ = param1.readInt();
            _loc6_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc3_ = [];
            _loc3_.push(_loc7_,_loc6_,_loc4_,_loc9_);
            _loc2_.push(_loc3_);
            _loc8_++;
         }
         var _loc10_:int = param1.readInt();
         MedalModel.getInstance().updateMed(_loc2_,_loc10_);
      }
      
      public static function onAchListUpdate(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:Array = null;
         var _loc6_:int = param1.readInt();
         var _loc2_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc6_)
         {
            _loc7_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc5_ = param1.readInt();
            _loc3_ = [];
            _loc3_.push(_loc7_,_loc4_,_loc5_);
            _loc2_.push(_loc3_);
            _loc8_++;
         }
         MedalModel.getInstance().updateAch(_loc2_);
      }
      
      public static function onAchieveDegreeRewardInfo(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:Array = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:PropBaseData = null;
         _loc2_ = [];
         _loc8_ = param1.readInt();
         _loc5_ = param1.readInt();
         _loc4_ = param1.readInt();
         _loc6_ = param1.readInt();
         _loc9_ = 0;
         while(_loc9_ < _loc6_)
         {
            _loc10_ = param1.readInt();
            _loc7_ = param1.readInt();
            _loc3_ = GameData.g_propList.getProp(_loc10_);
            if(_loc3_)
            {
               _loc3_.curHeapNum = _loc7_;
            }
            _loc2_.push(_loc3_);
            _loc9_++;
         }
         if(_loc4_ == 1)
         {
            MedalModel.getInstance().updateAward(_loc8_,_loc5_,_loc4_);
            AchieveControl.getInstance().openInfoPanel(_loc2_);
         }
      }
      
      public static function onAchieveLevelRewardInfo(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Array = null;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc3_:PropBaseData = null;
         _loc2_ = [];
         _loc7_ = param1.readInt();
         _loc4_ = param1.readInt();
         _loc6_ = param1.readInt();
         _loc8_ = 0;
         while(_loc8_ < _loc6_)
         {
            _loc9_ = param1.readInt();
            _loc3_ = GameData.g_propList.getProp(_loc9_);
            _loc2_.push(_loc3_);
            _loc8_++;
         }
         if(_loc4_ == 1)
         {
            MedalModel.getInstance().updateAchAward(_loc7_,_loc4_);
            AchieveControl.getInstance().openInfoPanel(_loc2_);
         }
      }
      
      public static function onNotifyFinishAchieve(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         AchieveAniControl.getInstance().addId(_loc3_);
         AchieveAniControl.getInstance().addNum(_loc2_);
         AchieveAniControl.getInstance().openPanel();
         MedalModel.getInstance().updateMedProg(_loc3_,_loc4_);
         MedalModel.getInstance().addPoint(_loc2_);
      }
      
      public static function onNotifyAchieveProgress(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         MedalModel.getInstance().updateMedProg(_loc3_,_loc2_);
      }
      
      public static function onMedUpdate(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         MedalModel.getInstance().updateMedItem(_loc2_);
      }
      
      public static function onAchieveDegreeChanged(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         MedalModel.getInstance().receiveDayAndWeek(_loc2_,_loc3_);
      }
      
      public static function onPassMissData(param1:ByteArray) : void
      {
         var _red:int;
         var passId:int;
         var totalTimes:int;
         var times:int;
         var recvBuf:ByteArray = param1;
         var compare:* = function(param1:Array, param2:Array):int
         {
            var _loc4_:int = param1[2] == 0 ? 0 : 1;
            var _loc3_:int = param2[2] == 0 ? 0 : 1;
            return _loc3_ - _loc4_;
         };
         var _list:Array = [];
         var _count:int = recvBuf.readInt();
         var i:int = 0;
         while(i < _count)
         {
            passId = recvBuf.readInt();
            totalTimes = recvBuf.readInt();
            times = recvBuf.readInt();
            _list.push([passId,totalTimes,times]);
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("ACHIEVE_BACK_UPDATE",[passId,times]));
            i = i + 1;
         }
         _list.sort(compare);
         if(_red)
         {
            AchieveControl.getInstance().red = _red;
            SpecialRewardControl.getInstance().updateCount(5,_red);
         }
         else
         {
            AchieveControl.getInstance().red = 0;
            SpecialRewardControl.getInstance().updateCount(5,0);
         }
         MedalModel.getInstance().passMissList = _list;
      }
      
      private static function onPassMissRetrieve(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc2_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "passId":_loc2_,
                  "type":_loc4_
               });
               ReportLogUtils.send(_loc3_,"receivePassMissRetrieve");
               PromptControl.getInstance().autoDestroyText("找回成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("没有找回次数了");
               break;
            case 2:
               if(_loc4_ == 1)
               {
                  PromptControl.getInstance().autoDestroyText("银两·不够");
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("铜币·不够");
               }
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc5_);
         }
      }
   }
}

