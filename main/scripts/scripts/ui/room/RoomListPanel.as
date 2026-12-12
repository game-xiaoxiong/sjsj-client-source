package ui.room
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import func.areavote.AreaVoteControll;
   import func.mission.MissionModule;
   import func.soulStarSplendor.SoulStarSplendorControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class RoomListPanel extends F_window
   {
      
      protected var m_roomItemType:int = 0;
      
      private var m_roomListVec:Vector.<RoomListItem>;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      protected var m_btnQuickEnter:SimpleButton;
      
      protected var m_btnSearchRoom:SimpleButton;
      
      protected var m_btnCreatRoom:SimpleButton;
      
      protected var m_btnClose:F_button;
      
      private var m_textPage:F_label;
      
      protected var m_pageSize:int = 8;
      
      private var m_onlyShowCreat:Boolean;
      
      private var m_refreshTimer:Timer;
      
      protected var m_mainViewName:String;
      
      protected var m_roomResourceList:Array;
      
      protected var m_hasInitWhenShow:Boolean;
      
      private var m_btnRank:F_button;
      
      private var _alert1:Boolean = false;
      
      private var _roomItem:RoomItem;
      
      private var _availableArr:Array;
      
      public function RoomListPanel(param1:MovieClip, param2:String, param3:Array)
      {
         m_mainViewName = param2;
         m_roomResourceList = param3;
         super(param1);
         this.closeByEsc = false;
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         isExclusive = true;
         exclusiveType = 2;
         this.layer = 8;
         this.moveable = false;
         this.m_barType = 2;
         this.addResourceArr(m_roomResourceList);
      }
      
      override protected function createChildren() : void
      {
         if(!m_mainView)
         {
            m_mainView = Global.g_ResourcesManager.getResForDisObj(m_mainViewName) as MovieClip;
         }
         super.createChildren();
         this.initName();
         this.update();
         if(this.isPopUp)
         {
            this.initWhenShow();
         }
      }
      
      protected function initName() : void
      {
         var _loc1_:int = 0;
         m_roomListVec = new Vector.<RoomListItem>();
         _loc1_ = 0;
         while(_loc1_ < m_pageSize)
         {
            m_roomListVec.push(new RoomListItem(m_mainView["fla_mcRoomItem" + _loc1_] as MovieClip,this.m_roomItemType));
            _loc1_++;
         }
         m_btnPrePage = m_mainView["fla_btnPrePage"];
         m_btnNextPage = m_mainView["fla_btnNextPage"];
         m_btnQuickEnter = m_mainView["fla_btnQuickEnter"];
         m_btnSearchRoom = m_mainView["fla_btnSearchRoom"];
         m_btnCreatRoom = m_mainView["fla_btnCreatRoom"] as SimpleButton;
         this.pushMovingObject(m_btnCreatRoom);
         m_textPage = new F_label(m_mainView["fla_textPage"] as TextField);
      }
      
      private function onclickRank(param1:MouseEvent) : void
      {
         AreaVoteControll.instance.openAreaVoteRankPanel();
      }
      
      private function addAllEventListener() : void
      {
         var _loc1_:int = 0;
         this.m_btnCreatRoom.addEventListener("click",onCreatRoom);
         this.m_btnCreatRoom.visible = true;
         this.m_btnPrePage.addEventListener("click",onPrepageClick);
         this.m_btnNextPage.addEventListener("click",onNextPageClick);
         _loc1_ = 0;
         while(_loc1_ < m_pageSize)
         {
            this.m_roomListVec[_loc1_].addEventListener("CLICK_ROOM",onRoomClick);
            _loc1_++;
         }
         m_btnQuickEnter.addEventListener("click",onQuickEnterRoom);
         if(!m_refreshTimer)
         {
            m_refreshTimer = new Timer(30000);
            m_refreshTimer.start();
            m_refreshTimer.addEventListener("timer",onRefreshTimer);
         }
      }
      
      private function removeAllEventListener() : void
      {
         var _loc1_:int = 0;
         if(m_btnCreatRoom && m_btnPrePage && m_btnNextPage)
         {
            this.m_btnCreatRoom.removeEventListener("click",onCreatRoom);
            this.m_btnPrePage.removeEventListener("click",onPrepageClick);
            this.m_btnNextPage.removeEventListener("click",onNextPageClick);
            _loc1_ = 0;
            while(_loc1_ < m_pageSize)
            {
               this.m_roomListVec[_loc1_].addEventListener("CLICK_ROOM",onRoomClick);
               _loc1_++;
            }
            if(this.m_refreshTimer)
            {
               m_refreshTimer.stop();
               m_refreshTimer.removeEventListener("timer",onRefreshTimer);
               m_refreshTimer = null;
            }
         }
      }
      
      public function onGetNewListArr() : void
      {
         if(this.m_refreshTimer)
         {
            this.m_refreshTimer.reset();
            this.m_refreshTimer.start();
         }
      }
      
      private function onRefreshTimer(param1:TimerEvent) : void
      {
         RoomControl.getInstance().requestRoomList(RoomControl.getInstance().stateData.roomType);
      }
      
      public function clear() : void
      {
         this.resetRoom();
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         _alert1 = param1;
         RoomControl.getInstance()._alert = param1;
      }
      
      public function onCreatRoom(param1:MouseEvent, param2:Boolean = true) : void
      {
         var _loc4_:AdventureData = null;
         var _loc3_:int = 0;
         var _loc6_:SoulSlotData = null;
         var _loc5_:PromptMsgCanCallBack = null;
         var _loc7_:String = null;
         _loc5_ = null;
         if(RoomControl.getInstance().checkCanEnter(RoomControl.getInstance().stateData.roomType))
         {
            _loc4_ = AdventureModel.getInstance().getDataById(RoomControl.getInstance().stateData.roomType);
            if(_loc4_ && _loc4_.ilimitBeast == 1)
            {
               _loc3_ = int(SoulModel.getInstance().getCurSoulId());
               _loc6_ = SoulModel.getInstance().getSoul(_loc3_);
               _alert1 = RoomControl.getInstance()._alert;
               if(!_alert1)
               {
                  if(_loc6_.ball.beastLvl < _loc4_.beastTipLv)
                  {
                     _loc5_ = new PromptMsgCanCallBack("当前地域很危险，您的天命兽等级不够，建议升级后再进入冒险。","系统提示",2,onGo);
                     _loc5_.checkLabel = "本次登录不再提示";
                     _loc5_.checkBoxCallBack = onCheckBoxCallBack;
                     PromptWindowControl.getInstance().prompt(_loc5_);
                  }
                  else
                  {
                     RoomControl.getInstance().onCreatRoom(RoomControl.getInstance().stateData.roomType);
                  }
               }
               else
               {
                  RoomControl.getInstance().onCreatRoom(RoomControl.getInstance().stateData.roomType);
               }
            }
            else
            {
               if(_loc4_ != null)
               {
                  if(_loc4_.passId == 181082)
                  {
                     if(SoulStarSplendorControl.getInstance().starLotteryCount >= 999)
                     {
                        _loc7_ = "无量灵子数量已达上限";
                        _loc5_ = new PromptMsgCanCallBack(_loc7_,"提示",4);
                        PromptWindowControl.getInstance().prompt(_loc5_);
                        return;
                     }
                  }
               }
               RoomControl.getInstance().onCreatRoom(RoomControl.getInstance().stateData.roomType);
            }
         }
      }
      
      private function onGo() : void
      {
         RoomControl.getInstance().onCreatRoom(RoomControl.getInstance().stateData.roomType);
      }
      
      private function onPrepageClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.roomArr.length);
         if(_loc2_ <= m_pageSize)
         {
            RoomControl.getInstance().firstIndex = 0;
         }
         else
         {
            RoomControl.getInstance().firstIndex = (RoomControl.getInstance().firstIndex + _loc2_ - m_pageSize) % _loc2_;
         }
      }
      
      private function onNextPageClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.roomArr.length);
         if(_loc2_ <= m_pageSize)
         {
            RoomControl.getInstance().firstIndex = 0;
         }
         else
         {
            RoomControl.getInstance().firstIndex = (RoomControl.getInstance().firstIndex + m_pageSize) % _loc2_;
         }
      }
      
      public function onRoomClick(param1:RoomEvent, param2:Boolean = true) : void
      {
         var _loc4_:AdventureData = null;
         var _loc3_:int = 0;
         var _loc6_:SoulSlotData = null;
         var _loc5_:PromptMsgCanCallBack = null;
         _roomItem = param1.Parameter as RoomItem;
         if(RoomControl.getInstance().checkCanEnter(RoomControl.getInstance().stateData.roomType))
         {
            _loc4_ = AdventureModel.getInstance().getDataById(RoomControl.getInstance().stateData.roomType);
            if(_loc4_ && _loc4_.ilimitBeast == 1)
            {
               _loc3_ = int(SoulModel.getInstance().getCurSoulId());
               _loc6_ = SoulModel.getInstance().getSoul(_loc3_);
               _alert1 = RoomControl.getInstance()._alert;
               if(!_alert1)
               {
                  if(_loc6_.ball.beastLvl < _loc4_.beastTipLv)
                  {
                     _loc5_ = new PromptMsgCanCallBack("当前地域很危险，您的天命兽等级不够，建议升级后再进入冒险。","系统提示",2,onGo3);
                     _loc5_.checkLabel = "本次登录不再提示";
                     _loc5_.checkBoxCallBack = onCheckBoxCallBack;
                     PromptWindowControl.getInstance().prompt(_loc5_);
                  }
                  else
                  {
                     this.requestEnterRoom(_roomItem);
                  }
               }
               else
               {
                  this.requestEnterRoom(_roomItem);
               }
            }
            else
            {
               this.requestEnterRoom(_roomItem);
            }
         }
      }
      
      protected function requestEnterRoom(param1:RoomItem) : void
      {
         if(!RoomControl.getInstance().checkLevelEnough(param1.type))
         {
            return;
         }
         trace("点击房间的事件roomId[",param1.serialNumber,"]");
         if(param1)
         {
            if(param1.hasPassword)
            {
               RoomControl.getInstance().openPassWordPanel(param1.serialNumber);
            }
            else
            {
               RoomControl.getInstance().requestEnterRoom(param1.serialNumber,"");
            }
         }
      }
      
      private function get roomArr() : Array
      {
         return RoomControl.getInstance().stateData.roomListArr;
      }
      
      override public function show() : void
      {
         super.show();
         this.initWhenShow();
      }
      
      protected function initWhenShow() : void
      {
         if(m_hasInitWhenShow || !this.m_loadCompleted)
         {
            return;
         }
         m_hasInitWhenShow = true;
         this.addAllEventListener();
      }
      
      override public function hide() : void
      {
         super.hide();
         m_hasInitWhenShow = false;
         this.removeAllEventListener();
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         RoomControl.getInstance().closePanel();
         MissionModule.getInstance().taskListPanelRefresh();
      }
      
      private function resetRoom() : void
      {
         var _loc2_:RoomItem = null;
         var _loc3_:int = 0;
         var _loc1_:int = int(this.roomArr.length);
         _loc3_ = 0;
         while(_loc3_ < m_pageSize)
         {
            this.m_roomListVec[_loc3_].enable = false;
            _loc3_++;
         }
         if(_loc1_ <= m_pageSize)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc1_)
            {
               _loc2_ = this.roomArr[(RoomControl.getInstance().firstIndex + _loc3_) % _loc1_];
               this.m_roomListVec[_loc3_].setData(_loc2_);
               _loc3_++;
            }
            this.m_btnPrePage.visible = false;
            this.m_btnNextPage.visible = false;
         }
         else
         {
            _loc3_ = 0;
            while(_loc3_ < m_pageSize)
            {
               _loc2_ = this.roomArr[(RoomControl.getInstance().firstIndex + _loc3_) % _loc1_];
               this.m_roomListVec[_loc3_].setData(_loc2_);
               _loc3_++;
            }
            if(!m_onlyShowCreat)
            {
               this.m_btnPrePage.visible = true;
               this.m_btnNextPage.visible = true;
            }
         }
         m_textPage.visible = false;
      }
      
      protected function onQuickEnterRoom(param1:MouseEvent, param2:Boolean = true) : void
      {
         var _loc6_:RoomItem = null;
         var _loc4_:AdventureData = null;
         var _loc3_:int = 0;
         var _loc8_:SoulSlotData = null;
         var _loc7_:PromptMsgCanCallBack = null;
         var _loc10_:String = null;
         _loc7_ = null;
         _loc4_ = null;
         _loc3_ = 0;
         _loc8_ = null;
         _loc7_ = null;
         var _loc5_:int = 0;
         _loc5_ = 0;
         _loc5_ = 0;
         var _loc9_:Array = this.roomArr;
         _availableArr = [];
         for each(_loc6_ in _loc9_)
         {
            if(_loc6_.roomState == 0 && _loc6_.curCount < _loc6_.maxCount && !_loc6_.hasPassword)
            {
               _availableArr.push(_loc6_);
            }
         }
         _alert1 = RoomControl.getInstance()._alert;
         if(_availableArr.length == 0)
         {
            if(RoomControl.getInstance().checkCanEnter(RoomControl.getInstance().stateData.roomType))
            {
               _loc4_ = AdventureModel.getInstance().getDataById(RoomControl.getInstance().stateData.roomType);
               if(_loc4_ && _loc4_.ilimitBeast == 1)
               {
                  _loc3_ = int(SoulModel.getInstance().getCurSoulId());
                  _loc8_ = SoulModel.getInstance().getSoul(_loc3_);
                  if(!_alert1)
                  {
                     if(_loc8_.ball.beastLvl < _loc4_.beastTipLv)
                     {
                        _loc7_ = new PromptMsgCanCallBack("当前地域很危险，您的天命兽等级不够，建议升级后再进入冒险。","系统提示",2,onGo1);
                        _loc7_.checkLabel = "本次登录不再提示";
                        _loc7_.checkBoxCallBack = onCheckBoxCallBack;
                        PromptWindowControl.getInstance().prompt(_loc7_);
                     }
                     else
                     {
                        RoomControl.getInstance().requestRoomList(RoomControl.getInstance().stateData.roomType);
                        requestCreateRoom();
                     }
                  }
                  else
                  {
                     RoomControl.getInstance().requestRoomList(RoomControl.getInstance().stateData.roomType);
                     requestCreateRoom();
                  }
               }
               else
               {
                  if(_loc4_ != null)
                  {
                     if(_loc4_.passId == 181082)
                     {
                        if(SoulStarSplendorControl.getInstance().starLotteryCount >= 999)
                        {
                           _loc10_ = "无量灵子数量已达上限";
                           _loc7_ = new PromptMsgCanCallBack(_loc10_,"提示",4);
                           PromptWindowControl.getInstance().prompt(_loc7_);
                           return;
                        }
                     }
                  }
                  RoomControl.getInstance().requestRoomList(RoomControl.getInstance().stateData.roomType);
                  requestCreateRoom();
               }
            }
         }
         else
         {
            _loc4_ = AdventureModel.getInstance().getDataById(RoomControl.getInstance().stateData.roomType);
            if(_loc4_ && _loc4_.ilimitBeast == 1)
            {
               _loc3_ = int(SoulModel.getInstance().getCurSoulId());
               _loc8_ = SoulModel.getInstance().getSoul(_loc3_);
               if(!_alert1)
               {
                  if(_loc8_.ball.beastLvl < _loc4_.beastTipLv)
                  {
                     _loc7_ = new PromptMsgCanCallBack("当前地域很危险，您的天命兽等级不够，建议升级后再进入冒险。","系统提示",2,onGo2);
                     _loc7_.checkLabel = "本次登录不再提示";
                     _loc7_.checkBoxCallBack = onCheckBoxCallBack;
                     PromptWindowControl.getInstance().prompt(_loc7_);
                  }
                  else
                  {
                     _loc5_ = _availableArr.length * Math.random();
                     this.requestEnterRoom(_availableArr[_loc5_] as RoomItem);
                  }
               }
               else
               {
                  _loc5_ = _availableArr.length * Math.random();
                  this.requestEnterRoom(_availableArr[_loc5_] as RoomItem);
               }
            }
            else
            {
               _loc5_ = _availableArr.length * Math.random();
               this.requestEnterRoom(_availableArr[_loc5_] as RoomItem);
            }
         }
      }
      
      private function onGo1() : void
      {
         RoomControl.getInstance().requestRoomList(RoomControl.getInstance().stateData.roomType);
         requestCreateRoom();
      }
      
      private function onGo2() : void
      {
         var _loc1_:int = _availableArr.length * Math.random();
         this.requestEnterRoom(_availableArr[_loc1_] as RoomItem);
      }
      
      private function onGo3() : void
      {
         this.requestEnterRoom(_roomItem);
      }
      
      protected function requestCreateRoom() : void
      {
         RoomControl.getInstance().requestCreatRoom(RoomControl.getInstance().stateData.roomType,GameData.me.name + "的航船","");
      }
      
      public function onlyShowCreat() : void
      {
         var _loc1_:int = 0;
         m_onlyShowCreat = true;
         this.m_btnCreatRoom.visible = true;
         m_btnPrePage.visible = false;
         m_btnNextPage.visible = false;
         m_btnQuickEnter.visible = false;
         m_textPage.visible = false;
         _loc1_ = 0;
         while(_loc1_ < m_pageSize)
         {
            this.m_roomListVec[_loc1_].visible = false;
            _loc1_++;
         }
      }
      
      public function showNormal() : void
      {
         var _loc1_:int = 0;
         m_onlyShowCreat = false;
         m_btnQuickEnter.visible = true;
         this.m_btnCreatRoom.visible = true;
         m_textPage.visible = false;
         _loc1_ = 0;
         while(_loc1_ < m_pageSize)
         {
            this.m_roomListVec[_loc1_].visible = true;
            _loc1_++;
         }
      }
      
      public function update() : void
      {
         var _loc1_:RoomStateData = RoomControl.getInstance().stateData;
         if((_loc1_.isHideAll || _loc1_.isInBattle || !_loc1_.isRoomOpen) && !staticCFG.isCommonArea())
         {
            if(this.isPopUp)
            {
               this.hide();
            }
         }
         else if(_loc1_.nowIsInRoom)
         {
            if(this.isPopUp)
            {
               this.hide();
            }
         }
         else if(this.checkIfShow(_loc1_))
         {
            if(!this.isPopUp)
            {
               this.show();
            }
            this.resetData();
         }
         else if(this.isPopUp)
         {
            this.hide();
         }
      }
      
      protected function checkIfShow(param1:RoomStateData) : Boolean
      {
         return false;
      }
      
      protected function resetData() : void
      {
         if(!this.m_loadCompleted || !this.isPopUp)
         {
            return;
         }
         var _loc1_:RoomStateData = RoomControl.getInstance().stateData;
         this.resetRoom();
      }
   }
}

