package ui.room.pkNewRoom.ui
{
   import control.compete.CompeteChannelDataControl;
   import control.prompt.PromptWindowControl;
   import control.room.PKInviteControl;
   import control.room.RoomControl;
   import data.GameData;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import ui.room.RoomEvent;
   import ui.room.RoomItem;
   import ui.room.RoomListItem;
   import uiComponent.button.F_button;
   import uiComponent.movieClip.F_page;
   import wx.core.UIComponent;
   
   public class PkRoomList extends CommonSubUI
   {
      
      private var m_roomListVec:Vector.<RoomListItem>;
      
      private var m_btnQuickEnter:F_button;
      
      private var m_btnCreateRoom:F_button;
      
      private var m_page:F_page;
      
      private var m_pageNum:int;
      
      private var m_tempRoomItem:RoomItem;
      
      public function PkRoomList(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_roomListVec = new Vector.<RoomListItem>();
         _loc1_ = 0;
         while(m_content["fla_mcRoomItem" + _loc1_])
         {
            m_roomListVec.push(new RoomListItem(m_content["fla_mcRoomItem" + _loc1_],2));
            this.m_roomListVec[_loc1_].addEventListener("CLICK_ROOM",onRoomClick);
            _loc1_++;
         }
         m_pageNum = _loc1_;
         m_page = new F_page(m_content["fla_mcPage"]);
         m_page.addEventListener("change",onPageChange);
         m_btnQuickEnter = new F_button(m_content["fla_btnQuickEnter"]);
         m_btnCreateRoom = new F_button(m_content["fla_btnCreatRoom"]);
         m_btnQuickEnter.addEventListener("click",onQuickEnter);
         m_btnCreateRoom.addEventListener("click",onCreateRoom);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
      
      private function onPageChange(param1:Event) : void
      {
         this.update();
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         if(m_pageNum <= 0)
         {
            return;
         }
         var _loc1_:Array = RoomControl.getInstance().stateData.roomListArr;
         var _loc4_:int = int(_loc1_.length);
         m_page.maxPage = (_loc4_ - 1 + this.m_pageNum) / m_pageNum;
         _loc3_ = 0;
         while(_loc3_ < m_roomListVec.length)
         {
            m_roomListVec[_loc3_].setData(_loc1_[(m_page.currentPage - 1) * m_pageNum + _loc3_]);
            _loc3_++;
         }
         var _loc2_:int = RoomControl.getInstance().stateData.roomType;
         if(CompeteChannelDataControl.getInstance().checkCanEnter(_loc2_))
         {
            m_btnCreateRoom.enabled = true;
            m_btnQuickEnter.enabled = true;
         }
         else
         {
            PromptControl.getInstance().autoDestroyText(CompeteChannelDataControl.getInstance().getChannelInfo(_loc2_));
            m_btnCreateRoom.enabled = false;
            m_btnQuickEnter.enabled = false;
         }
      }
      
      public function onQuickEnter(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         if(!this.onCheckSoulChannel2())
         {
            return;
         }
         var _loc5_:Array = RoomControl.getInstance().stateData.roomListArr;
         var _loc2_:Array = [];
         for each(var _loc4_:RoomItem in _loc5_)
         {
            if(_loc4_.roomState == 0 && _loc4_.curCount < _loc4_.maxCount && !_loc4_.hasPassword)
            {
               _loc2_.push(_loc4_);
            }
         }
         if(_loc2_.length == 0)
         {
            RoomControl.getInstance().requestRoomList(RoomControl.getInstance().stateData.roomType);
            requestCreateRoom();
         }
         else
         {
            _loc3_ = _loc2_.length * Math.random();
            this.requestEnterRoom(_loc2_[_loc3_] as RoomItem);
         }
      }
      
      public function onCreateRoom(param1:MouseEvent) : void
      {
         if(!this.onCheckSoulChannel2())
         {
            return;
         }
         RoomControl.getInstance().onCreatRoom(RoomControl.getInstance().stateData.roomType);
      }
      
      public function onCheckSoulChannel2() : Boolean
      {
         return true;
      }
      
      private function requestCreateRoom() : void
      {
         RoomControl.getInstance().requestCreatRoom(RoomControl.getInstance().stateData.roomType,GameData.me.name + "的队伍","");
      }
      
      public function onRoomClick(param1:RoomEvent) : void
      {
         if(!this.onCheckSoulChannel2())
         {
            return;
         }
         var _loc2_:RoomItem = param1.Parameter as RoomItem;
         this.requestEnterRoom(_loc2_);
      }
      
      protected function requestEnterRoom(param1:RoomItem) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(!RoomControl.getInstance().checkLevelEnough(param1.type))
         {
            return;
         }
         trace("点击房间的事件roomId[",param1.serialNumber,"]");
         if(param1)
         {
            if(RoomControl.getInstance().checkCurrentType() == 10 && param1.curCount == param1.maxCount && PKInviteControl.getInstance().isAudienceOpen)
            {
               m_tempRoomItem = param1;
               _loc3_ = "对战人数已满，是否进入旁观？";
               _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",4);
               _loc2_.yesLabel = "进去旁观";
               _loc2_.noLabel = "取消";
               _loc2_.yesCallBack = requestEnterAudience;
               PromptWindowControl.getInstance().prompt(_loc2_);
            }
            else if(param1.hasPassword)
            {
               RoomControl.getInstance().openPassWordPanel(param1.serialNumber);
            }
            else
            {
               RoomControl.getInstance().requestEnterRoom(param1.serialNumber,"");
            }
         }
      }
      
      private function requestEnterAudience() : void
      {
         if(m_tempRoomItem.hasPassword)
         {
            RoomControl.getInstance().openPassWordPanel(m_tempRoomItem.serialNumber,1);
         }
         else
         {
            RoomControl.getInstance().requestEnterRoom(m_tempRoomItem.serialNumber,"",1);
         }
      }
   }
}

