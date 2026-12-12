package ui.room.pkNewRoom.ui
{
   import control.compete.CompeteChannelDataControl;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import func.BeastRace.BeastRaceControl;
   import func.PKRace.PKRaceControl;
   import newFunc.ActivitySend;
   import newFunc.fairRace.FairRaceControl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.room.PKKing.PKKingControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.checkBox.CheckBoxProxy;
   import utils.ImageProcessUtil;
   import wx.events.ItemClickEvent;
   
   public class PkAllRoomListPanel extends CommonWindow
   {
      
      private var m_pkModeBar:F_tabBar;
      
      private var m_btnPkKing:F_button;
      
      private var m_roomList:PkRoomList;
      
      private var m_subTypeGroupVec:Vector.<PkSubTypeGroupUI>;
      
      private var m_mcFire:MovieClip;
      
      private var m_mcPKFire:MovieClip;
      
      private var m_mcChannelHolder:MovieClip;
      
      private var m_btnPkWheel:F_button;
      
      private var m_btnPkFair:F_button;
      
      private var m_btnBeast:F_button;
      
      private var m_mcBeastFire:MovieClip;
      
      private var m_mcTopBmp:MovieClip;
      
      private var m_mcMidBmp:MovieClip;
      
      private var m_posterHolder:PkPosterHolder;
      
      private var m_checkBox:CheckBoxProxy;
      
      private var m_checkBox60:MovieClip;
      
      private var m_curChannel:int = 0;
      
      private var m_colorArr:Array = [8970123,6737151,15776631,16738047,13012444,8970123];
      
      public function PkAllRoomListPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      public function getRootTypeIndex() : int
      {
         return m_pkModeBar.selectIndex;
      }
      
      private function onlyLevelGroup() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_subTypeGroupVec.length)
         {
            m_subTypeGroupVec[_loc1_].visible = false;
            _loc1_++;
         }
         if(m_pkModeBar.selectIndex - 1 < m_subTypeGroupVec.length)
         {
            m_subTypeGroupVec[m_pkModeBar.selectIndex - 1].visible = true;
         }
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc4_:PkSubTypeGroupUI = null;
         var _loc1_:int = 0;
         m_mainView.x -= 35;
         super.abs_initChildrenName();
         m_mcTopBmp = m_mainView["fla_mcTopBmp"];
         m_mcMidBmp = m_mainView["fla_mcMidBmp"];
         m_posterHolder = new PkPosterHolder(m_mainView["fla_mcPoster"],this,0);
         m_mcTopBmp.gotoAndStop(1);
         m_mcChannelHolder = m_mainView["fla_mcChannelIcon"];
         m_mcChannelHolder.gotoAndStop(1);
         m_roomList = new PkRoomList(m_mainView["fla_mcRoomList"],this,0);
         m_checkBox60 = m_mainView["fla_mcRoomList"]["fla_checkBox60"] as MovieClip;
         var _loc3_:MovieClip = m_mainView["fla_mcRoomList"]["fla_checkBox60"]["fla_checkBox"] as MovieClip;
         m_checkBox = new CheckBoxProxy(_loc3_);
         m_checkBox.select = false;
         m_checkBox.addEventListener("click",onCheckBoxClick);
         m_pkModeBar = new F_tabBar();
         m_subTypeGroupVec = new Vector.<PkSubTypeGroupUI>();
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            _loc4_ = new PkSubTypeGroupUI(m_mainView["fla_mcLevelGroup" + _loc2_],this,_loc2_);
            _loc4_.addEventListener("itemClick",onSwitchSubPage);
            m_subTypeGroupVec.push(_loc4_);
            _loc2_++;
         }
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_pkModeBar.pushButton(new F_button(this.m_mainView["fla_btnChannel" + (_loc1_ + 1)]));
            _loc1_++;
         }
         m_pkModeBar.addEventListener("itemClick",onChannelChange);
         m_pkModeBar.setButtonVisible(3,false);
         m_btnPkKing = new F_button(m_mainView["fla_btnJueDouWang"]);
         m_btnPkKing.addEventListener("click",onOpenPKKingPanel);
         m_mcFire = m_mainView["fla_mcFire"];
         m_mcFire.gotoAndStop(1);
         m_mcFire.mouseChildren = false;
         m_mcFire.mouseEnabled = false;
         m_mcFire.visible = false;
         pushMovingObject(m_mcFire);
         m_btnPkWheel = new F_button(m_mainView["fla_btnWheel"]);
         m_btnPkWheel.addEventListener("click",onPKWheelPanel);
         m_mcPKFire = m_mainView["fla_mcPKFire"];
         m_mcPKFire.gotoAndStop(1);
         m_mcPKFire.mouseChildren = false;
         m_mcPKFire.mouseEnabled = false;
         m_btnBeast = new F_button(m_mainView["fla_btnBeast"]);
         m_btnBeast.addEventListener("click",onBeastRace);
         m_mcBeastFire = m_mainView["fla_mcBeastFire"];
         m_mcBeastFire.gotoAndStop(1);
         m_mcBeastFire.mouseChildren = false;
         m_mcBeastFire.mouseEnabled = false;
         m_btnBeast.visible = false;
         m_mcBeastFire.visible = false;
         m_btnPkFair = new F_button(m_mainView["fla_btnFair"]);
         m_btnPkFair.addEventListener("click",onPKFairPanel);
      }
      
      private function onSwitchSubPage(param1:ItemClickEvent) : void
      {
         var _loc2_:int = int(param1.index);
         var _loc3_:int = CompeteChannelDataControl.getInstance().getChannelIdBySelectIndex(getRootTypeIndex(),_loc2_);
         RoomControl.getInstance().setRoomType(_loc3_);
         changeTopBmp(_loc2_);
         m_checkBox60.visible = _loc3_ == 54 || _loc3_ == 18;
         m_curChannel = _loc3_;
         if(_loc3_ == 18)
         {
            m_checkBox.select = RoomControl.getInstance().frame60State[0] == 1;
         }
         if(_loc3_ == 54)
         {
            m_checkBox.select = RoomControl.getInstance().frame60State[1] == 1;
         }
      }
      
      public function changeTopBmp(param1:int) : void
      {
         m_mcTopBmp.gotoAndStop(param1);
         m_mcMidBmp.filters = [ImageProcessUtil.getInstance().generateToneColorMatrix(m_colorArr[param1 - 1],0.39)];
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc3_:int = 11;
         if(m_curChannel == 54)
         {
            _loc3_ = 12;
         }
         var _loc2_:int = m_checkBox.select ? 1 : 0;
         ActivitySend.requestExchange(_loc3_,3,_loc2_);
      }
      
      private function getSubBar(param1:int) : PkSubTypeGroupUI
      {
         if(param1 >= m_subTypeGroupVec.length)
         {
            return m_subTypeGroupVec[0];
         }
         return m_subTypeGroupVec[param1];
      }
      
      private function onChannelChange(param1:ItemClickEvent) : void
      {
         var _loc2_:int = int(param1.index);
         whenSelectRoot(_loc2_);
      }
      
      private function showChannelIcon(param1:int) : void
      {
         m_mcChannelHolder.gotoAndStop(param1);
         m_posterHolder.resetPageById(param1);
      }
      
      protected function onBeastRace(param1:Event) : void
      {
         BeastRaceControl.getInstance().openBeastRacePanel();
      }
      
      protected function onPKWheelPanel(param1:Event) : void
      {
         PKRaceControl.getInstance().openPKRacePanel();
      }
      
      protected function onPKFairPanel(param1:Event) : void
      {
         FairRaceControl.getInstance().openPanel();
      }
      
      protected function onOpenPKKingPanel(param1:Event) : void
      {
         if(RoomControl.getInstance().stateData.isInRoom)
         {
            PromptControl.getInstance().debugText("已经在房间里面");
            return;
         }
         PKKingControl.getInstance().enterPKKingRoom();
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         RoomControl.getInstance().closePanel();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "";
         mainViewClass = "PkNewRoom_RoomList_Mc";
         m_resourceList = ["PkNewRoom","RoomCommonResource"];
         exclusiveType = 2;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         m_roomList.update();
      }
      
      private function setRootSelectIndex(param1:int) : void
      {
         if(m_pkModeBar.selectIndex == param1)
         {
            whenSelectRoot(param1);
         }
         else
         {
            m_pkModeBar.selectIndex = param1;
         }
      }
      
      private function whenSelectRoot(param1:int) : void
      {
         var _loc2_:int = 0;
         PromptControl.getInstance().debugText("点击了频道" + param1);
         onlyLevelGroup();
         if(RoomControl.getInstance().subSelectIndex != -1)
         {
            getSubBar(getRootTypeIndex() - 1).selectIndex = RoomControl.getInstance().subSelectIndex;
            RoomControl.getInstance().subSelectIndex = -1;
         }
         else if(getSubBar(getRootTypeIndex() - 1).selectIndex == -1)
         {
            _loc2_ = CompeteChannelDataControl.getInstance().getDefaultIndex(getRootTypeIndex());
            if(_loc2_ != -1)
            {
               getSubBar(getRootTypeIndex() - 1).selectIndex = _loc2_;
            }
         }
         else
         {
            getSubBar(getRootTypeIndex() - 1).selectIndex = getSubBar(getRootTypeIndex() - 1).selectIndex;
         }
         showChannelIcon(param1);
         showBottomBmp(param1);
      }
      
      private function showBottomBmp(param1:int) : void
      {
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         if(RoomControl.getInstance().rootSelectIndex != -1)
         {
            setRootSelectIndex(RoomControl.getInstance().rootSelectIndex);
            RoomControl.getInstance().rootSelectIndex = -1;
         }
         else if(getRootTypeIndex() == -1)
         {
            setRootSelectIndex(1);
         }
         else
         {
            setRootSelectIndex(getRootTypeIndex());
         }
         if(PKKingControl.getInstance().isCanEnter())
         {
            m_mcFire.gotoAndPlay(1);
            m_mcFire.visible = true;
         }
         else
         {
            m_mcFire.stop();
            m_mcFire.visible = false;
         }
      }
      
      public function update() : void
      {
         var _loc1_:RoomStateData = RoomControl.getInstance().stateData;
         if(_loc1_.isHideAll || _loc1_.isInBattle || !_loc1_.isRoomOpen)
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
      
      private function checkIfShow(param1:RoomStateData) : Boolean
      {
         if(param1.panelPosition != 0)
         {
            return false;
         }
         if(param1.panelType == 11 || param1.panelType == 8 || param1.panelType == 9 || param1.panelType == 10 || param1.panelType == 3)
         {
            return true;
         }
         return false;
      }
      
      public function resetData() : void
      {
         if(!this.m_loadCompleted)
         {
            return;
         }
         m_roomList.update();
         showNormal();
      }
      
      private function getCurrentSelectChannel() : int
      {
         return CompeteChannelDataControl.getInstance().getChannelIdBySelectIndex(m_pkModeBar.selectIndex,m_subTypeGroupVec[m_pkModeBar.selectIndex - 1].selectIndex);
      }
      
      private function showNormal() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = int(CompeteChannelDataControl.ALL_COMPETE_CHANNEL[m_pkModeBar.selectIndex - 1].length);
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            if(getRootTypeIndex() == 2 && _loc1_ == 2)
            {
               if(PKKingControl.getInstance().isCanEnter())
               {
                  this.getSubBar(getRootTypeIndex() - 1).setVisible(_loc1_,true);
               }
               else
               {
                  this.getSubBar(getRootTypeIndex() - 1).setVisible(_loc1_,false);
               }
            }
            else if(getRootTypeIndex() == 3)
            {
               _loc3_ = CompeteChannelDataControl.getInstance().getChannelIdBySelectIndex(m_pkModeBar.selectIndex,_loc1_ + 1);
               if(CompeteChannelDataControl.getInstance().checkCanEnter(_loc3_))
               {
                  this.getSubBar(getRootTypeIndex() - 1).setVisible(_loc1_,true,true);
               }
               else
               {
                  this.getSubBar(getRootTypeIndex() - 1).setVisible(_loc1_,false,true);
               }
            }
            else
            {
               _loc3_ = CompeteChannelDataControl.getInstance().getChannelIdBySelectIndex(m_pkModeBar.selectIndex,_loc1_ + 1);
               if(GameData.me.competeLevel < CompeteChannelDataControl.getInstance().getChannelMinLevel(_loc3_) || GameData.me.competeLevel > CompeteChannelDataControl.getInstance().getChannelMaxLevel(_loc3_))
               {
                  this.getSubBar(getRootTypeIndex() - 1).setVisible(_loc1_,false);
               }
               else
               {
                  this.getSubBar(getRootTypeIndex() - 1).setVisible(_loc1_,true);
               }
            }
            _loc1_++;
         }
      }
   }
}

