package func.fairyLand
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.fireWork.FireWorkControl;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.CommonUtils;
   import utils.DateManage;
   
   public class FairyLandItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcState:MovieClip;
      
      private var m_txtTime:TextField;
      
      private var m_mcLock:MovieClip;
      
      private var m_mcEnter:MovieClip;
      
      private var m_mcEnd:MovieClip;
      
      private var m_mcPorgress:MovieClip;
      
      private var m_txtProgress:TextField;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_hadVec:Vector.<MovieClip>;
      
      private var m_redPointVec:Vector.<MovieClip>;
      
      private var m_effVec:Vector.<MovieClip>;
      
      private var m_list:Array;
      
      private var m_data:Object;
      
      private var passId:int;
      
      private var rewardIdList:Array;
      
      private var cnt:int;
      
      private var distanceOpenDay:String;
      
      private var m_lockState:Boolean = true;
      
      public function FairyLandItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_mcState = m_content["fla_mcState"];
         m_mcState.gotoAndStop(1);
         m_mcState.addEventListener("click",onPass);
         m_txtTime = m_content["fla_txtTime"];
         m_txtTime.visible = false;
         m_mcLock = m_content["fla_mcLock"];
         m_mcLock.visible = true;
         m_mcLock.addEventListener("click",onPass);
         m_mcEnter = m_content["fla_mcEnter"];
         m_mcEnter.visible = false;
         m_mcEnter.mouseEnabled = false;
         m_mcEnd = m_content["fla_mcEnd"];
         m_mcEnd.visible = false;
         m_mcPorgress = m_content["fla_mcProgress"];
         m_mcPorgress.visible = false;
         m_txtProgress = m_mcPorgress["fla_txtProgress"];
         m_content.buttonMode = false;
         m_gridVec = new Vector.<F_absGrid>();
         m_hadVec = new Vector.<MovieClip>();
         m_redPointVec = new Vector.<MovieClip>();
         m_effVec = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_gridVec.push(new F_absGrid(0,m_content["fla_grid" + _loc1_]));
            m_gridVec[_loc1_].buttonMode = true;
            m_gridVec[_loc1_].addEventListener("click",onReward);
            m_hadVec.push(m_content["fla_had" + _loc1_]);
            m_hadVec[_loc1_].visible = false;
            m_redPointVec.push(m_content["fla_mcRedPoint" + _loc1_]);
            m_redPointVec[_loc1_].visible = false;
            m_effVec.push(m_content["fla_mcEff" + _loc1_]);
            _loc1_++;
         }
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:String = null;
         _loc3_ = 0;
         _loc1_ = 0;
         _loc4_ = null;
         m_content.filters = null;
         m_data = FairyLandControl.getInstance().getAdventureDataById(m_index);
         passId = int(m_data["AdventureId"]);
         rewardIdList = CommonUtils.readRewardArrFromXML(m_data["Reward"]);
         m_gridVec[0].addOrUpdateIcon(rewardIdList[0]);
         m_gridVec[1].addOrUpdateIcon(rewardIdList[1]);
         m_gridVec[2].addOrUpdateIcon(rewardIdList[2]);
         cnt = int(m_data["Cnt"]);
         m_list = FairyLandControl.getInstance().m_adventureList;
         if(m_list.length == 0)
         {
            return;
         }
         var _loc5_:int = DateManage.getInstance().getTime().time / 1000;
         if(m_list[m_index - 1][0] <= _loc5_ && m_list[m_index - 1][1] > _loc5_)
         {
            m_lockState = false;
         }
         else
         {
            m_lockState = true;
         }
         m_mcLock.visible = m_list[m_index - 1][0] > _loc5_;
         m_mcEnter.visible = !m_lockState && m_list[m_index - 1][2] < cnt;
         m_mcEnd.visible = m_list[m_index - 1][1] <= _loc5_;
         m_mcPorgress.visible = !m_lockState;
         m_txtProgress.text = m_list[m_index - 1][2] + "/" + cnt;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            m_redPointVec[_loc2_].visible = m_list[m_index - 1][3] == 0 && m_list[m_index - 1][2] >= cnt;
            m_hadVec[_loc2_].visible = m_list[m_index - 1][3] == 1;
            _loc2_++;
         }
         m_txtTime.visible = m_list[m_index - 1][1] > _loc5_;
         if(m_list[m_index - 1][0] > _loc5_)
         {
            _loc3_ = m_list[m_index - 1][0] - _loc5_;
            _loc1_ = int(DateManage.getInstance().getDistanceDay(DateManage.getInstance().getTime().getTime(),m_list[m_index - 1][0] * 1000));
            m_mcState.gotoAndStop(1);
            m_txtTime.text = (distanceOpenDay = DateManage.getInstance().getDistanceMinTimeStr1(_loc3_ * 1000)) + "后开启";
            m_content.filters = ColorTool.FILTER_GREY_COLOR;
         }
         if(!m_lockState)
         {
            _loc3_ = m_list[m_index - 1][1] - _loc5_;
            _loc1_ = int(DateManage.getInstance().getDistanceDay(DateManage.getInstance().getTime().getTime(),m_list[m_index - 1][1] * 1000));
            m_mcState.gotoAndStop(2);
            _loc4_ = DateManage.getInstance().getDistanceMinTimeStr1(_loc3_ * 1000);
            m_txtTime.text = _loc4_ + "后结束";
            m_content.buttonMode = true;
         }
         if(m_list[m_index - 1][1] <= _loc5_)
         {
            m_mcState.gotoAndStop(3);
         }
         if(m_list[m_index - 1][3] == 0 && m_list[m_index - 1][2] >= cnt)
         {
            FairyLandControl.getInstance().updateRedPoints(m_index - 1,1);
         }
         if(m_list[m_index - 1][3] == 1)
         {
            FairyLandControl.getInstance().updateRedPoints(m_index - 1,0);
         }
      }
      
      private function onReward(param1:MouseEvent) : void
      {
         FairyLandSend.requestReward(int(m_data["Id"]));
      }
      
      private function onPass(param1:MouseEvent) : void
      {
         var _loc2_:int = DateManage.getInstance().getTime().time / 1000;
         if(!m_lockState)
         {
            AdventureMapContorl.getInstance().openToPass(passId);
            FairyLandControl.getInstance().closePanel();
            FireWorkControl.getInstance().closeEnterPanel();
         }
         else
         {
            if(m_list[m_index - 1][0] > _loc2_)
            {
               PromptControl.getInstance().autoDestroyText("幻境将于" + distanceOpenDay + "后开启");
            }
            if(m_list[m_index - 1][1] <= _loc2_)
            {
               PromptControl.getInstance().autoDestroyText("幻境挑战已结束");
            }
         }
      }
   }
}

