package ui.room
{
   import control.room.RoomControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import ui.room.PK2.PK2ChannelCompete;
   import ui.room.pk3.PK3ChannelNormal;
   import uiComponent.button.F_button;
   import uiComponent.movieClip.F_page;
   
   public class RoomList
   {
      
      private var m_content:MovieClip;
      
      private var m_roomListVec:Vector.<RoomListItem>;
      
      private var m_btnQuickEnter:F_button;
      
      private var m_btnSearchRoom:F_button;
      
      private var m_btnCreateRoom:F_button;
      
      private var m_page:F_page;
      
      private var m_pageNum:int;
      
      public function RoomList(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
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
      
      private function onPageChange(param1:Event) : void
      {
         this.update();
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         if(m_pageNum <= 0)
         {
            return;
         }
         var _loc1_:Array = RoomControl.getInstance().stateData.roomListArr;
         var _loc3_:int = int(_loc1_.length);
         m_page.maxPage = (_loc3_ - 1 + this.m_pageNum) / m_pageNum;
         _loc2_ = 0;
         while(_loc2_ < m_roomListVec.length)
         {
            m_roomListVec[_loc2_].setData(_loc1_[(m_page.currentPage - 1) * m_pageNum + _loc2_]);
            _loc2_++;
         }
         if(PK2ChannelCompete.checkIsPk2Compete() && !PK2ChannelCompete.checkIsOpen())
         {
            m_btnCreateRoom.enabled = false;
            m_btnQuickEnter.enabled = false;
         }
         else if(PK3ChannelNormal.checkIsPk3Compete() && !PK3ChannelNormal.checkIsOpen())
         {
            m_btnCreateRoom.enabled = false;
            m_btnQuickEnter.enabled = false;
         }
         else if(RoomControl.getInstance().stateData.panelType == 10)
         {
            m_btnCreateRoom.enabled = true;
            m_btnQuickEnter.enabled = false;
         }
         else
         {
            m_btnCreateRoom.enabled = true;
            m_btnQuickEnter.enabled = true;
         }
      }
      
      public function onQuickEnter(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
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
         RoomControl.getInstance().onCreatRoom(RoomControl.getInstance().stateData.roomType);
      }
      
      private function requestCreateRoom() : void
      {
         RoomControl.getInstance().requestCreatRoom(RoomControl.getInstance().stateData.roomType,GameData.me.name + "的队伍","");
      }
      
      public function onRoomClick(param1:RoomEvent) : void
      {
         var _loc2_:RoomItem = param1.Parameter as RoomItem;
         this.requestEnterRoom(_loc2_);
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
   }
}

