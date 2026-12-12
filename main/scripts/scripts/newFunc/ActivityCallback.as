package newFunc
{
   import control.room.RoomControl;
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.handBook.SoulSectGuideControl;
   import func.specialReward.SpecialRewardControl;
   import net.Gateway;
   import newFunc.trainingCamp.TrainingCampControl;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.ByteArrayUtils;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class ActivityCallback
   {
      
      public static var typeGuideList:Array;
      
      private static var m_dayArr:Array = [];
      
      private static var m_timesArr:Array = [];
      
      public function ActivityCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9049,onReceiveData);
         Gateway.register(9054,onReceiveTrainingCampData);
         Gateway.register(9056,onReceiveTrainingCampTaskReward);
         Gateway.register(9058,onReceiveTrainingCampScoreReward);
         Gateway.register(5793,onTypeGuide);
         Gateway.register(9457,onReceiveDoubleMaterial);
         Gateway.register(9459,onReceiveDoubleMaterialReward);
         Gateway.register(9473,onReceiveSetDoubleMaterial);
      }
      
      private static function onReceiveData(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = ByteArrayUtils.readArrayNormal(param1);
         var _loc4_:Array = ByteArrayUtils.readArrayNormal(param1);
         m_dayArr = _loc2_;
         m_timesArr = _loc4_;
         var _loc5_:Array = TopButtonControl.openRedArr;
         _loc3_ = 0;
         while(_loc3_ < _loc5_.length)
         {
            if(m_dayArr.indexOf(_loc5_[_loc3_]) != -1)
            {
               SpecialRewardControl.getInstance().updateCount(_loc5_[_loc3_],0);
            }
            else
            {
               SpecialRewardControl.getInstance().updateCount(_loc5_[_loc3_],1);
            }
            _loc3_++;
         }
         if(m_dayArr.indexOf(101) == -1)
         {
            SoulSectGuideControl.getInstance().goToGuide = true;
         }
         if(m_dayArr.indexOf(102) == -1)
         {
            SoulSectGuideControl.getInstance().showOpen = true;
         }
         RoomControl.getInstance().frame60State = [0,0];
         if(m_dayArr.indexOf(11) >= 0)
         {
            RoomControl.getInstance().frame60State[0] = 1;
         }
         if(m_dayArr.indexOf(12) >= 0)
         {
            RoomControl.getInstance().frame60State[1] = 1;
         }
         var _loc6_:int = param1.readInt();
      }
      
      public static function getOpenTimes(param1:int) : Boolean
      {
         var _loc2_:Array = TopButtonControl.openActivityArr;
         if(m_timesArr.indexOf(param1) != -1 && _loc2_.indexOf(param1) != -1)
         {
            return true;
         }
         return false;
      }
      
      public static function getOpenDay(param1:int) : Boolean
      {
         if(m_dayArr.indexOf(param1) != -1)
         {
            return true;
         }
         return false;
      }
      
      private static function onReceiveTrainingCampData(param1:ByteArray) : void
      {
         var _loc5_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc4_:Array = ByteArrayUtils.readArrayTaskInfo(param1);
         var _loc3_:Array = ByteArrayUtils.readArrayNormal(param1);
         TrainingCampControl.getInstance().score = _loc6_;
         TrainingCampControl.getInstance().day = _loc2_;
         TrainingCampControl.getInstance().taskArr = _loc4_;
         TrainingCampControl.getInstance().rewardArr = _loc3_;
         if(_loc5_ == 0 && TrainingCampControl.getInstance().checkRedRot())
         {
            SpecialRewardControl.getInstance().updateCount(44,1);
         }
         else
         {
            SpecialRewardControl.getInstance().updateCount(44,0);
         }
         if(_loc5_)
         {
            TopButtonControl.getInstance().removeDynamicButton(1043);
         }
         TrainingCampControl.getInstance().updatePanel();
      }
      
      private static function onReceiveTrainingCampTaskReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "id":_loc3_
               });
               ReportLogUtils.send(_loc2_,"TrainingCampTaskReward");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("未完成任务");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已经领过奖励");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _loc4_);
         }
      }
      
      private static function onReceiveTrainingCampScoreReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "id":_loc3_
               });
               ReportLogUtils.send(_loc2_,"TrainingCampScoreReward");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("积分未达到");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已经领过奖励");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _loc4_);
         }
      }
      
      private static function onTypeGuide(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         typeGuideList = [[0],[0]];
         var _loc3_:int = param1.readInt();
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = param1.readInt();
            _loc2_ = param1.readInt();
            typeGuideList[_loc4_] = _loc2_;
            _loc5_++;
         }
      }
      
      private static function onReceiveDoubleMaterial(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc10_:Array = [];
         var _loc6_:Array = [];
         var _loc9_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc4_)
         {
            _loc5_ = param1.readShort();
            _loc10_.push(_loc5_);
            _loc7_++;
         }
         var _loc2_:int = param1.readInt();
         _loc8_ = 0;
         while(_loc8_ < 5)
         {
            _loc3_ = param1.readShort();
            _loc6_.push(_loc3_);
            _loc8_++;
         }
         if(_loc4_ >= 4 && _loc9_ >= 140)
         {
            TopButtonControl.getInstance().removeDynamicButton(1044);
         }
         ActivityControl.getInstance().m_totalCount = _loc9_;
         ActivityControl.getInstance().m_totalCountFM = _loc2_;
         ActivityControl.getInstance().m_rewardList = _loc10_;
         ActivityControl.getInstance().m_setList = _loc6_;
         ActivityControl.getInstance().updateDoubleMaterial();
      }
      
      private static function onReceiveDoubleMaterialReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "id":_loc3_
               });
               ReportLogUtils.send(_loc2_,"DoubleMaterialReward");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("次数不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
      
      private static function onReceiveSetDoubleMaterial(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "setid":_loc4_,
                  "setState":_loc3_
               });
               ReportLogUtils.send(_loc2_,"DoubleMaterialReward");
               trace("勾选" + _loc4_ + "状态：" + _loc3_);
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc5_);
         }
      }
   }
}

