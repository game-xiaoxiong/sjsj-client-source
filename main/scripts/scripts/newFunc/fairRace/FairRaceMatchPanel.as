package newFunc.fairRace
{
   import cfg.Global;
   import control.room.RoomControl;
   import data.GameData;
   import data.ServerList;
   import event.ParameterEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.BeastRace.BeastRaceControl;
   import func.PKRace.PKRaceControl;
   import net.protocol.pkWheel.Send;
   import ui.commonComponent.CommonSubUI;
   import ui.profile.PKClock;
   import utils.ColorTool;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ReportLogUtils;
   import wx.core.UIComponent;
   
   public class FairRaceMatchPanel extends CommonSubUI
   {
      
      private var m_waitTime:int;
      
      private var m_matchTime:int;
      
      private var m_mcTime:PKClock;
      
      private var m_btnClose:SimpleButton;
      
      public function FairRaceMatchPanel(param1:DisplayObjectContainer, param2:UIComponent)
      {
         param1 = Global.g_ResourcesManager.getResForDisObj("SJ_FairRace_MatchPanel") as MovieClip;
         super(param1,param2,0);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnClose = m_content["fla_btnCancel"] as SimpleButton;
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         var _loc1_:MovieClip = m_content["fla_mcTime"];
         m_mcTime = new PKClock(_loc1_,"SJ_PK_Number_Count");
         m_mcTime.addEventListener("CHANGE_TIME",onClockChangeTime);
         resetAfterLoad();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         close(false);
      }
      
      public function close(param1:Boolean = true) : void
      {
         RoomControl.getInstance().requestStopMatch();
         PKRaceControl.getInstance().matching = false;
         m_mcTime.stopCountDown();
         m_btnClose.filters = null;
         m_btnClose.mouseEnabled = true;
         this.visible = false;
         createMatchTimeInfo(param1);
      }
      
      public function setMatchTime() : void
      {
         m_matchTime = DateManage.getInstance().getTime().time;
         m_waitTime = 30;
         if(PKRaceControl.getInstance().currStage > 2 && PKRaceControl.getInstance().channel == 2)
         {
            m_waitTime = 99;
         }
      }
      
      public function createMatchTimeInfo(param1:Boolean) : void
      {
         var _loc5_:int = int(DateManage.getInstance().getTime().time);
         var _loc4_:int = (_loc5_ - m_matchTime) / 1000;
         var _loc7_:String = BeastRaceControl.getInstance().winRate / 100 + "%";
         var _loc3_:String = BeastRaceControl.getInstance().getBattleSoulDetail();
         var _loc6_:String = "fail";
         if(param1)
         {
            _loc6_ = "success";
         }
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "uid":GameData.me.id,
            "userName":GameData.me.name,
            "time":_loc4_ + "秒",
            "date":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "result":_loc6_,
            "soulDetail":_loc3_,
            "winRate":_loc7_,
            "room":RoomControl.getInstance().stateData.roomType
         });
         ReportLogUtils.send(_loc2_,"beastMatch");
      }
      
      public function startMatch() : void
      {
         RoomControl.getInstance().requestStartMatch();
         BeastRaceControl.getInstance().matching = true;
         m_btnClose.mouseEnabled = false;
         m_btnClose.filters = ColorTool.FILTER_GREY_COLOR;
         m_mcTime.startCountDown(m_waitTime);
      }
      
      private function onClockChangeTime(param1:ParameterEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         if(_loc2_ == 0)
         {
            if(m_waitTime == 30)
            {
               startMatch();
            }
            else
            {
               Send.sendGetMatchPKResult();
               close();
            }
         }
         else if(_loc2_ < m_waitTime - 5)
         {
            m_btnClose.filters = null;
            m_btnClose.mouseEnabled = true;
            if(_loc2_ == 80 || _loc2_ == 60 || _loc2_ == 40 || _loc2_ == 20)
            {
               if(PKRaceControl.getInstance().channel == 2 && (PKRaceControl.getInstance().currStage == 3 || PKRaceControl.getInstance().currStage == 4 || PKRaceControl.getInstance().currStage == 5))
               {
                  RoomControl.getInstance().requestStartMatch();
               }
            }
         }
      }
   }
}

