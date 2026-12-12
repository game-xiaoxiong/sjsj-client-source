package func.dragonBoat.typingGame
{
   import cfg.Global;
   import data.GameData;
   import data.ServerList;
   import event.ParameterEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.dragonboat.DragonBoatSend;
   import ui.commonComponent.CommonSubUI;
   import ui.profile.PKClock;
   import utils.ColorTool;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ReportLogUtils;
   import wx.core.UIComponent;
   
   public class DragonBoatMatchPanel extends CommonSubUI
   {
      
      private var m_waitTime:int;
      
      private var m_matchTime:int;
      
      private var m_mcTime:PKClock;
      
      private var m_btnClose:SimpleButton;
      
      public function DragonBoatMatchPanel(param1:DisplayObjectContainer, param2:UIComponent)
      {
         param1 = Global.g_ResourcesManager.getResForDisObj("SJ_Race_MatchPanel") as MovieClip;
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
         DragonBoatSend.requestExitMatch();
      }
      
      public function close(param1:Boolean = true) : void
      {
         m_mcTime.stopCountDown();
         m_btnClose.filters = null;
         m_btnClose.mouseEnabled = true;
         this.visible = false;
         DragonBoatController.instance.matching = false;
         DragonBoatController.instance.clickStartMatch = false;
         createMatchTimeInfo(param1);
      }
      
      public function setMatchTime() : void
      {
         m_matchTime = DateManage.getInstance().getTime().time;
         m_waitTime = 30;
      }
      
      public function createMatchTimeInfo(param1:Boolean) : void
      {
         var _loc4_:int = int(DateManage.getInstance().getTime().time);
         var _loc3_:int = (_loc4_ - m_matchTime) / 1000;
         var _loc5_:String = "fail";
         if(param1)
         {
            _loc5_ = "success";
         }
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "uid":GameData.me.id,
            "userName":GameData.me.name,
            "time":_loc3_ + "秒",
            "date":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "result":_loc5_
         });
         ReportLogUtils.send(_loc2_,"dragonBoatMatch");
      }
      
      public function startMatch() : void
      {
         if(!DragonBoatController.instance.matching)
         {
            DragonBoatController.instance.requestStartMatch();
            DragonBoatController.instance.matching = true;
         }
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
         }
         else if(_loc2_ < m_waitTime - 5)
         {
            m_btnClose.filters = null;
            m_btnClose.mouseEnabled = true;
         }
      }
   }
}

