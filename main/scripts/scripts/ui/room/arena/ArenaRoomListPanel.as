package ui.room.arena
{
   import cfg.Global;
   import control.compete.CompeteChannelDataControl;
   import control.data.DataSoulAvatarControl;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import data.GameData;
   import data.SoulAvatarData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.mission.MissionModule;
   import module.StaticModule;
   import net.protocol.arenapk.ArenaPKSend;
   import ui.prompt.PromptControl;
   import ui.room.PKKing.PKKingControl;
   import ui.room.RoomEvent;
   import ui.room.RoomItem;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class ArenaRoomListPanel extends ArenaRoomPKingList
   {
      
      private var m_soulGroupUI:ArenaRoomPKingSoulGroup;
      
      private var m_tabBar:F_tabBar;
      
      private var m_btnBag:F_button;
      
      public function ArenaRoomListPanel(param1:MovieClip = null)
      {
         this.m_roomItemType = 12;
         super(param1,"SJ_Arena_MainUI",["ArenaUI"]);
      }
      
      override public function hide() : void
      {
         super.hide();
         removeEvent();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_pageSize = 6;
         m_layer = 7;
         exclusiveType = 2;
         tabEnabled = false;
         m_barType = 2;
      }
      
      override protected function initName() : void
      {
         super.initName();
         initOther();
      }
      
      private function initOther() : void
      {
         var _loc1_:int = 0;
         m_soulGroupUI = new ArenaRoomPKingSoulGroup(m_mainView["fla_mcSoulGroup"],this,0);
         m_soulGroupUI.abs_update();
         m_soulGroupUI.abs_addInit();
         m_tabBar = new F_tabBar();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_tabBar.pushButton(new F_button(m_mainView["fla_btnRoom" + _loc1_]));
            _loc1_++;
         }
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_mainView["fla_btnRoom3"].visible = false;
         m_btnBag = new F_button(m_mainView["fla_ButtonPackage"]["f_btnPackage"]);
         m_btnBag.addEventListener("click",onOpenBag);
         this.m_btnCreatRoom.visible = false;
         addEvent();
      }
      
      override public function show() : void
      {
         super.show();
         if(m_soulGroupUI == null)
         {
            return;
         }
         addEvent();
      }
      
      private function changeSoulHead(param1:LocalEvent) : void
      {
         var _loc3_:int = int(GameData.me.avatarResId);
         var _loc2_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(_loc3_);
         if(_loc2_)
         {
            m_soulGroupUI.abs_update();
         }
      }
      
      private function addEvent() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         m_soulGroupUI.abs_update();
         MissionModule.getInstance().openOrCloseTaskList(false);
         Global.g_LocalEvents.addEventListener("SOUL_SUIT_CHANGE",changeSoulHead);
         var _loc3_:int = CompeteChannelDataControl.getInstance().getChannelBySoulInArena(GameData.me.soulID);
         switch(_loc3_ - 19)
         {
            case 0:
               _loc1_ = 1;
               break;
            case 1:
               _loc1_ = 2;
               break;
            case 2:
               _loc1_ = 3;
         }
         if(m_tabBar.selectIndex == _loc1_)
         {
            _loc2_ = int(CompeteChannelDataControl.ROOM_ARENA_TYPE_ARR[_loc1_]);
            RoomControl.getInstance().setRoomType(_loc2_);
         }
         else
         {
            m_tabBar.selectIndex = _loc1_;
         }
      }
      
      private function removeEvent() : void
      {
         Global.g_LocalEvents.removeEventListener("SOUL_SUIT_CHANGE",changeSoulHead);
      }
      
      private function onStartGame(param1:MouseEvent) : void
      {
         if(!onCheckIsCanEnterRoom())
         {
            return;
         }
         var _loc4_:Array = RoomControl.getInstance().stateData.roomListArr;
         var _loc2_:Array = [];
         for each(var _loc3_:RoomItem in _loc4_)
         {
            if(_loc3_.roomState == 0 && _loc3_.curCount < _loc3_.maxCount && !_loc3_.hasPassword)
            {
               _loc2_.push(_loc3_);
            }
         }
         if(_loc2_.length == 0)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("没擂台");
         }
         else
         {
            this.requestEnterRoom(_loc2_[0] as RoomItem);
         }
      }
      
      override protected function onQuickEnterRoom(param1:MouseEvent, param2:Boolean = true) : void
      {
         onStartGame(param1);
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         var _loc3_:int = int(param1.index);
         var _loc2_:int = int(CompeteChannelDataControl.ROOM_ARENA_TYPE_ARR[_loc3_]);
         RoomControl.getInstance().setRoomType(_loc2_);
      }
      
      override protected function checkIfShow(param1:RoomStateData) : Boolean
      {
         if(RoomControl.getInstance().stateData.panelType == 12)
         {
            return true;
         }
         return false;
      }
      
      override protected function resetData() : void
      {
         if(this.m_loadCompleted && Boolean(this.isPopUp))
         {
            super.resetData();
            showNormal();
         }
      }
      
      override public function onlyShowCreat() : void
      {
         super.onlyShowCreat();
      }
      
      override public function showNormal() : void
      {
         super.showNormal();
      }
      
      override public function onRoomClick(param1:RoomEvent, param2:Boolean = true) : void
      {
         if(!onCheckIsCanEnterRoom())
         {
            return;
         }
         super.onRoomClick(param1,param2);
      }
      
      private function onCheckIsCanEnterRoom() : Boolean
      {
         if(PKKingControl.getInstance().changingSoul)
         {
            PromptControl.getInstance().autoDestroyText("正在切换武魂");
            return false;
         }
         var _loc3_:int = int(GameData.me.soulID);
         var _loc2_:int = int(GameData.me.level);
         var _loc4_:int = CompeteChannelDataControl.getInstance().getChannelBySoulInArena(_loc3_);
         var _loc1_:int = RoomControl.getInstance().stateData.roomType;
         if(_loc1_ != CompeteChannelDataControl.ROOM_ARENA_TYPE_ARR[4] && _loc4_ != _loc1_)
         {
            PromptControl.getInstance().autoDestroyText("出战的武魂不能在这一组打擂台哦");
            return false;
         }
         if(GameData.me.level < 100)
         {
            PromptControl.getInstance().autoDestroyText("出战的武魂需要等级达到100");
            return false;
         }
         return true;
      }
      
      override protected function requestEnterRoom(param1:RoomItem) : void
      {
         if(!RoomControl.getInstance().checkLevelEnough(param1.type))
         {
            return;
         }
         trace("点击房间的事件roomId[",param1.serialNumber,"]");
         if(param1)
         {
            ArenaPKSend.requestEnterArenaPKRoom(param1.serialNumber);
         }
      }
      
      private function onOpenBag(param1:MouseEvent) : void
      {
         StaticModule.BackPackModule.openOrClosePanel();
      }
      
      override public function onCreatRoom(param1:MouseEvent, param2:Boolean = true) : void
      {
      }
   }
}

