package newFunc.scorpion
{
   import animation.ITween;
   import control.TweenControl;
   import control.skill.HitTestCampManage;
   import func.driveYearBeast.DriveYearBeastControl;
   import func.driveYearBeast.DriveYearBeastSend;
   import func.zhenZhangLiao.ZhenZhangLiaoSend;
   import newFunc.starNightDance.StarNightDanceSend;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   
   public class scorpionControl implements ITween
   {
      
      private static var m_instance:scorpionControl;
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      public var needWait:Boolean = true;
      
      public var m_alert:Boolean = false;
      
      public var m_alert1:Boolean = false;
      
      private var m_panel:scorpionPanel;
      
      public var soulSearchList:Array = [];
      
      private var m_putSoulPanel:scorpionPutSoulPanel;
      
      private var m_commitMaterialPanel:CommitMaterialPanel;
      
      private var m_endurancePanel:EnduranceRacePanel;
      
      public var ShareTurn:int;
      
      public var m_ifClickRacePoint:Boolean = false;
      
      public var m_totalMileage:int = 300000;
      
      private var m_deltaTime:int = 0;
      
      public var taskRedPoints:int = 0;
      
      public var m_helpTeamId:int = -1;
      
      public var teamNameList:Array = ["蝎子莱莱队","陆上狂鲨队","热砂狂舞队","风轮滚滚队"];
      
      public var m_teamId:int = 0;
      
      public var m_originNum:int;
      
      public var m_waterNum:int;
      
      public var m_bakedBunNum:int;
      
      public var m_meatNum:int;
      
      public var m_turns:int = 0;
      
      public var m_state:Boolean = true;
      
      public var teamProgressList:Array = [];
      
      public var m_elementPercentList:Array = [];
      
      public function scorpionControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : scorpionControl
      {
         if(!m_instance)
         {
            m_instance = new scorpionControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new scorpionPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         DriveYearBeastSend.requestAllData();
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.updateData();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function openPutSoulPanel() : void
      {
         if(!m_putSoulPanel)
         {
            m_putSoulPanel = new scorpionPutSoulPanel();
         }
         if(!m_putSoulPanel.isPopUp)
         {
            m_putSoulPanel.show();
         }
         ZhenZhangLiaoSend.requestAllData();
      }
      
      public function updatePutSoulPanel() : void
      {
         if(m_putSoulPanel)
         {
            m_putSoulPanel.refresh();
         }
      }
      
      public function updateLeftTimePanel() : void
      {
         if(m_putSoulPanel)
         {
            m_putSoulPanel.refreshLeftTime();
         }
      }
      
      public function openCommitMaterialPanel(param1:int) : void
      {
         if(!m_commitMaterialPanel)
         {
            m_commitMaterialPanel = new CommitMaterialPanel();
         }
         m_commitMaterialPanel.setData(param1);
         if(!m_commitMaterialPanel.isPopUp)
         {
            m_commitMaterialPanel.show();
         }
         m_commitMaterialPanel.refresh();
      }
      
      public function updateCommitMaterialPanel() : void
      {
         if(m_commitMaterialPanel)
         {
            m_commitMaterialPanel.refresh();
         }
      }
      
      public function closeCommitMaterialPanel() : void
      {
         if(m_commitMaterialPanel)
         {
            m_commitMaterialPanel.hide();
         }
      }
      
      public function openEnduranceRacePanel(param1:int) : void
      {
         if(param1 == 100)
         {
            if(this.m_teamId == -1)
            {
               PromptControl.getInstance().autoDestroyText("你还没有参加拉力赛，不可以助力别人哦~请先前往【疾风飞驰】活动参加拉力赛");
               return;
            }
            if(!m_endurancePanel)
            {
               m_endurancePanel = new EnduranceRacePanel();
            }
            if(!m_endurancePanel.isPopUp)
            {
               m_endurancePanel.show();
            }
            m_endurancePanel.refresh();
            StarNightDanceSend.requestRedLineData();
         }
         else if(this.m_teamId == -1)
         {
            StarNightDanceSend.requestGetReward(param1);
         }
         else
         {
            if(!m_endurancePanel)
            {
               m_endurancePanel = new EnduranceRacePanel();
            }
            if(!m_endurancePanel.isPopUp)
            {
               m_endurancePanel.show();
            }
            m_endurancePanel.refresh();
            StarNightDanceSend.requestRedLineData();
         }
      }
      
      public function updateEnduranceRacePanel() : void
      {
         if(m_endurancePanel)
         {
            m_endurancePanel.refresh();
         }
      }
      
      public function updateEnduranceRaceData() : void
      {
         if(m_endurancePanel)
         {
            m_endurancePanel.updateData();
         }
      }
      
      public function closeEnduranceRacPanel() : void
      {
         if(m_endurancePanel)
         {
            m_endurancePanel.hide();
         }
      }
      
      public function isFinishMileage(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            if(this.teamProgressList[_loc2_][0] == param1)
            {
               if(this.teamProgressList[_loc2_][1] >= m_totalMileage)
               {
                  return true;
               }
            }
            _loc2_++;
         }
         return false;
      }
      
      public function getMileageByTeamId(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            if(this.teamProgressList[_loc2_][0] == param1)
            {
               _loc3_ = int(this.teamProgressList[_loc2_][1]);
            }
            _loc2_++;
         }
         return _loc3_;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Boolean = false;
         m_deltaTime += param1;
         frameCount = frameCount + 1;
         if(!HitTestCampManage.getCompanionMap(1))
         {
            return;
         }
         frameTime += 33;
         if(frameTime >= 1000 || !needWait)
         {
            frameTime = 0;
            if(m_deltaTime >= 1000)
            {
               _loc5_ = DateManage.getInstance().getTime().time / 1000;
               _loc3_ = DriveYearBeastControl.getInstance().m_finishTime;
               _loc4_ = _loc3_ - _loc5_;
               _loc2_ = Boolean(DriveYearBeastControl.getInstance().m_isFinishExplore);
               if(this.m_putSoulPanel && this.m_putSoulPanel.isPopUp)
               {
                  this.m_putSoulPanel.refresh();
                  if(_loc3_ != 0 && _loc4_ < 0 && !_loc2_)
                  {
                     DriveYearBeastSend.requestAllData();
                  }
               }
               m_deltaTime = 0;
            }
         }
      }
      
      public function checkStarTaskStatus(param1:Array) : int
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(param1[2] == 1)
         {
            _loc4_ = 2;
         }
         else
         {
            _loc2_ = DriveYearBeastControl.getInstance().getTaskCFG(param1[0]);
            _loc3_ = int(_loc2_["Progress"]);
            if(param1[1] >= _loc3_)
            {
               _loc4_ = 1;
            }
            else
            {
               _loc4_ = 0;
            }
         }
         return _loc4_;
      }
      
      public function updateRedot() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:Array = DriveYearBeastControl.getInstance().m_taskArr;
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            switch(this.checkStarTaskStatus(_loc3_[_loc2_]) - 1)
            {
               case 0:
                  _loc1_ += 1;
            }
            _loc2_++;
         }
         taskRedPoints = _loc1_;
      }
      
      public function receiveData(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int, param7:Boolean) : void
      {
         m_teamId = param1;
         m_originNum = param2;
         m_waterNum = param3;
         m_bakedBunNum = param4;
         m_meatNum = param5;
         m_turns = param6;
         m_state = param7;
      }
   }
}

