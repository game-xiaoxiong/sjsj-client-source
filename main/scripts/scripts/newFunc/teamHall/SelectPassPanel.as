package newFunc.teamHall
{
   import control.room.RoomControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.sportGameThird.data.SportGameActivityConfigData;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import utils.HashMap;
   import wx.collections.ArrayCollection;
   
   public class SelectPassPanel extends CommonWindow
   {
      
      private var m_btnSelect:SimpleButton;
      
      private var m_selectPassDataProvider:ArrayCollection = new ArrayCollection();
      
      private var m_passListPanel:SelectPassListPanel;
      
      private var m_vecChannelBtn:Vector.<F_button>;
      
      private var m_channel:int = 0;
      
      public var action:int = 1;
      
      public function SelectPassPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.x = 160;
         m_mainView.y = 30;
         m_btnSelect = m_mainView["fla_btnSelect"] as SimpleButton;
         m_btnSelect.addEventListener("click",onSelectClickHandler);
         this.initPassList();
         m_vecChannelBtn = new Vector.<F_button>();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_vecChannelBtn.push(new F_button(m_mainView["fla_btnChannel" + _loc1_]));
            m_vecChannelBtn[_loc1_].index = _loc1_;
            m_vecChannelBtn[_loc1_].addEventListener("click",OnBtnChannelClicked);
            _loc1_++;
         }
         switchChannel(this.m_channel);
      }
      
      private function OnBtnChannelClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         if(this.m_channel != _loc2_.index)
         {
            switchChannel(_loc2_.index);
         }
      }
      
      public function switchChannel(param1:int) : void
      {
         for each(var _loc2_:F_button in m_vecChannelBtn)
         {
            _loc2_.selected = false;
         }
         if(this.m_channel != param1)
         {
            this.m_channel = param1;
         }
         m_vecChannelBtn[this.m_channel].selected = true;
         this.refreshView();
      }
      
      public function refreshView() : void
      {
         var _loc1_:Array = null;
         var _loc4_:Array = null;
         var _loc2_:AdventureData = null;
         var _loc6_:HashMap = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         if(this.m_mainView)
         {
            _loc1_ = AdventureModel.getInstance().getTeamListByType(this.m_channel);
            _loc4_ = [];
            _loc6_ = SportGameActivityConfigData.getInstance().m_notAdventureIdMap;
            _loc5_ = 0;
            while(_loc5_ < _loc1_.length)
            {
               _loc2_ = _loc1_[_loc5_];
               _loc3_ = int(_loc6_.getValue(_loc2_.passId));
               if(AdventureMapContorl.getInstance().checkActivityDateOpen(_loc2_.passId,_loc2_.dateList) && _loc3_ != 1)
               {
                  _loc4_.push(_loc2_);
               }
               _loc5_++;
            }
            TeamHallControl.getInstance().selectPassList = _loc4_;
            TeamHallControl.getInstance().clickPassId = 0;
            this.updatePassList(_loc4_);
         }
      }
      
      private function onSelectClickHandler(param1:MouseEvent) : void
      {
         switch(this.action - 1)
         {
            case 0:
               TeamHallControl.getInstance().cacheSelectPassId = TeamHallControl.getInstance().clickPassId;
               TeamHallControl.getInstance().teamType = this.m_channel;
               TeamHallControl.getInstance().requestTeamList();
               this.hide();
               break;
            case 1:
               if(TeamHallControl.getInstance().clickPassId == 0)
               {
                  PromptControl.getInstance().autoDestroyText("当前没有选择副本");
                  return;
               }
               if(TeamHallControl.getInstance().getChannel() == 0)
               {
                  TeamHallControl.getInstance().cacheSelectPassId = TeamHallControl.getInstance().clickPassId;
               }
               else
               {
                  TeamHallControl.getInstance().selectedPassId = TeamHallControl.getInstance().clickPassId;
               }
               if(RoomControl.getInstance().isInRoom)
               {
                  if(!RoomControl.getInstance().checkCanEnter(TeamHallControl.getInstance().clickPassId))
                  {
                     return;
                  }
                  TeamHallSend.requestChangeRoom(TeamHallControl.getInstance().selectedPassId);
                  break;
               }
               TeamHallControl.getInstance().requestCreateRoom();
         }
      }
      
      public function updatePassList(param1:Array) : void
      {
         var _loc2_:int = 0;
         m_selectPassDataProvider.removeAllItem();
         var _loc3_:int = 0;
         if(param1.length % 3 == 0)
         {
            _loc3_ = param1.length / 3;
         }
         else
         {
            _loc3_ = param1.length / 3 + 1;
         }
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            m_selectPassDataProvider.addItem(_loc2_);
            _loc2_++;
         }
         m_passListPanel.dataProvider = m_selectPassDataProvider;
      }
      
      private function initPassList() : void
      {
         m_passListPanel = new SelectPassListPanel(m_mainView["fla_mcPassList"]["fla_mcOutputLayer"],m_mainView["fla_mcPassList"]["fla_mcScroll"]);
         m_passListPanel.itemRenderer = new SelectPassRender();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TeamHall";
         mainViewClass = "SelectPass_Main_MC";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         this.m_channel = 0;
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         switchChannel(this.m_channel);
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
      }
   }
}

