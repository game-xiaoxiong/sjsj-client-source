package ui.room.PKKing
{
   import cfg.Global;
   import control.compete.CompeteChannelDataControl;
   import control.data.PKKingDanData;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import data.GameData;
   import data.PackRewardConfigData;
   import data.PackRewardConfigDataItem;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.text.TextField;
   import func.pkkingSoul.protocal.PKKingSoulSend;
   import module.AbsModule;
   import net.protocol.PKKing.Send;
   import net.protocol.compete.Send;
   import net.protocol.room.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   import utils.TextFieldUtil;
   import utils.baseAnimation.AnimationFactory;
   import utils.baseAnimation.animation.AnimationItem;
   import utils.baseAnimation.flow.IFlow;
   
   public class PKKingControl extends AbsModule
   {
      
      public static const ROOM_TYPE_PKKING_50_GROUP1:int = 5;
      
      public static const ROOM_TYPE_PKKING_100_GROUP1:int = 4;
      
      public static const TOTAL_FIGHT:int = 100;
      
      public static const ROOM_TYPE_PKKING_100_GROUP2:int = 11;
      
      public static const ROOM_TYPE_PKKING_50_GROUP2:int = 12;
      
      public static const CURRENT_TIME_STR:String = "2014/01/01 00:00:00";
      
      private static var m_instance:PKKingControl;
      
      private static const CHANNEL_MAP:Array = [4,5,11,12,13,14,55,56];
      
      private var m_view:PKKingPanel;
      
      private var isOpenPanel:Boolean;
      
      private var m_soulFuncData:PKKingSoulData;
      
      public var m_alert:Boolean = false;
      
      private var m_channelId:int;
      
      private var m_isRequestingChangChannel:Boolean = false;
      
      private var m_starting:Boolean;
      
      private var m_changingSoul:Boolean;
      
      private var m_iDanType:int;
      
      private var m_iChestType:int;
      
      private var m_iPacksId:int;
      
      private var m_iPacksType:int;
      
      private var m_vecLoadingDan:Vector.<MovieClip>;
      
      private var m_vecDan:Vector.<MovieClip>;
      
      private var m_danReward:MovieClip;
      
      private var m_txtRewardTips:TextField;
      
      private var m_iIsFixed:int;
      
      private var m_iDanExp:int;
      
      private var m_iLastIdx:int;
      
      private var m_iWinCnt:int;
      
      private var m_iLoseCnt:int;
      
      private var m_iRewardStatus:int;
      
      private var m_iFixed:int;
      
      public function PKKingControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         m_soulFuncData = new PKKingSoulData();
         initDanData();
      }
      
      public static function getInstance() : PKKingControl
      {
         if(!m_instance)
         {
            m_instance = new PKKingControl();
         }
         return m_instance;
      }
      
      public function checkCanShowCurrentMatch() : Boolean
      {
         var _loc2_:Date = DateManage.getInstance().getTime();
         var _loc1_:Date = DateManage.getInstance().getDateByStr("2014/01/01 00:00:00");
         if(_loc2_.time >= _loc1_.time)
         {
            return true;
         }
         return false;
      }
      
      public function get changingSoul() : Boolean
      {
         return m_changingSoul;
      }
      
      public function set changingSoul(param1:Boolean) : void
      {
         m_changingSoul = param1;
      }
      
      public function get starting() : Boolean
      {
         return m_starting;
      }
      
      public function set starting(param1:Boolean) : void
      {
         m_starting = param1;
      }
      
      public function get channelId() : int
      {
         return m_channelId;
      }
      
      public function set channelId(param1:int) : void
      {
         m_channelId = param1;
      }
      
      public function get soulFuncData() : PKKingSoulData
      {
         return m_soulFuncData;
      }
      
      public function checkIsPkking(param1:int) : Boolean
      {
         return CHANNEL_MAP.indexOf(param1) != -1;
      }
      
      public function getGroupBySoulId(param1:int) : int
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         if(GameData.me.level > 50)
         {
            _loc3_ = CompeteChannelDataControl.getInstance().getChannelBySoul(param1,100);
         }
         else
         {
            _loc3_ = CompeteChannelDataControl.getInstance().getChannelBySoul(param1,50);
         }
         var _loc2_:int = CompeteChannelDataControl.ROOM_ARENA_TYPE_ARR.indexOf(_loc3_) - 1;
         if(_loc2_ >= 0)
         {
            return _loc2_;
         }
         return Math.floor(CHANNEL_MAP.indexOf(_loc3_) / 2);
      }
      
      public function getChannelLv(param1:int) : int
      {
         return CHANNEL_MAP.indexOf(param1) % 2 + 1;
      }
      
      private function openPKKingPanel() : void
      {
         super.openPanel();
         if(!m_view)
         {
            m_view = new PKKingPanel();
            requestSoulMainData();
         }
         if(m_view && !m_view.isPopUp)
         {
            m_view.show();
            net.protocol.PKKing.Send.getData();
         }
      }
      
      public function closePKKingPanel() : void
      {
         if(m_view && m_view.isPopUp)
         {
            super.closePanel();
            m_view.hide();
         }
      }
      
      public function updateData() : void
      {
         if(m_view)
         {
            m_view.readyToUpdateWhenMainData();
         }
      }
      
      public function refresh() : void
      {
         var _loc1_:RoomStateData = RoomControl.getInstance().stateData;
         if(_loc1_.isInBattle || _loc1_.isHideAll || !_loc1_.nowIsInRoom)
         {
            if(m_view && m_view.isPopUp)
            {
               this.closePKKingPanel();
               if(_loc1_.isInBattle)
               {
                  isOpenPanel = true;
               }
            }
         }
         else if(m_view && m_view.isPopUp)
         {
            m_view.comeInRoom();
         }
         else if(isOpenPanel)
         {
            this.openPKKingPanel();
            isOpenPanel = false;
         }
      }
      
      public function enterPKKingRoom() : void
      {
         if(RoomControl.getInstance().isInRoom)
         {
            net.protocol.room.Send.requestLeaveRoom();
         }
         RoomControl.getInstance().onCreatRoom(CompeteChannelDataControl.getInstance().getCurrentPkKingChannel());
         PKKingControl.getInstance().openPKKingPanel();
      }
      
      public function changePKKingChannle(param1:int = -1) : void
      {
         if(m_isRequestingChangChannel)
         {
            return;
         }
         if(RoomControl.getInstance().stateData.isStartMatch)
         {
            PromptControl.getInstance().autoDestroyText("已经开始匹配，无法更换决斗场。");
            return;
         }
         if(param1 == -1)
         {
            param1 = getCurrentSoulChannel();
         }
         if(param1 != m_channelId)
         {
            m_isRequestingChangChannel = true;
            net.protocol.room.Send.requestChangeRoom(param1);
         }
      }
      
      private function getCurrentSoulChannel() : int
      {
         var _loc2_:int = int(GameData.me.soulID);
         var _loc1_:int = int(GameData.me.level);
         return CompeteChannelDataControl.getInstance().getChannelBySoul(_loc2_,_loc1_);
      }
      
      public function requestStartPKKingMatch() : void
      {
         net.protocol.room.Send.requestStart1V1Match();
      }
      
      public function changePKKingRoom(param1:int = 50) : void
      {
         var _loc3_:int = 0;
         if(RoomControl.getInstance().stateData.isStartMatch)
         {
            PromptControl.getInstance().autoDestroyText("已经开始匹配，无法更换决斗场。");
            return;
         }
         var _loc2_:int = int(GameData.me.soulID);
         switch(param1)
         {
            case 100:
               _loc3_ = CompeteChannelDataControl.getInstance().getChannelBySoul(_loc2_,100);
               break;
            case 50:
               _loc3_ = CompeteChannelDataControl.getInstance().getChannelBySoul(_loc2_,50);
         }
         if(_loc3_ != m_channelId)
         {
            net.protocol.room.Send.requestChangeRoom(m_channelId);
         }
      }
      
      public function changeTo50() : void
      {
         this.changePKKingRoom(50);
      }
      
      public function changeTo100() : void
      {
         this.changePKKingRoom(100);
      }
      
      public function isCanEnter() : Boolean
      {
         var _loc2_:Number = Number(DateManage.getInstance().getTime().getTime());
         var _loc5_:int = _loc2_ / 1000;
         PromptControl.getInstance().debugText("nowTime:" + _loc5_);
         PromptControl.getInstance().debugText("strarttime1:" + PKKingData.startTime1 + "endtime1:" + PKKingData.endTime1);
         PromptControl.getInstance().debugText("strarttime2:" + PKKingData.startTime2 + "endtime2:" + PKKingData.endTime2);
         var _loc4_:int = PKKingData.startTime1;
         var _loc1_:int = PKKingData.endTime1;
         var _loc6_:int = PKKingData.startTime2;
         var _loc3_:int = PKKingData.endTime2;
         if(_loc5_ > _loc4_ && _loc5_ < _loc1_)
         {
            return true;
         }
         if(_loc5_ > _loc6_ && _loc5_ < _loc3_)
         {
            return true;
         }
         return false;
      }
      
      public function startMovie() : void
      {
         if(!PKKingControl.getInstance().IS_SHOW)
         {
            return;
         }
         m_soulFuncData.needMovie = false;
         var _loc2_:Array = [];
         var _loc3_:Array = [];
         if(m_soulFuncData.currentAddFight == 2)
         {
            _loc2_ = [new AnimationItem(3,["NewInterface_LightAppear_Mc"],new Point(900,288)),new AnimationItem(3,["NewInterface_LightAppear_Mc"],new Point(900,366))];
            _loc3_ = [new AnimationItem(2,["NewInterface_LightFly_Mc",1,0,1000,0],new Point(900,288),new Point(430,224)),new AnimationItem(2,["NewInterface_LightFly_Mc",1,0,1000,0],new Point(900,366),new Point(430,224))];
         }
         else if(m_soulFuncData.currentAddFight == 1)
         {
            _loc2_ = [new AnimationItem(3,["NewInterface_LightAppear_Mc"],new Point(900,288))];
            _loc3_ = [new AnimationItem(2,["NewInterface_LightFly_Mc",1,0,1000,0],new Point(900,288),new Point(430,224))];
         }
         var _loc4_:Array = [[_loc2_],[_loc3_],[new AnimationItem(5,[afterMovie])]];
         var _loc1_:IFlow = AnimationFactory.getAnimationByParam(_loc4_);
         _loc1_.start();
      }
      
      public function afterMovie() : void
      {
         m_view.updateSoulMask();
      }
      
      public function receiveAddFight(param1:int = 1) : void
      {
         m_soulFuncData.currentAddFight = param1;
         m_soulFuncData.needMovie = true;
         m_view.readyToUpdateWhenMainData();
      }
      
      public function receiveSoulMainData(param1:int, param2:int, param3:int) : void
      {
         m_soulFuncData.fightWill = param2;
         m_soulFuncData.pkTimeToday = param1;
         m_soulFuncData.isSoulReward = param3 == 2;
         if(m_view != null)
         {
            m_view.readyToUpdateWhenMainData();
         }
      }
      
      public function receiveSoulRewardSuccess() : void
      {
         PromptControl.getInstance().debugText("领取成功");
      }
      
      public function requestSoulMainData() : void
      {
         PKKingSoulSend.requestMainData();
         net.protocol.compete.Send.requestPKDanData();
      }
      
      public function requestSoulReward() : void
      {
         PKKingSoulSend.requestSoulReward();
      }
      
      public function afterSwitch(param1:int, param2:int) : void
      {
         if(checkIsPkking(param2))
         {
            if(param1 == 0)
            {
               m_isRequestingChangChannel = false;
               requestStartPKKingMatch();
            }
            else
            {
               m_isRequestingChangChannel = false;
            }
         }
      }
      
      public function setDanData(param1:int, param2:int) : void
      {
         m_iDanType = param1;
         m_iChestType = param2;
      }
      
      public function setPacksId(param1:int, param2:int) : void
      {
         m_iPacksId = param2;
         m_iPacksType = param1;
         onShowReward();
      }
      
      private function get danType() : int
      {
         return m_iDanType;
      }
      
      public function get loadingDanMovieRes() : MovieClip
      {
         if(m_vecLoadingDan == null || m_vecLoadingDan.length < 2)
         {
            m_vecLoadingDan = new Vector.<MovieClip>();
            m_vecLoadingDan.push(null);
            m_vecLoadingDan.push(Global.g_ResourcesManager.getResForDisObj("SJ_Loading_CompeteLoading_Up") as MovieClip);
            m_vecLoadingDan.push(Global.g_ResourcesManager.getResForDisObj("SJ_Loading_CompeteLoading_Down") as MovieClip);
            m_vecLoadingDan.push(Global.g_ResourcesManager.getResForDisObj("SJ_Loading_CompeteLoading_Box") as MovieClip);
         }
         removeDan(m_vecLoadingDan);
         if(m_vecLoadingDan.length > 0)
         {
            if(danType == 3)
            {
               m_vecLoadingDan[danType]["fla_mcBox"].gotoAndStop(m_iChestType);
            }
            else if(danType > 0)
            {
               m_vecLoadingDan[danType].play();
            }
            if(danType > 0)
            {
               return m_vecLoadingDan[danType];
            }
         }
         return null;
      }
      
      public function removeLoadingDanMovieRes() : void
      {
         removeDan(m_vecLoadingDan);
      }
      
      private function removeDan(param1:Vector.<MovieClip>) : void
      {
         for each(var _loc2_:MovieClip in param1)
         {
            if(_loc2_)
            {
               _loc2_.stop();
               if(_loc2_.parent)
               {
                  _loc2_.parent.removeChild(_loc2_);
               }
            }
         }
      }
      
      public function get danMovieRes() : MovieClip
      {
         if(m_vecDan == null || m_vecDan.length < 2)
         {
            m_vecDan = new Vector.<MovieClip>();
            m_vecDan.push(null);
            m_vecDan.push(Global.g_ResourcesManager.getResForDisObj("SJ_Loading_CompeteLoading_Up") as MovieClip);
            m_vecDan.push(Global.g_ResourcesManager.getResForDisObj("SJ_Loading_CompeteLoading_Down") as MovieClip);
            m_vecDan.push(Global.g_ResourcesManager.getResForDisObj("SJ_Loading_CompeteLoading_Box") as MovieClip);
         }
         removeDan(m_vecDan);
         if(m_vecDan.length > 0)
         {
            if(danType == 3)
            {
               m_vecDan[danType]["fla_mcBox"].gotoAndStop(m_iChestType);
            }
            else if(danType > 0)
            {
               m_vecDan[danType].play();
            }
            if(danType > 0)
            {
               return m_vecDan[danType];
            }
         }
         return null;
      }
      
      public function removeDanMovieRes() : void
      {
         removeDan(m_vecDan);
      }
      
      public function get danReward() : MovieClip
      {
         if(m_danReward == null)
         {
            m_danReward = Global.g_ResourcesManager.getResForDisObj("SJ_Loading_CompeteLoading_BoxReward") as MovieClip;
            m_txtRewardTips = TextFieldUtil.getCenterTextField(16711680,12);
            m_txtRewardTips.x = -42;
            m_txtRewardTips.y = 258;
            m_txtRewardTips.text = "";
            m_danReward.addChild(m_txtRewardTips);
         }
         if(m_danReward && m_danReward.parent)
         {
            m_danReward.stop();
            m_danReward.parent.removeChild(m_danReward);
            m_txtRewardTips.text = "";
         }
         if(m_danReward)
         {
            m_danReward.gotoAndStop(m_iChestType);
         }
         if(m_iChestType > 0)
         {
            return m_danReward;
         }
         return null;
      }
      
      public function removeDanReward() : void
      {
         if(m_danReward && m_danReward.parent)
         {
            m_danReward.stop();
            m_danReward.parent.removeChild(m_danReward);
         }
      }
      
      public function onShowReward() : void
      {
         var _loc1_:String = null;
         var _loc2_:PackRewardConfigDataItem = null;
         var _loc4_:Array = null;
         m_iDanType = 0;
         if(m_txtRewardTips)
         {
            m_txtRewardTips.text = "";
         }
         var _loc3_:String = "获得宝箱：";
         if(m_iPacksType == 2)
         {
            _loc1_ = PKKingDanData.instance.getDanInfo("Name",m_iPacksId);
            _loc3_ += _loc1_;
         }
         else
         {
            _loc2_ = PackRewardConfigData.getInstance().getItem(m_iPacksId);
            if(_loc2_ && _loc2_.rawList && _loc2_.rawList.length > 0)
            {
               _loc4_ = [];
               for each(var _loc5_:PropBaseData in _loc2_.rawList)
               {
                  _loc3_ += _loc5_.name + "x" + _loc5_.curHeapNum + " ";
               }
            }
         }
         if(m_txtRewardTips)
         {
            m_txtRewardTips.text = _loc3_;
         }
      }
      
      public function updateDanData() : void
      {
         if(m_view == null)
         {
            return;
         }
         m_view.updateDanData();
      }
      
      private function initDanData() : void
      {
      }
      
      public function setPkkingDanData(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int, param7:int) : void
      {
         m_iIsFixed = param1;
         m_iDanExp = param2;
         m_iLastIdx = param3;
         m_iWinCnt = param4;
         m_iLoseCnt = param5;
         m_iRewardStatus = param6;
         m_iFixed = param7;
         this.updateDanData();
      }
      
      public function get iFixed() : int
      {
         return m_iFixed;
      }
      
      public function get iDanExp() : int
      {
         return m_iDanExp;
      }
      
      public function get iLastIdx() : int
      {
         return m_iLastIdx;
      }
      
      public function get iRewardStatus() : int
      {
         return m_iRewardStatus;
      }
      
      public function get iWinCnt() : int
      {
         return m_iWinCnt;
      }
      
      public function get iIsFixed() : int
      {
         return m_iIsFixed;
      }
      
      public function get IS_SHOW() : Boolean
      {
         return true;
      }
      
      public function get IS_HAS_REWARD_SHOW() : Boolean
      {
         if(DateManage.getInstance().checkPassTimeByStr("2014/11/1 1:01:00"))
         {
            return false;
         }
         return true;
      }
      
      public function onShowTips() : void
      {
         var _loc1_:PromptMsgCanCallBack = null;
         if(IS_SHOW)
         {
            return;
         }
         _loc1_ = new PromptMsgCanCallBack("新决斗王赛季开启，战意已经全部转换成积分！","提示",1,onChange);
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private function onChange() : void
      {
         net.protocol.compete.Send.requestPKDanExchange();
      }
   }
}

