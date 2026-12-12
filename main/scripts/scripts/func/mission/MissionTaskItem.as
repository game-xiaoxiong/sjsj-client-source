package func.mission
{
   import animation.ITween;
   import control.TweenControl;
   import control.load.ResetBitmap;
   import control.room.RoomControl;
   import data.GameData;
   import data.ServerList;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.button.F_mcButton;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class MissionTaskItem extends EventDispatcher implements ITween
   {
      
      private static const Y_OFFSET:int = 78;
      
      private var m_index:int;
      
      private var m_content:MovieClip;
      
      private var m_mcGetRewardMark:MovieClip;
      
      private var m_mcMissionMark:MovieClip;
      
      private var m_textTaskName:F_label;
      
      private var m_mcCompleteMark:MovieClip;
      
      private var m_mcOneTaskIcon:F_mcButton;
      
      private var m_mcTaskIcon:MovieClip;
      
      private var m_mcTaskIconHolder:MovieClip;
      
      private var m_mcTaskNameBackground:MovieClip;
      
      private var m_showMarkTime:int = 0;
      
      private var m_animationTime:int = 0;
      
      private var m_animationType:int;
      
      private var m_currentTaskId:int;
      
      private var m_origionY:int;
      
      private var m_animationMoveFrom:int;
      
      private var m_btnMore:F_button;
      
      private var m_resetBitmap:ResetBitmap;
      
      private var m_preData:MissionData;
      
      private var _taskIdIsReport:int = 0;
      
      public function MissionTaskItem(param1:int, param2:MovieClip)
      {
         super();
         this.m_index = param1;
         this.m_content = param2;
         m_origionY = this.m_content.y;
         this.initName();
      }
      
      private function initName() : void
      {
         m_mcGetRewardMark = m_content["fla_mcGetRewardMark"] as MovieClip;
         m_mcGetRewardMark.mouseEnabled = false;
         m_mcGetRewardMark.mouseChildren = false;
         m_mcGetRewardMark.stop();
         m_mcMissionMark = m_content["fla_mcNewTaskMark"] as MovieClip;
         m_mcMissionMark.mouseEnabled = false;
         m_mcMissionMark.mouseChildren = false;
         m_mcMissionMark.stop();
         m_mcCompleteMark = m_content["fla_mcCompleteMark"] as MovieClip;
         m_mcCompleteMark.mouseEnabled = false;
         m_mcCompleteMark.mouseChildren = false;
         m_mcOneTaskIcon = new F_mcButton(m_content["fla_mcOneTaskIcon"] as MovieClip);
         m_mcTaskIcon = m_content["fla_mcOneTaskIcon"]["fla_mcTaskIcon"] as MovieClip;
         m_mcTaskIconHolder = m_content["fla_mcOneTaskIcon"]["fla_mcTaskIcon"]["fla_mcTaskIconHolder"] as MovieClip;
         m_resetBitmap = new ResetBitmap();
         m_mcTaskIconHolder.addChild(m_resetBitmap);
         m_resetBitmap.getBitmapDataByStr("Fla_ZhaoYun_Png");
         m_mcTaskNameBackground = m_content["fla_mcOneTaskIcon"]["fla_mcTaskIcon"]["fla_mcTaskNameBackground"];
         m_textTaskName = new F_label(m_content["fla_mcOneTaskIcon"]["fla_mcTaskIcon"]["fla_textTaskName"] as TextField);
         m_btnMore = new F_button(m_content["fla_btnMore"] as SimpleButton);
         m_btnMore.addEventListener("click",onViewMore);
         m_mcOneTaskIcon.addEventListener("click",onMouseClick);
      }
      
      private function onViewMore(param1:MouseEvent) : void
      {
         MissionModule.getInstance().openGradualList();
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:MissionData = MissionModule.getInstance().stateData.getMissionDataByIndex(this.m_index);
         if(_loc2_)
         {
            if(_loc2_.state == 2)
            {
               _loc2_.showCompleteCount = 5000;
            }
            else
            {
               _loc2_.showNewCount = 5000;
            }
         }
         MissionModule.getInstance().showTaskInfoByIndex(this.m_index);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:MissionData = null;
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc2_ = MissionModule.getInstance().stateData.getMissionDataByIndex(this.m_index);
         if(!_loc2_)
         {
            TweenControl.getInstance().removeTween(this);
            return;
         }
         if(!(m_preData && m_preData == _loc2_))
         {
            _loc2_.showNewCount = 0;
            m_preData = _loc2_;
         }
         switch(this.m_animationType)
         {
            case 0:
               TweenControl.getInstance().removeTween(this);
               break;
            case 1:
               _loc4_ = param1 * 0.5;
               _loc3_ = this.m_origionY - _loc2_.preY;
               if(_loc4_ >= Math.abs(_loc3_))
               {
                  this.m_animationType = 0;
                  _loc2_.preY = this.m_origionY;
                  this.m_content.y = _loc2_.preY;
                  this.resetAnimationState();
               }
               else
               {
                  if(_loc3_ > 0)
                  {
                     _loc2_.preY += _loc4_;
                  }
                  else
                  {
                     _loc2_.preY -= _loc4_;
                  }
                  this.m_content.y = _loc2_.preY;
               }
               break;
            case 2:
               _loc2_.showNewCount += param1;
               if(_loc2_.showNewCount >= 5000 && _loc2_.taskId > 60)
               {
                  this.m_mcMissionMark.visible = false;
                  this.m_mcMissionMark.stop();
                  this.resetAnimationState();
               }
               else
               {
                  this.m_mcMissionMark.visible = true;
                  this.m_mcMissionMark.play();
               }
               break;
            case 3:
               _loc2_.showCompleteCount += param1;
               if(_loc2_.showCompleteCount >= 5000)
               {
                  this.m_mcGetRewardMark.visible = false;
                  this.m_mcGetRewardMark.stop();
                  this.resetAnimationState();
                  break;
               }
               this.m_mcGetRewardMark.visible = true;
               this.m_mcGetRewardMark.play();
         }
      }
      
      public function resetData() : void
      {
         var _loc2_:MissionLine = null;
         if(!MissionModule.getInstance().stateData.taskListVisible)
         {
            this.m_content.visible = false;
            return;
         }
         var _loc1_:MissionData = MissionModule.getInstance().stateData.getMissionDataByIndex(this.m_index);
         if(!_loc1_)
         {
            this.m_content.visible = false;
         }
         else
         {
            _loc2_ = DataMissionControl.getInstance().getMissionLine(_loc1_.lineId);
            if(_loc2_ && _loc2_.taskCond[0] == 3)
            {
               m_btnMore.visible = true;
            }
            else
            {
               m_btnMore.visible = false;
            }
            m_resetBitmap.scaleX = 1;
            m_resetBitmap.scaleY = 1;
            if(_loc1_.headPic == "")
            {
               m_resetBitmap.getBitmapDataByStr("Fla_ZhaoYun_Png");
               if(!GameData.g_isClassicMode)
               {
                  m_resetBitmap.scaleX = 0.7;
                  m_resetBitmap.scaleY = 0.7;
               }
            }
            else
            {
               m_resetBitmap.getBitmapDataByStr(_loc1_.headPic);
            }
            this.m_content.visible = true;
            this.resetState(_loc1_);
            this.resetAnimationState(_loc1_);
         }
      }
      
      public function destroy() : void
      {
         TweenControl.getInstance().removeTween(this);
      }
      
      private function resetAnimationState(param1:MissionData = null) : void
      {
         if(!param1)
         {
            param1 = MissionModule.getInstance().stateData.getMissionDataByIndex(this.m_index);
            if(!param1)
            {
               return;
            }
         }
         this.m_mcMissionMark.visible = false;
         this.m_mcMissionMark.stop();
         this.m_mcGetRewardMark.visible = false;
         this.m_mcGetRewardMark.stop();
         this.m_content.y = param1.preY;
         if(param1.preY != this.m_origionY)
         {
            this.m_animationType = 1;
            if(param1.preY == 0)
            {
               param1.preY = this.m_origionY + 78;
            }
            TweenControl.getInstance().addTween(this);
         }
         else if(param1.state == 2)
         {
            if(param1.showCompleteCount < 5000 && param1.taskId > 0)
            {
               if(this.m_animationType != 3)
               {
                  this.m_mcGetRewardMark.visible = true;
                  this.m_mcGetRewardMark.stop();
                  this.m_animationType = 3;
                  TweenControl.getInstance().addTween(this);
               }
            }
            else
            {
               this.m_animationType = 0;
               TweenControl.getInstance().removeTween(this);
            }
         }
         else if(param1.showNewCount < 5000 || param1.taskId <= 60 && checkShowMissionMark())
         {
            if(this.m_animationType != 2)
            {
               this.m_mcMissionMark.visible = true;
               this.m_mcMissionMark.play();
               this.m_animationType = 2;
               TweenControl.getInstance().addTween(this);
            }
         }
         else
         {
            this.m_animationType = 0;
            TweenControl.getInstance().removeTween(this);
         }
      }
      
      private function checkShowMissionMark() : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = true;
         var _loc1_:Boolean = !MissionModule.getInstance().stateData.isInfoPanelOpen;
         if(MissionModule.getInstance().stateData)
         {
            _loc2_ = !MissionModule.getInstance().stateData.isInfoPanelOpen;
         }
         if(RoomControl.getInstance().passRoomList)
         {
            _loc3_ = !RoomControl.getInstance().passRoomList.isPopUp;
         }
         return _loc2_ && _loc3_;
      }
      
      private function resetState(param1:MissionData) : void
      {
         var _loc2_:Array = null;
         this.m_currentTaskId = param1.taskId;
         this.m_textTaskName.text = param1.taskName;
         if(this.m_mcTaskNameBackground)
         {
            this.m_mcTaskNameBackground.width = this.m_textTaskName.textField.textWidth + 20;
         }
         if(param1.state == 2)
         {
            this.m_mcCompleteMark.visible = true;
            if(_taskIdIsReport != param1.taskId)
            {
               if(CommonUtils.getServerDesc() != "")
               {
                  _taskIdIsReport = param1.taskId;
                  _loc2_ = new Array({
                     "lineId":ServerList.lineId,
                     "pid":GameData.me.id.toString(),
                     "name":GameData.me.name,
                     "time":CommonUtils.getTimeDesc(),
                     "oldName":GameData.me.oldName,
                     "server":CommonUtils.getServerDesc(),
                     "taskId":param1.taskId,
                     "taskName":param1.taskName,
                     "createTime":CommonUtils.getChangeTimeFormat(GameData.g_createTime,3)
                  });
                  ReportLogUtils.send(_loc2_,"roleTaskReport");
               }
            }
         }
         else
         {
            this.m_mcCompleteMark.visible = false;
         }
      }
   }
}

