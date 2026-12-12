package newFunc.teamHall
{
   import control.room.RoomControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import newFunc.qiHunPass.QiHunPassControl;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class FindTeamListItem
   {
      
      private var m_content:MovieClip;
      
      private var m_txtTeam:F_label;
      
      private var m_mcLock:MovieClip;
      
      private var m_txtLeaderName:F_label;
      
      private var m_txtPassName:F_label;
      
      private var m_btnTeam:SimpleButton;
      
      private var m_mcTeamStatus:MovieClip;
      
      private var m_mcLeaderHead:MovieClip;
      
      private var m_mcMemberHead1:MovieClip;
      
      private var m_mcMemberHead2:MovieClip;
      
      private var m_mcMemberLock1:MovieClip;
      
      private var m_mcMemberLock2:MovieClip;
      
      private var m_model:MovieClip;
      
      private var m_data:TeamRoomData;
      
      private var m_type:int;
      
      private var m_txtTeamPeopleCount:F_label;
      
      public function FindTeamListItem(param1:int, param2:MovieClip, param3:int)
      {
         super();
         m_content = param2;
         m_index = param1;
         m_type = param3;
         initPanel();
         this.m_content.visible = false;
      }
      
      private function initPanel() : void
      {
         m_txtTeam = new F_label(m_content["fla_txtTeam"]);
         m_txtLeaderName = new F_label(m_content["fla_txtTeamName"]);
         m_txtPassName = new F_label(m_content["fla_txtPassDesc"]);
         m_txtPassName.text = "";
         m_mcLock = m_content["fla_mcLock"];
         m_mcLock.visible = false;
         m_mcTeamStatus = m_content["fla_mcTeamStatus"];
         m_mcTeamStatus.gotoAndStop(1);
         m_btnTeam = m_content["fla_btnTeam"] as SimpleButton;
         m_btnTeam.addEventListener("click",onTeamClick);
         m_mcLeaderHead = m_content["fla_mcTeamerHead"];
         m_mcMemberHead1 = m_content["fla_mcTeamHead1"];
         m_mcMemberHead2 = m_content["fla_mcTeamHead2"];
         m_mcMemberHead1.visible = false;
         m_mcMemberHead2.visible = false;
         m_mcMemberLock1 = m_content["fla_mcLock1"];
         m_mcMemberLock2 = m_content["fla_mcLock2"];
         m_mcMemberLock1.visible = false;
         m_mcMemberLock2.visible = false;
         m_txtTeam.visible = m_type == 1;
         m_txtPassName.visible = m_type == 1;
         if(m_type != 1)
         {
            m_txtTeamPeopleCount = new F_label(m_content["fla_txtTeamPeople"]);
            m_txtTeamPeopleCount.text = "1/3";
         }
         if(m_type == 4)
         {
            m_model = m_content["fla_mcModel"];
            m_model.gotoAndStop(1);
            m_model.visible = false;
         }
      }
      
      private function onTeamClick(param1:MouseEvent) : void
      {
         if(RoomControl.getInstance().isInRoom)
         {
            PromptControl.getInstance().autoDestroyText("当前还在队伍房间中");
            return;
         }
         if(this.m_data)
         {
            if(!TeamHallControl.getInstance().chenckPassOpen(this.m_data.passId))
            {
               return;
            }
            if(this.m_data.roomState == 1)
            {
               PromptControl.getInstance().autoDestroyText("该队伍已开始远航");
               return;
            }
            TeamHallControl.getInstance().requestEnterRoom(this.m_data);
         }
      }
      
      public function setData(param1:TeamRoomData) : void
      {
         var _loc3_:AdventureData = null;
         var _loc2_:int = 0;
         this.m_data = param1;
         if(this.m_data)
         {
            this.m_txtLeaderName.text = m_data.leaderName;
            this.m_txtTeam.text = m_data.roomName;
            this.m_mcLeaderHead.gotoAndStop(this.m_data.leaderSex + 1);
            this.m_mcLock.visible = this.m_data.hasPassword;
            _loc3_ = AdventureModel.getInstance().getDataById(this.m_data.passId);
            if(!_loc3_)
            {
               _loc3_ = TeamHallControl.hunterPassList[this.m_data.passId];
            }
            if(_loc3_)
            {
               this.m_txtPassName.text = _loc3_.title + "(Lv." + _loc3_.Level + ")";
            }
            if(m_type == 4 && m_model)
            {
               _loc2_ = QiHunPassControl.getInstance().getModelIndexByAdId(this.m_data.passId);
               m_model.visible = _loc2_ > 0;
               if(_loc2_ > 0)
               {
                  m_model.gotoAndStop(_loc2_);
               }
            }
            this.m_mcMemberHead1.visible = this.m_data.memberList.length > 0;
            this.m_mcMemberHead2.visible = this.m_data.memberList.length > 1;
            if(this.m_data.memberList.length > 0)
            {
               this.m_mcMemberHead1.gotoAndStop(this.m_data.memberList[0] + 1);
            }
            if(this.m_data.memberList.length > 1)
            {
               this.m_mcMemberHead2.gotoAndStop(this.m_data.memberList[1] + 1);
            }
            this.m_mcMemberLock1.visible = this.m_data.lockNum > 0;
            this.m_mcMemberLock2.visible = this.m_data.lockNum > 1;
            m_btnTeam.filters = null;
            if(this.m_data.roomState == 1)
            {
               m_btnTeam.filters = ColorTool.FILTER_GREY_COLOR;
            }
            m_mcTeamStatus.gotoAndStop(this.m_data.roomState + 1);
            if(m_type == 2)
            {
               m_txtTeamPeopleCount.text = int(this.m_data.memberList.length + 1) + "/3";
            }
            this.m_content.visible = true;
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

