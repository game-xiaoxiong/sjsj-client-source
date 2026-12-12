package func.barracks.protocal
{
   import control.prompt.PromptWindowControl;
   import control.ui.ChatMessageControl;
   import data.DataChatMsg;
   import data.GameData;
   import data.PlayerData;
   import data.ServerList;
   import data.friendData.ReceiveChatMsgData;
   import data.newTask.NewSubTaskData;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.setTimeout;
   import func.barracks.BarracksModule;
   import func.barracks.data.BarracksDataControl;
   import func.barracks.data.BarracksPlayerData;
   import func.barracks.data.GodCampIconConfigData;
   import func.barracks.data.GodCampIconConfigDataItem;
   import func.barracks.data.GodCampMemberData;
   import func.barracks.data.GodCampMissionData;
   import func.barracks.godCamp.GodCampBuildingData;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.godCamp.GodCampIconData;
   import func.barracks.godCamp.GodCampOpResult;
   import func.barracks.godCamp.GodCampRecommendItem;
   import func.barracks.godCamp.godcampBless.GodCampBlessDataControl;
   import func.barracks.godCamp.ui.GodCampPanel;
   import func.barracks.invite.BarracksInviteDataControl;
   import func.barracks.invite.BarracksInviteModule;
   import func.gradualOpen.GradualOpenModule;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.KingdomDataControl;
   import func.mission.DataSubMissionControl;
   import func.nation.UnitedNationsModule;
   import net.Gateway;
   import net.protocol.logon.Send;
   import risk.sociaty.RickSociatyNameRequest;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ReportLogUtils;
   import utils.StringUtil;
   
   public class GodCampCallback
   {
      
      private static var g_instance:BarracksDataControl = BarracksDataControl.getInstance();
      
      private static var m_checkGodMemberDic:Dictionary = new Dictionary();
      
      private static var m_checkRecommendDic:Dictionary = new Dictionary();
      
      public function GodCampCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30528,receive_barracks_data_local);
         Gateway.register(30530,receive_barracks_data_remote);
         Gateway.register(30517,receive_barracks_basic_data);
         Gateway.register(30519,receive_barracks_members_data);
         Gateway.register(30580,receiveRenameRet);
         Gateway.register(30520,receive_apply_list);
         Gateway.register(30521,receive_barracks_memberLineStatus);
         Gateway.register(30522,receive_barracks_notice);
         Gateway.register(30523,receive_barracks_res);
         Gateway.register(30524,receive_barracks_mission);
         Gateway.register(30595,receive_set_icon_ret);
         Gateway.register(30593,receive_buy_icon_ret);
         Gateway.register(30584,receive_bless_data);
         Gateway.register(30516,receive_recommended_barracks_list);
         Gateway.register(30544,receiveCreateBarracks);
         Gateway.register(30518,receiveMemberData);
         Gateway.register(30526,receive_barracks_op_result);
         Gateway.register(30525,receive_barracks_ret);
         Gateway.register(30556,receive_barrack_search);
         Gateway.register(30570,retGetReward);
         Gateway.register(30568,retTakeMission);
         Gateway.register(30566,retRefreshMission);
         Gateway.register(30572,retAlterPos);
         Gateway.register(30574,retDismiss);
         Gateway.register(30576,retGetEnergy);
         Gateway.register(30578,retGetVitality);
         Gateway.register(30546,receiveKickSoldier);
         Gateway.register(30550,receiveQuitBarracks);
         Gateway.register(30534,receiveJoinBarracks);
         Gateway.register(30532,receiveRecruitList);
         Gateway.register(30540,receiveBarracksInvite);
         Gateway.register(30542,generalReceiveAnswerForBarracks);
         Gateway.register(30548,receiveAnswerForBarracks);
         Gateway.register(8227,receiveNotify);
         Gateway.register(30552,receiveUpgradeRes);
         Gateway.register(30588,onRetST_UPGRADE_BARRACKS_BLESSING);
         Gateway.register(30586,onRetST_BARRACKS_BLESS);
         Gateway.register(30581,receivePkReward);
         Gateway.register(30591,receive_icon_data);
         Gateway.register(30981,receive_impeach_data);
         Gateway.register(30979,receive_setImpeach_data);
      }
      
      private static function receive_set_icon_ret(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -2)
         {
            case 0:
               PromptControl.getInstance().debugText("权限不够");
               break;
            case 1:
               PromptControl.getInstance().debugText("没有神军营");
         }
      }
      
      private static function receive_buy_icon_ret(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -3)
         {
            case 0:
               PromptControl.getInstance().debugText("没有该icon");
               break;
            case 1:
               PromptControl.getInstance().debugText("权限不够");
               break;
            case 2:
               PromptControl.getInstance().debugText("没有神军营");
         }
      }
      
      private static function onRetST_BARRACKS_BLESS(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -3)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("祝福类型不对");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("能量不够");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("没有神军营");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("充能成功");
         }
      }
      
      private static function onRetST_UPGRADE_BARRACKS_BLESSING(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -2)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("权限不够");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("没有神军营");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("升级成功");
         }
      }
      
      private static function receiveRenameRet(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -10)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("名字过长");
               break;
            case 7:
               PromptControl.getInstance().autoDestroyText("没有改名卡");
               break;
            case 8:
               PromptControl.getInstance().autoDestroyText("没有权限");
               break;
            case 9:
               PromptControl.getInstance().autoDestroyText("没有神军营");
         }
      }
      
      private static function receivePkReward(param1:ByteArray) : void
      {
         var _loc5_:PropBaseData = null;
         var _loc2_:Array = ByteArrayUtils.readArrayInfo(param1,2,2);
         var _loc6_:String = "胜利奖励：";
         var _loc3_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc6_,"系统提示");
         _loc3_.yesLabel = "太棒了";
         for(var _loc4_:String in _loc2_)
         {
            _loc5_ = GameData.g_propList.getProp(int(_loc4_));
            if(_loc5_)
            {
               _loc5_.curHeapNum = _loc2_[_loc4_];
               _loc3_.pustProp(_loc5_);
            }
         }
         PromptWindowControl.getInstance().prompt(_loc3_);
      }
      
      private static function retAlterPos(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -3)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("没有权限");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("没有设定这个职位");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("没有神军营");
               break;
            case 3:
         }
      }
      
      private static function retDismiss(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -2)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("权限不够");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("没有神军营");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("操作成功");
         }
      }
      
      private static function retRefreshMission(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -2)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("权限不够");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("没有神军营");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("刷新成功");
         }
      }
      
      private static function retGetEnergy(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -3)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("能量槽满");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("权限不够");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("没有神军营");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("领取成功");
         }
      }
      
      private static function retGetVitality(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -3)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("活力值已满");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("权限不够");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("没有神军营");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("领取成功");
         }
      }
      
      private static function retTakeMission(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -2)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("任务不存在");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("没有神军营");
               break;
            case 2:
         }
      }
      
      private static function retGetReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -15)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("任务未完成");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("不能重复再领");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("未领取该 任务");
               break;
            case 13:
               PromptControl.getInstance().autoDestroyText("任务不存在");
               break;
            case 14:
               PromptControl.getInstance().autoDestroyText("没有神军营");
               break;
            case 15:
               PromptControl.getInstance().autoDestroyText("获得" + GodCampControl.getInstance().rewardTip);
         }
      }
      
      private static function receive_barrack_search(param1:ByteArray) : void
      {
         var _loc2_:GodCampBuildingData = KingdomDataControl.getInstance().getBuildingData(8) as GodCampBuildingData;
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc8_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc6_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc9_:GodCampRecommendItem = new GodCampRecommendItem();
         _loc9_.barrackId = _loc5_;
         _loc9_.barrackName = _loc3_;
         _loc9_.barrackLv = _loc4_;
         _loc9_.soliderCount = _loc7_;
         _loc9_.generalName = _loc8_;
         _loc9_.externalNotice = _loc6_;
         _loc2_.currentSearchItem = _loc9_;
         GodCampControl.getInstance().updateGodCampPanel("Search",11);
      }
      
      private static function fixServerBug(param1:int, param2:int) : void
      {
      }
      
      private static function receive_barracks_ret(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc6_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc8_:String = "";
         fixServerBug(_loc4_,_loc9_);
         if(_loc9_ == 1)
         {
            switch(_loc5_)
            {
               case 12:
                  PromptControl.getInstance().debugText("同意申请成功");
                  _loc8_ = "同意申请";
                  break;
               case 10:
                  GodCampControl.getInstance().update(10);
                  PromptControl.getInstance().debugText("申请成功");
                  _loc8_ = "申请";
                  break;
               case 1:
                  GodCampControl.getInstance().openGodCampPanel("MainView");
                  GodCampControl.getInstance().getGodCampPanel("Create").hide();
                  UnitedNationsModule.getInstance().closePanel();
                  PromptControl.getInstance().autoDestroyText("创建成功");
                  PromptControl.getInstance().debugText("创建   成功");
                  _loc8_ = "创建";
                  break;
               case 11:
                  GodCampControl.getInstance().getGodCampPanel("Verify").hide();
                  PromptControl.getInstance().debugText("拒绝申请  成功");
                  _loc8_ = "拒绝申请";
                  break;
               case 5:
                  GodCampControl.getInstance().getGodCampPanel("Donate").hide();
                  PromptControl.getInstance().autoDestroyText("捐献成功");
                  PromptControl.getInstance().debugText("捐献   成功");
                  _loc8_ = "捐献";
                  break;
               case 8:
                  PromptControl.getInstance().debugText("获取remote数据    成功");
                  break;
               case 2:
                  PromptControl.getInstance().autoDestroyText("加入成功,赶快去神军营看看吧");
                  GodCampControl.getInstance().closeAllPanel();
                  GodCampControl.getInstance().getGodCampPanel("Search").hide();
                  PromptControl.getInstance().debugText("加入   成功");
                  _loc8_ = "加入";
                  break;
               case 4:
                  PromptControl.getInstance().debugText("剔除   成功");
                  _loc8_ = "剔除";
                  break;
               case 3:
                  GodCampControl.getInstance().closeAllPanel();
                  PromptControl.getInstance().debugText("退出  成功");
                  _loc8_ = "退出";
                  break;
               case 15:
                  GodCampControl.getInstance().sendNote(3);
                  PromptControl.getInstance().autoDestroyText("刷新任务成功");
                  _loc8_ = "刷新任务";
                  break;
               case 9:
                  PromptControl.getInstance().debugText("搜索    成功");
                  break;
               case 6:
                  GodCampControl.getInstance().sendNote(2);
                  PromptControl.getInstance().autoDestroyText("升级成功");
                  _loc8_ = "升级";
                  break;
               case 18:
                  PromptControl.getInstance().autoDestroyText("修改成功");
                  GodCampControl.getInstance().getGodCampPanel("Position").hide();
                  _loc8_ = "修改职位";
                  break;
               case 19:
                  GodCampControl.getInstance().sendNote(5);
                  PromptControl.getInstance().autoDestroyText("修改成功");
                  GodCampControl.getInstance().getGodCampPanel("ChangeName").hide();
                  _loc8_ = "改名";
                  break;
               case 23:
                  GodCampControl.getInstance().sendNote(6);
                  PromptControl.getInstance().autoDestroyText("转让成功，你现在是普通成员");
                  GodCampControl.getInstance().getGodCampPanel("Position").hide();
                  _loc8_ = "转让";
                  break;
               case 25:
                  PromptControl.getInstance().autoDestroyText("充能成功");
                  _loc8_ = "充能";
                  break;
               case 26:
                  GodCampControl.getInstance().getGodCampPanel("Levelup").hide();
                  PromptControl.getInstance().autoDestroyText("升级成功");
                  break;
               case 27:
                  PromptControl.getInstance().autoDestroyText("祈祷成功");
                  break;
               case 28:
                  PromptControl.getInstance().autoDestroyText("购买成功");
                  break;
               case 29:
                  PromptControl.getInstance().autoDestroyText("保存成功");
                  GodCampControl.getInstance().getGodCampPanel("SetIcon").hide();
                  break;
               case 14:
                  if(GodCampControl.getInstance().godCampFuncData.dismissTime == 0)
                  {
                     PromptControl.getInstance().autoDestroyText("操作成功");
                  }
                  else
                  {
                     PromptControl.getInstance().autoDestroyText("操作成功");
                  }
                  _loc8_ = "解散";
            }
            if(_loc8_ != "")
            {
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "godCampId":_loc4_,
                  "godCampName":_loc6_,
                  "godCampLvl":_loc7_,
                  "action":_loc8_,
                  "opType":_loc5_
               });
               ReportLogUtils.send(_loc3_,"godCampAction");
            }
         }
         else
         {
            switch(_loc9_)
            {
               case -1:
                  PromptControl.getInstance().autoDestroyText("你搜索的神军营不存在");
                  PromptControl.getInstance().debugText("OPE_BARRACKS_NOT_CREATED");
                  break;
               case -2:
                  PromptControl.getInstance().autoDestroyText("该名字已存在,请重新命名");
                  PromptControl.getInstance().debugText("OPE_BARRACKS_ALREADY_EXIST");
                  break;
               case -3:
                  PromptControl.getInstance().autoDestroyText("创建失败");
                  PromptControl.getInstance().debugText("OPE_BARRACKS_CREATE_FAILED");
                  break;
               case -4:
                  PromptControl.getInstance().autoDestroyText("该军营申请人数过多");
                  PromptControl.getInstance().debugText("OPE_BARRACKS_FULL");
                  break;
               case -5:
                  PromptControl.getInstance().debugText("OPE_BARRACKS_OP_DENIED");
                  break;
               case -6:
                  PromptControl.getInstance().debugText("OPE_BARRACKS_LEVEL_OVERSTEP");
                  break;
               case -7:
                  PromptControl.getInstance().debugText("缺少资源");
                  break;
               case -8:
                  PromptControl.getInstance().debugText("OPE_PARAM_ERR");
                  break;
               case -9:
                  PromptControl.getInstance().debugText("OPE_APPLICANT_NOT_EXIST");
                  break;
               case -10:
                  PromptControl.getInstance().debugText("OPE_MEMBER_NOT_EXIST");
                  break;
               case -11:
                  PromptControl.getInstance().autoDestroyText("该职位人数已满，升级军营可以提高职位人数");
                  break;
               case -12:
                  PromptControl.getInstance().autoDestroyText("恢复神军营");
                  break;
               case -13:
                  PromptControl.getInstance().autoDestroyText("三天后正式解散");
                  break;
               case -14:
                  PromptControl.getInstance().autoDestroyText("1至2秒后重试");
                  break;
               case -15:
                  PromptControl.getInstance().autoDestroyText("请等待冷却");
                  break;
               case -16:
                  PromptControl.getInstance().autoDestroyText("该祝福未开启");
                  break;
               case -17:
                  PromptControl.getInstance().autoDestroyText("已经充能了");
                  break;
               case -18:
                  PromptControl.getInstance().autoDestroyText("已经拥有");
                  break;
               case -100:
                  PromptControl.getInstance().autoDestroyText("申请失败");
            }
         }
      }
      
      private static function receive_barracks_op_result(param1:ByteArray) : void
      {
         var _panel:GodCampPanel;
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var realQuit:*;
         var _recvBuf:ByteArray = param1;
         var _godcampData:GodCampBuildingData = KingdomDataControl.getInstance().getBuildingData(8) as GodCampBuildingData;
         var _pid_from:int = int(ByteArrayUtilsForRead.readInt(_recvBuf));
         var _acc_from:String = ByteArrayUtilsForRead.readUTF(_recvBuf);
         var _name_from:String = ByteArrayUtilsForRead.readUTF(_recvBuf);
         var _op_type:int = int(ByteArrayUtilsForRead.readInt(_recvBuf));
         var _result:int = int(ByteArrayUtilsForRead.readInt(_recvBuf));
         var _barracks_id:int = int(ByteArrayUtilsForRead.readInt(_recvBuf));
         var _barracks_name:String = ByteArrayUtilsForRead.readUTF(_recvBuf);
         var _opResult:GodCampOpResult = new GodCampOpResult();
         _opResult.pidFrom = _pid_from;
         _opResult.accountFrom = _acc_from;
         _opResult.nameFrom = _name_from;
         _opResult.opType = _op_type;
         _opResult.result = _result;
         _opResult.barrackId = _barracks_id;
         _opResult.barrackName = _barracks_name;
         switch(_op_type - 4)
         {
            case 0:
               GodCampControl.getInstance().pushOpResult(_opResult);
               _panel = GodCampControl.getInstance().getGodCampPanel("MainView");
               if(_panel && _panel.isPopUp)
               {
                  realQuit = function():void
                  {
                     KingdomModule.getInstance().update(8);
                     GodCampControl.getInstance().closeAllPanel();
                  };
                  _str = "你已经被请出军营[" + _barracks_name + "]";
                  _prompt = new PromptMsgCanCallBack(_str,"系统提示",3);
                  _prompt.yesLabel = "确认";
                  _prompt.yesCallBack = GodCampControl.getInstance().closeAllPanel;
                  _prompt.noCallBack = GodCampControl.getInstance().closeAllPanel;
                  PromptWindowControl.getInstance().prompt(_prompt);
               }
               break;
            case 8:
               GodCampControl.getInstance().pushOpResult(_opResult);
               break;
            case 10:
               GodCampControl.getInstance().closeAllPanel();
               GodCampControl.getInstance().pushOpResult(_opResult);
               break;
            case 11:
               GodCampControl.getInstance().requestRemote();
               break;
            case 14:
               GodCampControl.getInstance().requestRemote();
         }
      }
      
      public static function checkName(param1:String, param2:int, param3:int = 0) : void
      {
         var txt:String = param1;
         var type:int = param2;
         var pid:int = param3;
         var onCallBack:Function = function():void
         {
            Send.sendIsBadName(type,0,pid);
         };
         var failCallback:Function = function():void
         {
            Send.sendIsBadName(type,1,pid);
         };
         RickSociatyNameRequest.checkName(txt,onCallBack,failCallback,false,true);
      }
      
      private static function receive_barracks_basic_data(param1:ByteArray, param2:Boolean = false) : void
      {
         var _loc11_:int = 0;
         if(param2 == false)
         {
            _loc11_ = int(ByteArrayUtilsForRead.readInt(param1));
         }
         var _loc6_:GodCampBuildingData = KingdomDataControl.getInstance().getBuildingData(8) as GodCampBuildingData;
         var _loc4_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc12_:int = DateManage.getInstance().getTime().time / 1000;
         if(_loc12_ - _loc5_ > 1209600)
         {
            if(_loc10_ == 0)
            {
               checkName(_loc4_,3);
            }
         }
         _loc6_.dismissTime = _loc8_;
         _loc6_.godCampName = _loc4_;
         _loc6_.generalId = _loc7_;
         _loc6_.level = _loc9_;
         if(param2 == false)
         {
            GodCampControl.getInstance().update(1);
         }
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "godCampId":_loc6_.godcampId,
            "godCampName":_loc6_.godCampName,
            "godCampLvl":_loc6_.level,
            "generalId":_loc6_.generalId
         });
         ReportLogUtils.send(_loc3_,"godCampBasic");
      }
      
      private static function receive_barracks_members_data(param1:ByteArray, param2:Boolean = false) : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         if(param2 == false)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
         }
         var _loc4_:GodCampBuildingData = KingdomDataControl.getInstance().getBuildingData(8) as GodCampBuildingData;
         _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
         _loc4_.clearMemberPlayer();
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            receiveMemberData(param1,_loc4_,true,true);
            _loc6_++;
         }
         if(param2 == false)
         {
            GodCampControl.getInstance().update(3);
         }
      }
      
      private static function receive_barracks_memberLineStatus(param1:ByteArray, param2:Boolean = false) : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         if(param2 == false)
         {
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
         }
         var _loc5_:GodCampBuildingData = KingdomDataControl.getInstance().getBuildingData(8) as GodCampBuildingData;
         _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
         _loc8_ = 0;
         while(_loc8_ < _loc6_)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc7_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_.getMemberData(_loc3_).lineStatus = _loc7_;
            _loc8_++;
         }
         _loc5_.memberPlayerVec.sort(sortMember);
         if(param2 == false)
         {
            GodCampControl.getInstance().update(3);
         }
      }
      
      private static function sortMember(param1:GodCampMemberData, param2:GodCampMemberData) : int
      {
         if(param1.memberType < param2.memberType)
         {
            return -2;
         }
         if(param1.lineStatus > param2.lineStatus)
         {
            return -1;
         }
         return 1;
      }
      
      private static function receive_barracks_data_remote(param1:ByteArray) : void
      {
         var _loc7_:Array = null;
         var _loc6_:int = 0;
         var _loc9_:GodCampIconConfigDataItem = null;
         var _loc5_:int = int(ByteArrayUtilsForRead.readShort(param1));
         GodCampControl.getInstance().m_isAlert = _loc5_;
         var _loc3_:GodCampBuildingData = KingdomDataControl.getInstance().getBuildingData(8) as GodCampBuildingData;
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         if(_loc4_ != _loc3_.myMemberData.godCampId)
         {
            return;
         }
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc3_.godcampId = _loc4_;
         _loc3_.createTime = _loc8_;
         receive_barracks_basic_data(param1,true);
         receive_barracks_members_data(param1,true);
         receive_barracks_memberLineStatus(param1,true);
         receive_barracks_notice(param1,true);
         receive_barracks_res(param1,true);
         receive_barracks_mission(param1,true);
         receive_apply_list(param1,true);
         receive_bless_data(param1,true);
         receive_icon_data(param1,true);
         var _loc2_:GodCampMemberData = GodCampControl.getInstance().godCampFuncData.myMemberData;
         if(_loc2_.playerData.id == GameData.me.id)
         {
            _loc2_.playerData.godCampId = GodCampControl.getInstance().godCampFuncData.godcampId;
            _loc2_.playerData.godCampLv = GodCampControl.getInstance().godCampFuncData.level;
            _loc2_.playerData.godCampMemberType = _loc2_.memberType;
            _loc2_.playerData.godCampName = GodCampControl.getInstance().godCampFuncData.godCampName;
            _loc7_ = GodCampControl.getInstance().myGodCampIconData.currentIndexArr;
            _loc6_ = 1;
            while(_loc6_ < _loc7_.length)
            {
               _loc9_ = GodCampIconConfigData.getInstance().getItem(_loc7_[_loc6_]);
               if(_loc9_)
               {
                  _loc2_.playerData.currentIcon[_loc6_] = _loc9_.res;
               }
               else
               {
                  _loc2_.playerData.currentIcon[_loc6_] = "";
               }
               _loc6_++;
            }
         }
         GodCampControl.getInstance().update(0);
      }
      
      private static function receive_icon_data(param1:ByteArray, param2:Boolean = false) : void
      {
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         var _loc5_:int = 0;
         if(param2 == false)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
         }
         var _loc4_:GodCampIconData = GodCampControl.getInstance().myGodCampIconData;
         _loc4_.currentIndexArr = [0,0,0,0,0];
         _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
         _loc7_ = 1;
         while(_loc7_ <= _loc6_)
         {
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc10_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_.currentIndexArr[_loc8_] = _loc10_;
            _loc7_++;
         }
         _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
         _loc4_.buyedArr = [];
         _loc9_ = 0;
         while(_loc9_ < _loc6_)
         {
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_.buyedArr.push(_loc5_);
            _loc9_++;
         }
         if(param2 == false)
         {
            GodCampControl.getInstance().update(9);
         }
      }
      
      private static function receive_impeach_data(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc9_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Array = [];
         var _loc7_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc9_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc2_.push([_loc5_,_loc9_,_loc3_]);
            _loc6_++;
         }
         _loc2_.sort(sortImpeach);
         GodCampControl.getInstance().m_isJointImpeach = _loc7_;
         GodCampControl.getInstance().m_impeachEndTime = _loc8_;
         GodCampControl.getInstance().m_ImpeachList = _loc2_;
      }
      
      private static function sortImpeach(param1:Array, param2:Array) : int
      {
         if(int(param1[1]) != int(param2[1]))
         {
            return int(param2[1]) - int(param1[1]);
         }
         var _loc4_:int = getImpeachMemberType(int(param1[0]));
         var _loc3_:int = getImpeachMemberType(int(param2[0]));
         if(_loc4_ != _loc3_)
         {
            return _loc4_ - _loc3_;
         }
         if(int(param1[2]) != int(param2[2]))
         {
            return int(param1[2]) - int(param2[2]);
         }
         return 0;
      }
      
      private static function getImpeachMemberType(param1:int) : int
      {
         var _loc2_:GodCampBuildingData = KingdomDataControl.getInstance().getBuildingData(8) as GodCampBuildingData;
         if(_loc2_ && _loc2_.memberPlayerVec)
         {
            for each(var _loc3_:GodCampMemberData in _loc2_.memberPlayerVec)
            {
               if(int(_loc3_.playerData.id) == param1)
               {
                  return _loc3_.memberType;
               }
            }
         }
         return 2147483647;
      }
      
      private static function receive_setImpeach_data(param1:ByteArray) : void
      {
         var _loc5_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:GodCampPanel = GodCampControl.getInstance().getGodCampPanel("MainView") as GodCampPanel;
         switch(_loc5_)
         {
            case 0:
               if(_loc2_)
               {
                  GodCampControl.getInstance().m_isJointImpeach = 1;
                  _loc2_.showImpeachList();
               }
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("军营长离线时间不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("你已参与弹劾了");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc5_);
         }
         if(_loc5_ != 0 && _loc2_)
         {
            _loc2_.showMemberList();
         }
      }
      
      private static function receive_bless_data(param1:ByteArray, param2:Boolean = false) : void
      {
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc13_:int = 0;
         var _loc11_:int = 0;
         var _loc3_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         if(param2 == false)
         {
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
         }
         var _loc12_:GodCampBuildingData = KingdomDataControl.getInstance().getBuildingData(8) as GodCampBuildingData;
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc8_ = 0;
         while(_loc8_ < _loc6_)
         {
            _loc13_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc11_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            GodCampBlessDataControl.getInstance().blessEnergyArr[_loc13_] = _loc3_;
            GodCampBlessDataControl.getInstance().blessLevelArr[_loc13_] = _loc11_;
            _loc8_++;
         }
         GodCampBlessDataControl.getInstance().blessChargeTime = 0;
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc9_ = 0;
         while(_loc9_ < _loc10_)
         {
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc7_ = int(ByteArrayUtilsForRead.readInt(param1));
            if(GameData.me.id == _loc4_)
            {
               GodCampBlessDataControl.getInstance().blessChargeTime = _loc7_;
            }
            _loc9_++;
         }
         if(param2 == false)
         {
            GodCampControl.getInstance().update(8);
         }
      }
      
      private static function receive_barracks_data_local(param1:ByteArray) : void
      {
         var _loc21_:int = 0;
         var _loc6_:int = 0;
         var _loc27_:String = null;
         var _loc24_:int = 0;
         var _loc2_:GodCampMissionData = null;
         var _loc30_:NewSubTaskData = null;
         var _loc26_:int = 0;
         var _loc13_:int = 0;
         var _loc8_:int = 0;
         var _loc22_:int = 0;
         var _loc20_:int = 0;
         var _loc28_:int = 0;
         var _loc25_:int = 0;
         var _loc16_:int = 0;
         var _loc14_:int = 0;
         _loc26_ = 0;
         var _loc12_:GodCampBuildingData = KingdomDataControl.getInstance().getBuildingData(8) as GodCampBuildingData;
         var _loc17_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc19_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc23_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc11_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:Array = [];
         _loc21_ = 0;
         while(_loc21_ < _loc11_)
         {
            _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc27_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc4_.push({
               "id":_loc6_,
               "name":_loc27_
            });
            _loc21_++;
         }
         var _loc15_:Boolean = ByteArrayUtilsForRead.readInt(param1) == 1;
         _loc11_ = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:Dictionary = new Dictionary();
         _loc24_ = 0;
         while(_loc24_ < _loc11_)
         {
            _loc2_ = new GodCampMissionData();
            _loc30_ = DataSubMissionControl.getInstance().receiveSubMissionData(param1);
            _loc2_.rewardStatus = ByteArrayUtilsForRead.readInt(param1);
            _loc2_.rewardId = ByteArrayUtilsForRead.readInt(param1);
            _loc2_.takeStatus = 1;
            _loc2_.missionCondItem = _loc30_;
            _loc5_[_loc30_.id] = _loc2_;
            _loc24_++;
         }
         _loc12_.missionDataDic = _loc5_;
         var _loc18_:int = int(ByteArrayUtilsForRead.readInt(param1));
         GodCampControl.getInstance().update(6);
         GodCampBlessDataControl.getInstance().blessBuffArr = [];
         GodCampBlessDataControl.getInstance().blessPrayArr = [];
         _loc11_ = int(ByteArrayUtilsForRead.readInt(param1));
         _loc26_ = 0;
         while(_loc26_ < _loc11_)
         {
            _loc13_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            GodCampBlessDataControl.getInstance().blessBuffArr[_loc13_] = _loc8_;
            _loc26_++;
         }
         _loc11_ = int(ByteArrayUtilsForRead.readInt(param1));
         _loc22_ = 0;
         while(_loc22_ < _loc11_)
         {
            _loc20_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc28_ = int(ByteArrayUtilsForRead.readInt(param1));
            GodCampBlessDataControl.getInstance().blessPrayArr[_loc20_] = _loc28_;
            _loc22_++;
         }
         GodCampControl.getInstance().update(8);
         var _loc3_:GodCampIconData = GodCampControl.getInstance().myGodCampIconData;
         _loc3_.currentIndexArr = [0,0,0,0,0];
         _loc11_ = int(ByteArrayUtilsForRead.readInt(param1));
         _loc25_ = 0;
         while(_loc25_ < _loc11_)
         {
            _loc16_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc14_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc3_.currentIndexArr[_loc16_] = _loc14_;
            _loc25_++;
         }
         var _loc29_:int = param1.readInt();
         var _loc7_:Array = [];
         _loc26_ = 0;
         while(_loc26_ < _loc29_)
         {
            _loc7_[_loc26_] = param1.readInt();
            _loc26_++;
         }
         GodCampControl.getInstance().taskExploitList = _loc7_;
         if(_loc19_ == 0)
         {
            _loc23_ = 0;
            _loc12_.level = 0;
         }
         _loc12_.isOpen = _loc17_;
         _loc12_.myMemberData.godCampId = _loc19_;
         _loc12_.myMemberData.memberType = _loc23_;
         _loc12_.myMemberData.joinTime = _loc10_;
         _loc12_.myMemberData.quitTime = _loc9_;
         _loc12_.applicantGodCampIdArr = _loc4_;
         if(_loc19_ == 0 && _loc15_ == false)
         {
            GodCampSend.requestEnterBarracksRecruit();
         }
         GodCampControl.getInstance().update(10);
      }
      
      public static function receiveLocalData(param1:ByteArray) : void
      {
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc4_ == 0)
         {
            g_instance.close_barracks = true;
            return;
         }
         g_instance.close_barracks = false;
         var _loc6_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc7_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:String = ByteArrayUtilsForRead.readUTF(param1);
         g_instance.status = _loc6_;
         g_instance.quit_time_stamp = _loc2_ + 28800;
         if(_loc5_ == 1)
         {
            g_instance.isInList = true;
         }
         else
         {
            g_instance.isInList = false;
         }
         switch(_loc6_ - 2)
         {
            case 0:
            case 3:
               g_instance.myData = receivePlayerData(param1);
         }
         BarracksModule.getInstance().tryOpen();
      }
      
      private static function checkRecommendGodNameRisk(param1:GodCampRecommendItem, param2:int) : void
      {
         var item:GodCampRecommendItem = param1;
         var count:int = param2;
         setTimeout(function():void
         {
            if(!m_checkRecommendDic[item.barrackName])
            {
               if(StringUtil.getMaskWord().IsKeyWord(item.barrackName) == 1)
               {
                  item.barrackName = CommonUtils.getBadDefaultName();
               }
               m_checkRecommendDic[item.barrackName] = item;
            }
            else
            {
               item.barrackName = m_checkRecommendDic[item.barrackName].barrackName;
            }
         },300 * count);
      }
      
      private static function checkRecommendGodGeneralNameRisk(param1:GodCampRecommendItem, param2:int) : void
      {
         var item:GodCampRecommendItem = param1;
         var count:int = param2;
         setTimeout(function():void
         {
            if(!m_checkRecommendDic[item.generalName])
            {
               if(StringUtil.getMaskWord().IsKeyWord(item.barrackName) == 1)
               {
                  item.generalName = CommonUtils.getBadDefaultName();
               }
               m_checkRecommendDic[item.generalName] = item;
            }
            else
            {
               item.generalName = m_checkRecommendDic[item.generalName].generalName;
            }
         },300 * count);
      }
      
      private static function receive_recommended_barracks_list(param1:ByteArray) : void
      {
         var i:int;
         var barracks_id_:int;
         var barracks_name_:String;
         var barracks_lv_:int;
         var soldier_count_:int;
         var general_name_:String;
         var external_notice:String;
         var _item:GodCampRecommendItem;
         var _recvBuf:ByteArray = param1;
         var sortCamp:* = function(param1:GodCampRecommendItem, param2:GodCampRecommendItem):int
         {
            if(param1.barrackLv - param2.barrackLv > 0)
            {
               return -1;
            }
            if(param1.barrackLv == param2.barrackLv)
            {
               if(param1.soliderCount > param2.soliderCount)
               {
                  return -1;
               }
               return 1;
            }
            return 1;
         };
         var _data:GodCampBuildingData = KingdomDataControl.getInstance().getBuildingData(8) as GodCampBuildingData;
         var count:int = int(ByteArrayUtilsForRead.readInt(_recvBuf));
         _data.clearRecommendItem();
         i = 0;
         while(i < count)
         {
            barracks_id_ = int(ByteArrayUtilsForRead.readInt(_recvBuf));
            barracks_name_ = ByteArrayUtilsForRead.readUTF(_recvBuf);
            barracks_lv_ = int(ByteArrayUtilsForRead.readInt(_recvBuf));
            soldier_count_ = int(ByteArrayUtilsForRead.readInt(_recvBuf));
            general_name_ = ByteArrayUtilsForRead.readUTF(_recvBuf);
            external_notice = ByteArrayUtilsForRead.readUTF(_recvBuf);
            _item = new GodCampRecommendItem();
            _item.barrackId = barracks_id_;
            _item.barrackName = barracks_name_;
            _item.barrackLv = barracks_lv_;
            _item.soliderCount = soldier_count_;
            _item.generalName = general_name_;
            _item.externalNotice = external_notice;
            _data.pushRecommendItem(_item);
            checkRecommendGodNameRisk(_item,i);
            checkRecommendGodGeneralNameRisk(_item,i);
            i = i + 1;
         }
         _data.recommendItemVec.sort(sortCamp);
         GodCampControl.getInstance().updateGodCampPanel("Search",10);
      }
      
      private static function receiveMemberData(param1:ByteArray, param2:GodCampBuildingData = null, param3:Boolean = false, param4:Boolean = true) : GodCampMemberData
      {
         var _loc6_:int = 0;
         var _loc18_:GodCampMemberData = null;
         var _loc19_:int = 0;
         var _loc20_:int = 0;
         var _loc28_:int = 0;
         var _loc17_:int = 0;
         var _loc23_:int = 0;
         var _loc29_:int = 0;
         var _loc11_:int = 0;
         var _loc26_:Object = null;
         if(param3 == false)
         {
            _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
         }
         var _loc21_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc27_:int = int(ByteArrayUtilsForRead.readInt(param1));
         if(param2 == null && param4)
         {
            param2 = GodCampControl.getInstance().godCampFuncData;
            _loc18_ = param2.getMemberData(_loc27_);
         }
         else if(param2 == null && param4 == false)
         {
            _loc18_ = new GodCampMemberData();
         }
         else
         {
            _loc18_ = param2.getMemberData(_loc27_);
         }
         var _loc8_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc9_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc12_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc22_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc30_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc14_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc13_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc16_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc19_ = int(ByteArrayUtilsForRead.readInt(param1));
         _loc20_ = 0;
         while(_loc20_ < _loc19_)
         {
            _loc28_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc17_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc18_.dataDic[_loc28_] = _loc17_;
            _loc20_++;
         }
         _loc19_ = int(ByteArrayUtilsForRead.readInt(param1));
         _loc23_ = 0;
         while(_loc23_ < _loc19_)
         {
            _loc29_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc11_ = int(ByteArrayUtilsForRead.readInt(param1));
            if(_loc18_.playerData.id != GameData.me.id)
            {
               _loc18_.playerData.updateAttr(_loc29_,_loc11_);
            }
            _loc23_++;
         }
         var _loc24_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc25_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc15_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc7_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc7_ <= 0)
         {
            _loc18_.offLineDay = 0;
         }
         else
         {
            _loc18_.offLineDay = _loc7_;
         }
         if(_loc15_ - _loc25_ > 1209600)
         {
            if(_loc24_ == 0)
            {
               if(!m_checkGodMemberDic[_loc27_])
               {
                  _loc26_ = {};
                  _loc26_.id = _loc27_;
                  _loc26_.name = _loc9_;
                  Send.sendCheckRiskName(4,[_loc26_]);
                  m_checkGodMemberDic[_loc27_] = _loc18_;
               }
            }
         }
         _loc18_.memberType = _loc21_;
         _loc18_.playerData.id = _loc27_;
         _loc18_.playerData.account = _loc8_;
         _loc18_.playerData.name = _loc9_;
         _loc18_.joinTime = _loc12_;
         _loc18_.donateValue = _loc22_;
         _loc18_.donateToday = _loc5_;
         _loc18_.totalEnergy = _loc30_;
         _loc18_.totalVali = _loc10_;
         _loc18_.takedEnergy = _loc14_;
         _loc18_.takedVali = _loc13_;
         _loc18_.memberTypeChangeTime = _loc16_;
         if(_loc21_ == 1 && param4)
         {
            param2.generalMemberData = _loc18_;
         }
         if(param3 == false)
         {
            GodCampControl.getInstance().update(3);
         }
         return _loc18_;
      }
      
      private static function receive_barracks_notice(param1:ByteArray, param2:Boolean = false) : void
      {
         var _loc3_:int = 0;
         if(param2 == false)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
         }
         var _loc5_:GodCampBuildingData = KingdomDataControl.getInstance().getBuildingData(8) as GodCampBuildingData;
         var _loc4_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc6_:String = ByteArrayUtilsForRead.readUTF(param1);
         _loc5_.externalNotice = _loc4_;
         _loc5_.internalNotice = _loc6_;
         if(param2 == false)
         {
            GodCampControl.getInstance().update(4);
         }
      }
      
      private static function receive_barracks_res(param1:ByteArray, param2:Boolean = false) : void
      {
         var _loc4_:int = 0;
         var _loc9_:int = 0;
         var _loc13_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         if(param2 == false)
         {
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
         }
         var _loc12_:GodCampBuildingData = KingdomDataControl.getInstance().getBuildingData(8) as GodCampBuildingData;
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc10_:String = "";
         _loc9_ = 0;
         while(_loc9_ < _loc7_)
         {
            _loc13_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc12_.resDic[_loc13_] = _loc5_;
            _loc9_++;
         }
         if(param2 == false)
         {
            GodCampControl.getInstance().update(2);
         }
         var _loc6_:Array = ["石头","肉块","神军石"];
         var _loc11_:Array = [_loc12_.getRes(33),_loc12_.getRes(34),_loc12_.getRes(36)];
         _loc8_ = 0;
         while(_loc8_ < _loc11_.length)
         {
            _loc10_ = _loc10_ + _loc6_[_loc8_] + ":" + _loc11_[_loc8_] + ",";
            _loc8_++;
         }
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "godCampId":_loc12_.godcampId,
            "res":_loc10_,
            "godCampName":_loc12_.godCampName,
            "godCampLvl":_loc12_.level,
            "generalId":_loc12_.generalId
         });
         ReportLogUtils.send(_loc3_,"godCampRes");
      }
      
      private static function receive_barracks_mission(param1:ByteArray, param2:Boolean = false) : void
      {
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         if(param2 == false)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
         }
         var _loc4_:GodCampBuildingData = KingdomDataControl.getInstance().getBuildingData(8) as GodCampBuildingData;
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc4_.missionList = [];
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_.missionList.push(_loc6_);
            _loc7_++;
         }
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc4_.missionRefreshDeadline = _loc9_;
         _loc4_.missionRefreshTimes = _loc8_;
         if(param2 == false)
         {
            GodCampControl.getInstance().update(6);
         }
      }
      
      private static function receive_apply_list(param1:ByteArray, param2:Boolean = false) : void
      {
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         if(param2 == false)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
         }
         var _loc4_:GodCampBuildingData = KingdomDataControl.getInstance().getBuildingData(8) as GodCampBuildingData;
         _loc4_.clearApplicantPlayerVec();
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc4_.applicantPlayerVec.push(receiveMemberData(param1,null,true,false));
            _loc6_++;
         }
         if(param2 == false)
         {
            GodCampControl.getInstance().update(5);
         }
      }
      
      public static function receiveKickSoldier(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc3_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("踢人成功");
            GodCampSend.requestBarracksRemote();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("踢人失败");
         }
      }
      
      public static function receiveQuitBarracks(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc2_ == 0)
         {
            BarracksModule.getInstance().closePanel();
            PromptControl.getInstance().autoDestroyText("退出成功");
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("退出失败");
         }
      }
      
      public static function receiveCreateBarracks(param1:ByteArray) : void
      {
      }
      
      public static function receiveJoinBarracks(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc2_ == 0)
         {
            PromptControl.getInstance().debugText("加入候选列表成功");
         }
         else
         {
            PromptControl.getInstance().debugText("加入候选列表失败");
         }
      }
      
      public static function receiveRecruitList(param1:ByteArray) : void
      {
         var _loc7_:PlayerData = null;
         var _loc5_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:Vector.<PlayerData> = new Vector.<PlayerData>();
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc7_ = new PlayerData();
            _loc7_.account = ByteArrayUtilsForRead.readUTF(param1);
            _loc7_.name = ByteArrayUtilsForRead.readUTF(param1);
            _loc7_.id = ByteArrayUtilsForRead.readUnsignedInt(param1);
            _loc9_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_ = 0;
            while(_loc6_ < _loc9_)
            {
               _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc7_.updateAttr(_loc3_,_loc8_);
               _loc6_++;
            }
            _loc7_.line = GameData.me.line;
            if(_loc7_.id != GameData.g_id)
            {
               _loc4_.push(_loc7_);
            }
            _loc5_++;
         }
         BarracksInviteDataControl.getInstance().refreshVec(_loc4_);
      }
      
      public static function receiveBarracksInvite(param1:ByteArray) : void
      {
         var _loc15_:String = null;
         var _loc3_:String = null;
         var _loc6_:String = null;
         var _loc8_:String = null;
         var _loc11_:String = null;
         var _loc5_:String = null;
         var _loc2_:Date = null;
         trace("收到邀请协议");
         if(GameData.me.maxSoulLevel < GradualOpenModule.getInstance().getOpenLevel(2))
         {
            return;
         }
         if(BarracksInviteModule.getInstance().inviteCount >= 5)
         {
            return;
         }
         var _loc7_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc16_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc9_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc10_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc13_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         if(_loc7_ == 2)
         {
            _loc15_ = _loc10_ + "邀请你加入他的神军营。</font> ";
            _loc3_ = "<a href=\'event:confirm_barracks," + _loc16_.toString() + "," + _loc9_ + "," + _loc13_ + "," + _loc4_ + "\'>";
            _loc6_ = "<a href=\'event:reject_barracks\'>";
            _loc8_ = "</a>";
            _loc11_ = "<font color=\'#ff0000\'><u>";
            _loc5_ = "</font></u>";
            _loc15_ += _loc11_ + _loc3_ + "【接受】" + _loc8_ + " " + _loc5_;
            _loc15_ = _loc15_ + " " + (_loc11_ + _loc6_ + "【拒绝】" + _loc8_ + _loc5_);
            _loc2_ = new Date();
            _loc2_.time = DateManage.getInstance().getTime().time;
            _loc15_ += "|" + _loc2_.getTime();
         }
         else
         {
            _loc15_ = _loc10_ + "申请加入你的神军营</font> ";
            _loc3_ = "<a href=\'event:confirm_get_member," + _loc16_.toString() + "," + _loc9_ + "," + _loc13_ + "\'>";
            _loc6_ = "<a href=\'event:reject_get_member\'>";
            _loc8_ = "</a>";
            _loc11_ = "<font color=\'#ff0000\'><u>";
            _loc5_ = "</font></u>";
            _loc15_ += _loc11_ + _loc3_ + "【接受】" + _loc8_ + " " + _loc5_;
            _loc15_ = _loc15_ + " " + (_loc11_ + _loc6_ + "【拒绝】" + _loc8_ + _loc5_);
            _loc2_ = new Date();
            _loc2_.time = DateManage.getInstance().getTime().time;
            _loc15_ += "|" + _loc2_.getTime();
         }
         var _loc14_:DataChatMsg = new DataChatMsg();
         _loc14_.msgStr = _loc15_;
         var _loc12_:ReceiveChatMsgData = new ReceiveChatMsgData();
         _loc12_.roleID = _loc16_;
         _loc12_.roleRID = 0;
         _loc12_.roleCareID = 0;
         _loc12_.roleName = _loc10_;
         _loc12_.message = _loc14_;
         _loc12_.roleLevel = 0;
         if(_loc12_.roleName != GameData.me.name)
         {
            ChatMessageControl.getInstance().receiverMessage(_loc12_);
         }
         BarracksInviteModule.getInstance().addInvite(_loc16_);
      }
      
      public static function generalReceiveAnswerForBarracks(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc5_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc2_:String = ByteArrayUtilsForRead.readUTF(param1);
         trace("收到答应的返回协议");
         if(_loc3_ == 2)
         {
            if(_loc6_ == 0)
            {
               PromptControl.getInstance().autoDestroyText("对方接受了你的邀请，快去神军营看看吧");
               GodCampSend.requestBarracksRemote();
            }
            else
            {
               switch(_loc6_ - 1)
               {
                  case 0:
                     if(_loc2_ == "")
                     {
                        _loc2_ = "该小武将";
                     }
                     PromptControl.getInstance().autoDestroyText(_loc2_ + "拒绝了你的邀请");
                     break;
                  default:
                     if(_loc2_ == "")
                     {
                        _loc2_ = "该小武将";
                     }
                     PromptControl.getInstance().autoDestroyText(_loc2_ + "现在无法加入你的神军营");
               }
            }
         }
         else if(_loc6_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("对方接受了你的申请，快去神军营看看吧");
            GodCampSend.requestBarracksRemote();
         }
         else
         {
            switch(_loc6_ - 1)
            {
               case 0:
                  PromptControl.getInstance().autoDestroyText("对方拒绝了你的邀请");
                  break;
               default:
                  PromptControl.getInstance().autoDestroyText("你不能加入对方的军营");
            }
         }
      }
      
      public static function receiveAnswerForBarracks(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         if(_loc2_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("加入成功");
            BarracksModule.getInstance().prepareToOpen();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("加入失败");
         }
      }
      
      public static function receiveNotify(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         BarracksModule.getInstance().receiveNotify(_loc2_,_loc3_);
      }
      
      public static function receiveUpgradeRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -2)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("权限不够");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("没有加入神军营");
         }
      }
      
      private static function receivePlayerData(param1:ByteArray, param2:BarracksPlayerData = null) : BarracksPlayerData
      {
         var _loc3_:Boolean = false;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         if(param2 == null)
         {
            param2 = new BarracksPlayerData();
         }
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc4_-- > 0)
         {
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
            param2.hashData[_loc5_] = _loc6_;
            trace("收到军营成员信息：index," + _loc5_ + " value," + _loc6_);
         }
         var _loc7_:int = 5;
         var _loc8_:Number = param2.hashData[_loc7_] + 28800;
         param2.hashData[_loc7_] = _loc8_;
         param2.hashData[20] += 28800;
         param2.hashData[21] += 28800;
         param2.hashData[22] += 28800;
         param2.playerData.sex = 0;
         _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc4_-- > 0)
         {
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
            param2.playerData.updateAttr(_loc5_,_loc6_);
            trace("收到成员时装信息：index," + _loc5_ + " value," + _loc6_);
            if(_loc5_ == 6)
            {
               _loc3_ = true;
            }
         }
         if(!_loc3_)
         {
            PromptControl.getInstance().debugText("没有发过来玩家性别啊");
         }
         return param2;
      }
   }
}

