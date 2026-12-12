package newFunc.detectionTheft
{
   import data.GameData;
   import data.PlayerData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportGamePassTittleConfigData;
   import func.sportGameThird.data.SportSpyData;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class DetectionTheftCallBack
   {
      
      public function DetectionTheftCallBack()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30293,receiveSpyBaseData);
         Gateway.register(30295,receiveSpyPositionData);
         Gateway.register(30297,receiveSpyRankData);
         Gateway.register(30299,receiveSpyNationList);
         Gateway.register(30301,receiveSpyPositionRecall);
         Gateway.register(30303,receiveSpySetSpy);
         Gateway.register(30305,receiveSpyRespSpy);
         Gateway.register(30307,receiveSpyCatchSpy);
         Gateway.register(30309,receiveCatchReward);
         Gateway.register(30311,receiveSpyClueList);
         Gateway.register(30313,receiveSpyExchangeClue);
         Gateway.register(30315,receiveSpyHide);
         Gateway.register(30317,receiveSpyCommit);
         Gateway.register(30319,receiveSpyCommitReward);
      }
      
      private static function receiveSpyBaseData(param1:ByteArray) : void
      {
         var _loc20_:String = null;
         var _loc7_:int = 0;
         var _loc16_:PlayerData = null;
         var _loc21_:int = 0;
         var _loc14_:int = 0;
         var _loc17_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc22_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc23_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc18_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc19_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc13_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:SportSpyData = SportGameThirdControl.getInstance().dataSpy;
         _loc2_.position = _loc22_;
         _loc2_.isSpy = _loc8_;
         _loc2_.invadeNum = _loc23_;
         _loc2_.unCatch = _loc18_;
         _loc2_.showInvade = _loc5_;
         _loc2_.catchInvade = _loc9_;
         _loc2_.succeedInvade = _loc19_;
         _loc2_.succeedSpyScore = _loc10_;
         _loc2_.origin = _loc13_;
         _loc2_.hideTime = _loc6_;
         _loc20_ = "position" + _loc22_ + ",isSpy" + _loc8_ + ",invadeNum" + _loc23_ + ",unCatch" + _loc18_ + ",showInvade" + _loc5_ + ",catchInvade" + _loc9_ + ",succeedInvade" + _loc19_ + ",succeedSpyScore" + _loc10_ + ",origin" + _loc13_ + ",hideTime" + _loc6_;
         var _loc4_:int = param1.readInt();
         var _loc15_:Array = [];
         SportGamePassTittleConfigData.getInstance().clearSpyPlayer();
         _loc7_ = 0;
         while(_loc7_ < _loc4_)
         {
            _loc16_ = new PlayerData();
            _loc16_.spySort = param1.readUnsignedInt();
            _loc16_.country = GameData.me.country;
            _loc16_.id = param1.readUnsignedInt();
            _loc16_.name = param1.readUTF();
            _loc16_.spyRecall = param1.readUnsignedInt();
            _loc21_ = param1.readInt();
            _loc14_ = 0;
            while(_loc14_ < _loc21_)
            {
               _loc17_ = int(param1.readUnsignedInt());
               _loc11_ = int(param1.readUnsignedInt());
               _loc16_.updateAttr(_loc17_,_loc11_);
               _loc14_++;
            }
            _loc15_.push(_loc16_);
            _loc7_++;
         }
         _loc15_.sort(compareTask);
         _loc12_ = 0;
         while(_loc12_ < _loc4_)
         {
            SportGamePassTittleConfigData.getInstance().pushSpyPlayer(_loc15_[_loc12_]);
            _loc12_++;
         }
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "SpyBaseData":1,
            "Desc":_loc20_,
            "type":1
         });
         ReportLogUtils.send(_loc3_,"receiveSpy");
         SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":4});
      }
      
      private static function compareTask(param1:PlayerData, param2:PlayerData) : int
      {
         return int(param1.spySort) - int(param2.spySort);
      }
      
      private static function receiveSpyPositionData(param1:ByteArray) : void
      {
         var _loc17_:String = null;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc16_:int = 0;
         var _loc5_:String = null;
         var _loc15_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:SpyPositionData = null;
         _loc8_ = 0;
         _loc16_ = 0;
         _loc5_ = null;
         var _loc13_:String = null;
         var _loc14_:int = 0;
         var _loc11_:Array = [];
         var _loc6_:Array = [];
         _loc7_ = int(ByteArrayUtilsForRead.readInt(param1));
         DetectionTheftControl.getInstance().catchTimes = _loc7_;
         var _loc12_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc8_ = 0;
         while(_loc8_ < _loc12_)
         {
            _loc10_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc16_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc15_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc7_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc2_ = new SpyPositionData();
            _loc2_.sort = _loc10_;
            _loc2_.playerId = _loc16_;
            _loc2_.playerName = _loc5_;
            _loc2_.isReCalled = _loc15_;
            _loc2_.catchTimes = _loc7_;
            _loc2_.successTimes = _loc4_;
            _loc11_.push(_loc2_);
            _loc17_ = "sort" + _loc10_ + ",playerId" + _loc16_ + ",playerName" + _loc5_ + ",isReCalled" + _loc15_ + ",catchTimes" + _loc7_ + ",successTimes" + _loc4_;
            _loc8_++;
         }
         _loc11_.sort(compareTask1);
         DetectionTheftControl.getInstance().spyPositionArray = _loc11_;
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc8_ = 0;
         while(_loc8_ < _loc9_)
         {
            _loc16_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc13_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc14_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_.push([_loc16_,_loc5_,_loc13_,_loc14_]);
            _loc8_++;
         }
         DetectionTheftControl.getInstance().spyArrayArray = _loc6_;
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "SpyBaseData":1,
            "Desc":_loc17_,
            "type":1
         });
         ReportLogUtils.send(_loc3_,"receivePositionData");
         DetectionTheftControl.getInstance().updateOfficerPanel();
      }
      
      private static function compareTask1(param1:SpyPositionData, param2:SpyPositionData) : int
      {
         return param1.sort - param2.sort;
      }
      
      private static function receiveSpyRankData(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc16_:int = 0;
         var _loc5_:String = null;
         var _loc14_:int = 0;
         var _loc11_:int = 0;
         var _loc17_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:SpyRankData = null;
         var _loc12_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc13_:Array = [];
         var _loc15_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc8_ = 0;
         while(_loc8_ < _loc15_)
         {
            _loc16_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc14_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc11_ = int(ByteArrayUtilsForRead.readInt(param1));
            if(_loc12_ == 1)
            {
               _loc17_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc9_ = int(ByteArrayUtilsForRead.readInt(param1));
            }
            _loc2_ = new SpyRankData();
            _loc2_.playerId = _loc16_;
            _loc2_.playerName = _loc5_;
            _loc2_.totalScore = _loc14_;
            _loc2_.score = _loc11_;
            _loc2_.position = _loc17_;
            _loc2_.isSpy = _loc9_;
            _loc13_.push(_loc2_);
            _loc8_++;
         }
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc18_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:SpyRankData = new SpyRankData();
         _loc4_.playerId = GameData.me.id;
         _loc4_.playerName = GameData.me.name;
         _loc4_.totalScore = _loc3_;
         _loc4_.score = _loc10_;
         _loc4_.position = _loc7_;
         _loc4_.isSpy = _loc6_;
         _loc4_.sort = _loc18_;
         if(_loc12_ == 1)
         {
            DetectionTheftControl.getInstance().meYesterdayRank = _loc4_;
            DetectionTheftControl.getInstance().spyYesterdayRankArray = _loc13_;
         }
         else
         {
            DetectionTheftControl.getInstance().meTodayRank = _loc4_;
            DetectionTheftControl.getInstance().spyTodayRankArray = _loc13_;
         }
         DetectionTheftControl.getInstance().updateRankingPanel();
      }
      
      private static function receiveSpyNationList(param1:ByteArray) : void
      {
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc17_:int = 0;
         var _loc23_:int = 0;
         var _loc7_:String = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc19_:int = 0;
         var _loc13_:int = 0;
         var _loc21_:int = 0;
         var _loc15_:int = 0;
         var _loc2_:SpyNationData = null;
         _loc9_ = 0;
         var _loc20_:int = 0;
         var _loc14_:Array = [];
         var _loc22_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         DetectionTheftControl.getInstance().CDTime = _loc8_;
         var _loc16_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc9_ = 0;
         while(_loc9_ < _loc16_)
         {
            _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc17_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc23_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc7_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc10_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc11_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc19_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc13_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc21_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc15_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc2_ = new SpyNationData();
            _loc2_.index = _loc6_;
            _loc2_.playerId = _loc17_;
            _loc2_.spyId = _loc23_;
            _loc2_.playerName = _loc7_;
            _loc2_.gp = _loc10_;
            _loc2_.sexNum = _loc11_;
            _loc2_.nation = _loc19_;
            _loc2_.score = _loc13_;
            _loc2_.state = _loc21_;
            _loc2_.catchError = _loc15_;
            _loc14_.push(_loc2_);
            _loc9_++;
         }
         DetectionTheftControl.getInstance().spyNationTotalNum = _loc22_;
         DetectionTheftControl.getInstance().spyNationArray = _loc14_;
         var _loc18_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:Array = [];
         var _loc12_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc9_ = 0;
         while(_loc9_ < _loc12_)
         {
            _loc20_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_.push(_loc20_);
            _loc9_++;
         }
         DetectionTheftControl.getInstance().catchCount = _loc18_;
         DetectionTheftControl.getInstance().catchNum = _loc4_;
         DetectionTheftControl.getInstance().rewardArray = _loc5_;
         DetectionTheftControl.getInstance().updateCatchPanel();
         DetectionTheftControl.getInstance().closeTipPanel();
      }
      
      private static function receiveSpyPositionRecall(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("罢免成功");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "SpyPositionRecall":1,
                  "playerid":_loc2_
               });
               ReportLogUtils.send(_loc3_,"receiveSpy");
               SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":4});
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("权限不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("次数不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已罢免");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
      
      private static function receiveSpySetSpy(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("任命成功");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "SpySetSpy":1,
                  "playerid":_loc2_
               });
               ReportLogUtils.send(_loc3_,"receiveSpy");
               DetectionTheftControl.getInstance().closeTipPanel();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("权限不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("次数不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已罢免");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("已满员");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("已任命，请等待");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
      
      private static function receiveSpyRespSpy(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("操作成功");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "SpyRespSpy":1,
                  "playerid":_loc2_
               });
               ReportLogUtils.send(_loc3_,"receiveSpy");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("权限不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("数据不存在");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已任命");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("已满员");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
      
      private static function receiveSpyCatchSpy(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         _loc3_ = null;
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc4_ - 1)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("权限不足");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("次数不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("cd时间未到");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("时间未到");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("数据不存在");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("已逃逸");
               break;
            case 6:
               PromptControl.getInstance().autoDestroyText("已被捕");
               break;
            case 7:
               PromptControl.getInstance().autoDestroyText("操作成功，抓捕成功");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "SpyCatchSpy":1,
                  "playerid":_loc2_,
                  "type":1
               });
               ReportLogUtils.send(_loc3_,"receiveSpy");
               break;
            case 8:
               PromptControl.getInstance().autoDestroyText("操作成功，抓捕失败");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "SpyCatchSpy":1,
                  "playerid":_loc2_,
                  "type":2
               });
               ReportLogUtils.send(_loc3_,"receiveSpy");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
      
      private static function receiveCatchReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领奖成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "SpyCatchReward":1,
                  "rewardId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveSpy");
               DetectionTheftControl.getInstance().closeTipPanel();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已领奖");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未达成");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
      
      private static function receiveSpyClueList(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc8_:Array = [];
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc7_ = 0;
         while(_loc7_ < _loc2_)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc5_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc8_.push([_loc3_,_loc6_,_loc4_,_loc5_]);
            _loc7_++;
         }
         DetectionTheftControl.getInstance().clueArray = _loc8_;
         DetectionTheftControl.getInstance().updateCluePanel();
      }
      
      private static function receiveSpyExchangeClue(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc3_:String = ByteArrayUtilsForRead.readUTF(param1);
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("兑换成功");
               if(_loc3_)
               {
                  DetectionTheftControl.getInstance().curPanelTip = 6;
                  DetectionTheftControl.getInstance().clueContent = _loc3_;
               }
               else
               {
                  DetectionTheftControl.getInstance().curPanelTip = 4;
               }
               DetectionTheftControl.getInstance().opentipPanel();
               SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":4});
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("道具不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("今天已兑换");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("时间未到");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc2_);
         }
      }
      
      private static function receiveSpyHide(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("伪装成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "SpyHide":1
               });
               ReportLogUtils.send(_loc2_,"receiveSpy");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("道具不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("隐匿时间未过");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc3_);
         }
      }
      
      private static function receiveSpyCommit(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("已提交");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "SpyCommit":1
               });
               ReportLogUtils.send(_loc2_,"receiveSpy");
               SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":3});
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("不是侦侯");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("时间未到");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("没有可提交的积分");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("已逃逸");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("已被捕");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc3_);
         }
      }
      
      private static function receiveSpyCommitReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "SpyCommitReward":1
               });
               ReportLogUtils.send(_loc2_,"receiveSpy");
               DetectionTheftControl.getInstance().closeTipPanel();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc3_);
         }
      }
   }
}

