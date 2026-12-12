package net.protocol.logon
{
   import Loading.AdvertiseControl;
   import Loading.LoaderControl;
   import Loading.LoadingConf;
   import cfg.Global;
   import cfg.staticCFG;
   import com.unicom.UnicomRateCount;
   import control.BannedControl;
   import control.GameStateControl;
   import control.HintTextControl;
   import control.login.LoginControl;
   import control.net.NetChatControl;
   import control.net.NetGameControl;
   import control.net.NetLoginControl;
   import control.net.ReconnectStateData;
   import control.prompt.IPromptMessage;
   import control.prompt.PromptWindowControl;
   import control.ui.ChatControl;
   import control.ui.UILoginControl;
   import data.DataChatMsg;
   import data.GameData;
   import data.LogOnData;
   import data.PlatformAuthData;
   import data.PlayerData;
   import data.ServerData;
   import data.ServerList;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   import func.barracks.protocal.GodCampCallback;
   import func.gradualOpen.GradualOpenModule;
   import func.specialReward.SpecialRewardControl;
   import net.Gateway;
   import net.protocol.chat.CallbackReceiver;
   import newFunc.musicSetting.MusicSettingControl;
   import risk.sociaty.RickSociatyNameRequest;
   import secondLoading.SecLoadingControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.log.LogManager;
   import ui.login.PromptMsgForceLogin;
   import ui.mainUI.MainUIContorl;
   import ui.preventIndulge.PromptMsgPreventEnterGS;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.DisplayTool;
   import utils.ReportLogUtils;
   import utils.SharedUtilRoot;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.logon.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(541,receiveGSList);
         Gateway.register(833,receiveChatHost);
         Gateway.register(520,receiveSelectSvr);
         Gateway.register(522,receiveGameSerKey);
         Gateway.register(267,playerAllowCreate);
         Gateway.register(512,gameStart);
         Gateway.register(774,playerEnterScene);
         Gateway.register(2312,chatToken);
         Gateway.register(268,receiveHintText);
         Gateway.register(269,receiveHintTextId);
         Gateway.register(270,receiveHintTextIdArg);
         Gateway.register(525,receiveGameSvrOnline);
         Gateway.register(526,receiveGameSvrOffline);
         Gateway.register(514,receiverTextId);
         Gateway.register(289,forbidLogin);
         Gateway.register(288,banAccount);
         Gateway.register(310,onServerFull);
         Gateway.register(306,onPreventRegisterForbidEnterGS);
         Gateway.register(28808,onChangeName);
         Gateway.register(28810,onBadName);
         Gateway.register(28812,onCheckRiskName);
         Gateway.register(542,receiveTextSet);
         Gateway.register(9024,receiveBindReward);
         Gateway.register(9134,onChangeSex);
         Gateway.register(30915,onPhoneNumber);
      }
      
      public static function receiveTextSet(param1:ByteArray) : void
      {
         var _loc2_:String = param1.readUTF();
         PromptControl.getInstance().autoDestroyText(_loc2_);
      }
      
      public static function onCheckRiskName(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:String = null;
         var _loc7_:int = 0;
         var _loc3_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc5_ = param1.readInt();
            _loc2_ = param1.readInt();
            _loc4_ = param1.readUTF();
            _loc7_ = param1.readInt();
            if(_loc5_ == 2)
            {
               switch(_loc7_ - 1)
               {
                  case 0:
                     net.protocol.chat.CallbackReceiver.sendFriendRiskName(_loc4_,_loc2_,GameData.g_friendList);
                     break;
                  case 1:
                     net.protocol.chat.CallbackReceiver.sendFriendRiskName(_loc4_,_loc2_,GameData.g_recentList);
                     break;
                  case 2:
                     net.protocol.chat.CallbackReceiver.sendFriendRiskName(_loc4_,_loc2_,GameData.g_newList);
               }
            }
            else if(_loc5_ == 4)
            {
               GodCampCallback.checkName(_loc4_,4,_loc2_);
            }
            _loc6_++;
         }
      }
      
      public static function onBadName(param1:ByteArray) : void
      {
         var _loc5_:PromptMsgCanCallBack = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc6_:int = _loc4_;
         if(_loc3_ === _loc6_)
         {
            _loc5_ = new PromptMsgCanCallBack("由于你的名字存在违规现象，系统已重新命名","系统提示",4);
            _loc5_.yesLabel = "确定";
            _loc5_.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_loc5_);
         }
      }
      
      public static function onChangeName(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc5_:String = null;
         var _loc9_:int = 0;
         var _loc2_:Array = null;
         var _loc10_:int = param1.readInt();
         var _loc3_:String = param1.readUTF();
         _loc5_ = param1.readUTF();
         var _loc6_:int = param1.readInt();
         var _loc8_:Array = [];
         var _loc11_:String = "";
         _loc7_ = 0;
         while(_loc7_ < _loc6_)
         {
            _loc5_ = param1.readUTF();
            _loc9_ = param1.readInt();
            _loc11_ += _loc5_ + ";" + _loc9_ + "|";
            _loc8_.push([_loc5_,_loc9_]);
            _loc7_++;
         }
         GameData.me.oldNameArr = _loc8_;
         GameData.me.oldNameTime = param1.readInt();
         var _loc4_:String = "系统改名";
         switch(_loc10_)
         {
            case 0:
               if(_loc5_ != "")
               {
                  _loc4_ = "自改名";
                  PromptControl.getInstance().autoDestroyText("修改名字成功");
                  MainUIContorl.getInstance().closeRenamePanel();
               }
               GameData.me.name = _loc3_;
               GameData.me.oldName = _loc5_;
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "uid":GameData.me.id,
                  "newName":_loc3_,
                  "oldName":_loc5_,
                  "date":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "isBad":_loc4_,
                  "oldNameList":_loc11_
               });
               ReportLogUtils.send(_loc2_,"personRename");
               BannedControl.getInstance().updatePrefixStr();
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("VIP_STATUS_CHANGED"));
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("改名卡不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已修改名字了");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("名字不合法");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("名字已存在");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("cd时间未到");
         }
      }
      
      public static function onChangeSex(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("转换性别成功");
               GameData.me.sex = _loc3_;
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "uid":GameData.me.id,
                  "date":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "sex":_loc3_
               });
               ReportLogUtils.send(_loc2_,"playerChangeSex");
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("PLAYER_SEX_CHANGED"));
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("阴阳炼体道具不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("当前存在恋人关系");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("转换失败" + _loc4_);
         }
      }
      
      public static function forbidLogin(param1:ByteArray) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         NetLoginControl.getInstance().close();
         if(LoadingConf.g_advertisement)
         {
            LoadingConf.g_stage.addChild(LoadingConf.g_advertisement);
            AdvertiseControl.getInstance().showAdvPage();
         }
         else
         {
            _loc3_ = "服务器君正在努力准备时空之门，请稍后再试";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",1,AdvertiseControl.returnLogin);
            _loc2_.noCallBack = AdvertiseControl.returnLogin;
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
      }
      
      public static function banAccount(param1:ByteArray) : void
      {
         PromptControl.getInstance().autoDestroyText("您已被封号，禁止登陆");
         NetLoginControl.getInstance().close();
      }
      
      public static function receiveHintTextIdArg(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc3_:String = null;
         var _loc5_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc2_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc3_ = param1.readUTF();
            _loc3_ = _loc3_.replace("<","[");
            _loc3_ = _loc3_.replace(">","]");
            _loc2_.push(_loc3_);
            _loc6_++;
         }
         HintTextControl.getInstance().showMsgByIdArg(_loc5_,_loc2_);
      }
      
      public static function receiverTextId(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         trace("收到TextId:" + _loc2_.toString());
         HintTextControl.getInstance().showMsgById(_loc2_);
      }
      
      public static function receiveGameSvrOffline(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc4_:String = param1.readUTF();
         var _loc3_:int = param1.readInt();
         ServerList.onGameSvrOffline(_loc2_);
         UILoginControl.getInstance().showServerListView();
      }
      
      public static function receiveGameSvrOnline(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc4_:String = param1.readUTF();
         var _loc3_:int = param1.readInt();
         ServerList.onGameSvrOnline(_loc2_,_loc4_,_loc3_);
         UILoginControl.getInstance().showServerListView();
      }
      
      public static function receiveHintTextId(param1:ByteArray) : void
      {
         var refreshGame:*;
         var recvBuf:ByteArray = param1;
         var msgId:int = recvBuf.readInt();
         if(msgId == 10 || msgId == 13)
         {
            refreshGame = function():void
            {
               AdvertiseControl.returnLogin();
            };
            HintTextControl.getInstance().showMsgById(msgId,refreshGame);
            NetGameControl.getInstance().closeConnect();
         }
         else if(msgId == 3204)
         {
            HintTextControl.getInstance().showMsgById(msgId);
            LoginControl.getInstance().showLoginProcessMsg("帐号出现异常登录，请联系客服");
         }
         else
         {
            HintTextControl.getInstance().showMsgById(msgId);
         }
      }
      
      public static function receiveHintText(param1:ByteArray) : void
      {
         var _loc3_:DataChatMsg = null;
         var _loc2_:String = param1.readUTF();
         LogManager.logTrace("protocol.logon.CallbackReceiver","收到服务器通知数据信息。");
         PromptControl.getInstance().autoDestroyText(_loc2_);
         _loc3_ = new DataChatMsg();
         _loc3_.channelId = 5;
         _loc3_.msgStr = _loc2_;
         ChatControl.getInstance().addChatMsg(_loc3_);
      }
      
      public static function receiveGameSerKey(param1:ByteArray) : void
      {
         if(ReconnectStateData.isReconnect)
         {
            ReconnectStateData.receiveGameSerKey(param1);
            return;
         }
         ServerList.gameserToken = param1.readUTF();
         trace("得到的token值 " + ServerList.gameserToken);
         NetGameControl.getInstance().connectDefaultServer();
         DisplayTool.removeFromStage(UILoginControl.getInstance().m_hintLoginConnect);
         if(!GameData.g_isNewPlayer)
         {
            UILoginControl.getInstance().removeSelectServerView();
         }
         SecLoadingControl.getInstance().addProgressBar();
         NetLoginControl.getInstance().close();
         UnicomRateCount.GetInstance().StopTimerByErrorCode(213);
         trace("主动断开与登录服务器的连接。");
      }
      
      public static function getRandInArr(param1:Array) : int
      {
         if(param1.length == 0)
         {
            return 0;
         }
         return param1[0];
      }
      
      public static function getAServerIndex(param1:Array) : int
      {
         var _loc5_:int = 0;
         var _loc2_:Array = [];
         var _loc4_:Array = [];
         var _loc3_:Array = [];
         var _loc6_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            switch(param1[_loc5_].onlineCount)
            {
               case 5:
                  _loc6_.push(_loc5_);
                  break;
               case 4:
                  _loc2_.push(_loc5_);
                  break;
               case 3:
                  _loc2_.push(_loc5_);
                  break;
               case 2:
                  _loc4_.push(_loc5_);
                  break;
               case 1:
                  _loc3_.push(_loc5_);
            }
            _loc5_++;
         }
         if(_loc2_.length != 0)
         {
            return getRandInArr(_loc2_);
         }
         if(_loc4_.length != 0)
         {
            return getRandInArr(_loc4_);
         }
         if(_loc3_.length != 0)
         {
            return getRandInArr(_loc3_);
         }
         if(_loc6_.length != 0)
         {
            return getRandInArr(_loc6_);
         }
         return 0;
      }
      
      private static function receiveGSList(param1:ByteArray) : void
      {
         var _loc2_:String = null;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:Object = null;
         var _loc4_:Array = [];
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc7_-- > 0)
         {
            _loc2_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            while(_loc8_-- > 0)
            {
               _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc6_ = {
                  "id":_loc5_,
                  "gameIp":_loc2_,
                  "gamePort":_loc3_,
                  "popularity":1,
                  "byid":_loc5_
               };
               _loc4_.push(_loc6_);
            }
         }
         _loc4_.sortOn(["id"],16);
         ServerList.serverList = _loc4_;
      }
      
      private static function receiveChatHost(param1:ByteArray) : void
      {
         var _loc3_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         ServerList.chatIp = _loc3_;
         ServerList.chatPort = _loc2_;
      }
      
      public static function receiveSelectSvr(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc8_:int = 0;
         var _loc11_:Object = null;
         var _loc10_:int = 0;
         if(ReconnectStateData.isReconnect)
         {
            ReconnectStateData.receiveSelectSvr(param1);
            return;
         }
         LoginControl.getInstance().showLoginProcessMsg("获得服务器列表...");
         NetLoginControl.getInstance().m_isVerifyFinish = true;
         if(GameStateControl.getInstance().currentStateType == 5)
         {
            UILoginControl.getInstance().hideLoginCreateRole();
         }
         UnicomRateCount.GetInstance().StopTimerByErrorCode(211);
         UnicomRateCount.GetInstance().StopTimerByErrorCode(212);
         LoginControl.getInstance().showLoginProcessMsg("验证完成...");
         NetLoginControl.getInstance().m_getSvrListTime = getTimer();
         trace("============== 登录时间: " + NetLoginControl.getInstance().getLoginTimeStr());
         var _loc4_:int = param1.readInt();
         ServerList.lastLoginSvr = _loc4_;
         var _loc9_:int = param1.readShort();
         var _loc7_:Array = [];
         _loc10_ = 0;
         while(_loc10_ < _loc9_)
         {
            _loc2_ = param1.readInt();
            _loc8_ = param1.readInt();
            _loc11_ = ServerList.getServerInfo(_loc2_);
            if(_loc11_ != null)
            {
               _loc7_.push({
                  "byid":int(_loc11_.byid),
                  "id":_loc2_,
                  "popularity":_loc8_
               });
            }
            _loc10_++;
         }
         _loc7_.sortOn(["byid"],1 | 0x10);
         var _loc5_:int = param1.readInt();
         var _loc6_:String = param1.readUTF();
         PlatformAuthData.username = _loc6_;
         staticCFG.userName = _loc6_;
         var _loc12_:* = null;
         var _loc3_:* = null;
         _loc12_ = Global.g_ResourcesManager.getResXML("propServerName");
         ServerList.updateServerName(_loc12_);
         if(GameData.g_isNewPlayer)
         {
            if(_loc7_.length == 0)
            {
               trace("未能找到可以登录的服务器。");
               GameData.g_isNewPlayer = false;
               return;
            }
            if(UILoginControl.getInstance().autoSelecteServer(_loc7_))
            {
               return;
            }
         }
         GameData.g_isNewPlayer = false;
         ServerList.updateShowList(_loc7_);
         UILoginControl.getInstance().showSelectServerView();
         staticCFG.vipInfo = _loc5_;
      }
      
      public static function playerAllowCreate(param1:ByteArray) : void
      {
         LoginControl.getInstance().showLoginProcessMsg("服务器允许创建角色...");
         NetLoginControl.getInstance().m_isVerifyFinish = true;
         GameData.g_isNewPlayer = true;
         Global.g_NetEvents.dispatchEvent(new GameEvent("gameAllowCreate"));
      }
      
      public static function gameStart(param1:ByteArray) : void
      {
         var playerData:PlayerData;
         var count:int;
         var _oldNameArr:Array;
         var i:int;
         var _oldName:String;
         var _time:int;
         var _lastCheckTime:int;
         var nowdate:Date;
         var restTime:int;
         var _loginMode:int;
         var _lastMode:int;
         var _lastLoginKeepTime:int;
         var _lastLeaveTime:int;
         var _isDefaultMode:Boolean;
         var _mode:String;
         var _loginType:String;
         var gameEvent:GameEvent;
         var _account:String;
         var _campId:int;
         var _isWindow:int;
         var _sceneMode:String;
         var arr:Array;
         var onCallBack:Function;
         var failCallback:Function;
         var _nowTime:int;
         var _tel:String;
         var recvBuf:ByteArray = param1;
         if(ReconnectStateData.isReconnect)
         {
            ReconnectStateData.gameStart(recvBuf);
            return;
         }
         UnicomRateCount.GetInstance().StopTimerByErrorCode(312);
         LoaderControl.getInstance().setProgressBarText("获取角色信息成功，等待资源加载完成……");
         NetGameControl.getInstance().isInGame = true;
         if(GameData.me)
         {
            playerData = GameData.me;
         }
         else
         {
            playerData = new PlayerData();
         }
         playerData.id = recvBuf.readInt();
         playerData.mapID = recvBuf.readInt();
         playerData.x = recvBuf.readInt();
         playerData.y = recvBuf.readInt();
         playerData.name = recvBuf.readUTF();
         playerData.oldName = recvBuf.readUTF();
         count = recvBuf.readInt();
         _oldNameArr = [];
         i = 0;
         while(i < count)
         {
            _oldName = recvBuf.readUTF();
            _time = recvBuf.readInt();
            _oldNameArr.push([_oldName,_time]);
            i = i + 1;
         }
         playerData.oldNameArr = _oldNameArr;
         playerData.oldNameTime = recvBuf.readInt();
         _lastCheckTime = recvBuf.readInt();
         playerData.level = recvBuf.readUnsignedByte();
         playerData.sex = recvBuf.readUnsignedByte();
         playerData.HP = 1;
         playerData.maxHP = 1;
         nowdate = new Date();
         restTime = recvBuf.readInt();
         playerData.preventIndulgeTime = nowdate.time / 1000 + restTime;
         trace("playerData.preventIndulgeTime",playerData.preventIndulgeTime,"restTime",restTime);
         LogOnData.roleLogonKey = [];
         LogOnData.rID = 1;
         LogOnData.gID = playerData.id;
         GameData.me = playerData;
         LogOnData.serverVer = recvBuf.readInt();
         LogOnData.serverType = recvBuf.readInt();
         LogOnData.serverTimes = recvBuf.readInt();
         GameData.me.guideStep = recvBuf.readInt();
         trace("收到GuideStep:",GameData.me.guideStep);
         _loginMode = recvBuf.readInt();
         _lastMode = recvBuf.readInt();
         _lastLoginKeepTime = recvBuf.readInt();
         _lastLeaveTime = recvBuf.readInt();
         _isDefaultMode = false;
         if(MusicSettingControl.getInstance().currentMode == 100)
         {
            if(_loginMode == 2)
            {
               _mode = SharedUtilRoot.read("TAO_YUAN_MODE_" + GameData.me.id);
               if(_mode)
               {
                  MusicSettingControl.getInstance().taoYuanMode = int(_mode);
                  Send.sendSaveSceneMode(MusicSettingControl.getInstance().taoYuanMode);
               }
               else
               {
                  _isDefaultMode = true;
               }
            }
            else
            {
               MusicSettingControl.getInstance().taoYuanMode = _loginMode;
            }
            GameData.g_isClassicMode = MusicSettingControl.getInstance().taoYuanMode == 0;
            MusicSettingControl.getInstance().currentMode = MusicSettingControl.getInstance().taoYuanMode;
         }
         GradualOpenModule.initGradualOpen();
         _loginType = "pc";
         if(LoadingConf.g_isMobile)
         {
            _loginType = "mobile";
         }
         if(PlatformAuthData.isMicro == 1)
         {
            _loginType = "micro";
         }
         gameEvent = new GameEvent("gameStart",playerData.mapID);
         if(ServerList.isReInGame == false)
         {
            GameStateControl.getInstance().switchState(2);
         }
         else
         {
            GameStateControl.getInstance().switchState(6);
         }
         ServerList.isReInGame = true;
         Global.g_NetEvents.dispatchEvent(gameEvent);
         NetGameControl.getInstance().addTimerPing();
         if(ServerList.isSwitchSvr)
         {
            Send.joinGame(false);
         }
         if(LogOnData.serverType == 1)
         {
            NetGameControl.getInstance().addPKTimerPing();
         }
         ServerList.keyReconnect = recvBuf.readInt();
         LogOnData.reconnectToken = recvBuf.readUTF();
         GameData.g_createTime = recvBuf.readInt();
         _account = recvBuf.readUTF();
         playerData.account = _account;
         playerData.newYearActReward = recvBuf.readInt();
         playerData.isBind = recvBuf.readShort();
         playerData.bindReward = recvBuf.readShort();
         _campId = recvBuf.readInt();
         playerData.isNew = recvBuf.readInt();
         _isWindow = recvBuf.readInt();
         playerData.assistFight = recvBuf.readByte();
         MusicSettingControl.getInstance().upWindowMode = _isWindow;
         if(CommonUtils.getServerDesc() != "")
         {
            _sceneMode = "默认新桃源";
            if(!_isDefaultMode)
            {
               _sceneMode = getTaoYuanMode(MusicSettingControl.getInstance().taoYuanMode);
            }
            arr = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "oldName":GameData.me.oldName,
               "loginType":_loginType,
               "sceneMode":_sceneMode,
               "server":CommonUtils.getServerDesc()
            });
            ReportLogUtils.send(arr,"loginReport");
            arr = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "account":_account,
               "name":GameData.me.name,
               "offLineTime":CommonUtils.getChangeTimeFormat(_lastLeaveTime,3),
               "loginType":_loginType,
               "sceneMode":getTaoYuanMode(_lastMode),
               "server":CommonUtils.getServerDesc(),
               "onLineTime":_lastLoginKeepTime,
               "registerTime":GameData.g_createTime.toString()
            });
            ReportLogUtils.send(arr,"loginTimeReport");
         }
         if(_campId > 0)
         {
            arr = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "offLineTime":CommonUtils.getChangeTimeFormat(_lastLeaveTime,3),
               "campID":_campId
            });
            ReportLogUtils.send(arr,"playerCampID");
         }
         onCallBack = function():void
         {
            Send.sendIsBadName(1,0,playerData.id);
         };
         failCallback = function():void
         {
            Send.sendIsBadName(1,1,playerData.id);
         };
         if(playerData.name.indexOf("拉萨") >= 0 || playerData.name.indexOf("澳门") >= 0)
         {
            RickSociatyNameRequest.checkName(playerData.name,onCallBack,failCallback,false,true);
         }
         _nowTime = DateManage.getInstance().getTime().time / 1000;
         if(_nowTime - _lastCheckTime > 1209600)
         {
            RickSociatyNameRequest.checkName(playerData.name,onCallBack,failCallback,false,true);
         }
         _tel = recvBuf.readUTF();
         MusicSettingControl.getInstance().currentPhone = _tel;
         if(_tel == "")
         {
            TopButtonControl.getInstance().addDynamicBtn(1063);
            SpecialRewardControl.getInstance().updateCount(118,1);
         }
         else
         {
            TopButtonControl.getInstance().removeDynamicButton(1063);
         }
      }
      
      private static function onPhoneNumber(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc2_:String = param1.readUTF();
         var _loc4_:String = param1.readUTF();
         MusicSettingControl.getInstance().currentPhone = _loc4_;
         switch(_loc5_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("保存成功");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "tel":_loc2_
               });
               ReportLogUtils.send(_loc3_,"receiveMusicSettingTel");
               MusicSettingControl.getInstance().updatePanel();
               TopButtonControl.getInstance().removeDynamicButton(1063);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("手机号码相同");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc5_);
         }
      }
      
      public static function getTaoYuanMode(param1:int) : String
      {
         var _loc2_:String = "默认新桃源";
         switch(param1)
         {
            case 0:
               _loc2_ = "切换旧桃源";
               break;
            case 1:
               _loc2_ = "切换新桃源";
         }
         return _loc2_;
      }
      
      public static function delayReqFriend() : void
      {
      }
      
      public static function chatToken(param1:ByteArray) : void
      {
         NetChatControl.getInstance().playerId = param1.readUnsignedInt();
         NetChatControl.getInstance().token = param1.readUTF();
         trace("[CHAT] 聊天 token: " + NetChatControl.getInstance().token);
         var _loc2_:ServerData = new ServerData();
         _loc2_.ip = ServerList.chatIp;
         _loc2_.port = ServerList.chatPort;
         NetChatControl.getInstance().connect(_loc2_);
      }
      
      public static function playerEnterScene(param1:ByteArray) : void
      {
      }
      
      public static function serverInfo(param1:ByteArray) : void
      {
         var _loc10_:int = ByteArrayUtils.readID(param1);
         var _loc7_:String = ByteArrayUtils.readIpAddress(param1);
         var _loc9_:int = ByteArrayUtils.readPORT(param1);
         var _loc3_:int = ByteArrayUtils.readAreaID(param1);
         var _loc11_:String = ByteArrayUtils.readIpAddress(param1);
         var _loc5_:int = ByteArrayUtils.readPORT(param1);
         var _loc6_:int = ByteArrayUtils.readNum(param1);
         var _loc8_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < _loc6_)
         {
            _loc8_.push(param1.readByte());
            _loc4_++;
         }
         LogOnData.roleLogonKey = _loc8_;
         LogManager.logTrace("protocol.logon.CallbackReceiver"," serverInfo1:",_loc8_);
         LogOnData.gID = _loc10_;
         LogOnData.areaID = _loc3_;
         var _loc12_:ServerData = new ServerData();
         _loc12_.ip = _loc7_;
         _loc12_.port = _loc9_;
         NetGameControl.getInstance().connect(_loc12_);
         var _loc2_:ServerData = new ServerData();
         _loc2_.ip = _loc11_;
         _loc2_.port = _loc5_;
         LogOnData.chatServerData = _loc2_;
         LogManager.logTrace("protocol.logon.CallbackReceiver"," serverInfo2:",_loc10_,_loc7_,_loc9_,_loc3_,_loc11_,_loc5_);
      }
      
      public static function receivePickForceLogin(param1:ByteArray) : void
      {
         LogManager.logTrace("protocol.logon.CallbackReceiver"," 收到玩家已登录是否强制登录");
         var _loc2_:IPromptMessage = new PromptMsgForceLogin();
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      public static function onPreventRegisterForbidEnterGS(param1:ByteArray) : void
      {
         var _loc4_:IPromptMessage = null;
         var _loc2_:int = param1.readByte();
         var _loc5_:int = param1.readInt();
         var _loc3_:int = param1.readByte();
         if(_loc2_ == 1)
         {
            if(_loc3_ == 0)
            {
               throw new Error("传过来的信息有冲突啊！");
            }
            _loc4_ = new PromptMsgPreventEnterGS(_loc5_);
            PromptWindowControl.getInstance().prompt(_loc4_);
         }
      }
      
      public static function onServerFull(param1:ByteArray) : void
      {
         UILoginControl.getInstance().onServerFull();
      }
      
      private static function receiveBindReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               GameData.me.bindReward = 1;
               PromptControl.getInstance().autoDestroyText("领取成功");
               MusicSettingControl.getInstance().closePanel();
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc()
               });
               ReportLogUtils.send(_loc2_,"BindReward");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("未绑定手机");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("错误" + _loc3_);
         }
      }
   }
}

