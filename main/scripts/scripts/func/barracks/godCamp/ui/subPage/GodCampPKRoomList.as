package func.barracks.godCamp.ui.subPage
{
   import control.compete.CompeteChannelDataControl;
   import control.room.RoomControl;
   import data.GameData;
   import event.LocalEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonSubUI;
   import ui.room.pkNewRoom.ui.PkRoomList;
   import ui.room.pkNewRoom.ui.PkSubTypeGroupUI;
   import uiComponent.button.F_button;
   import wx.core.UIComponent;
   import wx.events.ItemClickEvent;
   
   public class GodCampPKRoomList extends CommonSubUI
   {
      
      private var m_btnBack:F_button;
      
      private var m_roomList:PkRoomList;
      
      private var m_subPage:PkSubTypeGroupUI;
      
      private var m_mcRoomType:MovieClip;
      
      private var m_listType:int;
      
      private var m_refreshType:int;
      
      public function GodCampPKRoomList(param1:DisplayObjectContainer, param2:UIComponent)
      {
         super(param1,param2,1);
      }
      
      override protected function abs_initClassName() : void
      {
         m_resourceName = "GodCamp_PKList";
         m_className = "SJ_GodCamp_PK_List";
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initUI();
         resetAfterLoad();
         if(m_parentPanel)
         {
            m_parentPanel.addChild(m_content);
         }
      }
      
      override public function abs_update() : void
      {
         openWithType(m_refreshType);
         m_roomList.update();
      }
      
      private function initUI() : void
      {
         m_btnBack = new F_button(m_content["fla_btnBack"] as SimpleButton);
         m_btnBack.addEventListener("click",onBack);
         m_roomList = new PkRoomList(m_content["fla_mcRoomList"],m_parentPanel,0);
         m_subPage = new PkSubTypeGroupUI(m_content["fla_mcLevelGroup"],m_parentPanel,1);
         m_subPage.addEventListener("itemClick",onLevelChanged);
         m_mcRoomType = m_content["fla_mcChannelIcon"] as MovieClip;
         m_mcRoomType.stop();
      }
      
      private function onLevelChanged(param1:ItemClickEvent) : void
      {
         var _loc2_:int = CompeteChannelDataControl.getInstance().getChannelIdBySelectIndex(m_listType,param1.index);
         RoomControl.getInstance().setRoomType(_loc2_);
      }
      
      private function onBack(param1:MouseEvent) : void
      {
         dispatchEvent(new LocalEvent("SUBPAGE_CLOSE"));
      }
      
      private function openWithType(param1:int) : void
      {
         m_listType = param1 + 2;
         switch(param1 - 1)
         {
            case 0:
               RoomControl.getInstance().stateData.panelType = 8;
               break;
            case 1:
               RoomControl.getInstance().stateData.panelType = 9;
         }
         visible = true;
         m_mcRoomType.gotoAndStop(param1 + 1);
      }
      
      override public function abs_addInit() : void
      {
         if(m_subPage)
         {
            if(GameData.me.level >= 80)
            {
               m_subPage.selectIndex = 3;
            }
            else if(GameData.me.level >= 50)
            {
               m_subPage.selectIndex = 2;
            }
            else
            {
               m_subPage.selectIndex = 1;
            }
         }
      }
      
      override public function readyToUpdate(... rest) : void
      {
         if(rest.length == 1)
         {
            m_refreshType = rest[0];
         }
         super.readyToUpdate(rest);
      }
      
      override public function set visible(param1:Boolean) : void
      {
         if(m_listType <= 0 && param1 == true)
         {
            throw Error("没有初始化房间类型就打开面板");
         }
         RoomControl.getInstance().stateData.isRoomOpen = param1;
      }
   }
}

