package func.anniversary2.history
{
   import control.load.ResetBitmap;
   import data.Adventure.AdventureModel;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.anniversary2.Anniversary2Controller;
   import func.expedTreeman.task.ExpedTreeTaskData;
   import func.mission.MissionModule;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class HistoryTaskGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_iTaskId:int;
      
      private var m_mcStatus:MovieClip;
      
      private var m_txtDay:F_label;
      
      private var m_mcLock:MovieClip;
      
      private var m_mcHead:MovieClip;
      
      private var m_btnPass:SimpleButton;
      
      private var m_avatar:ResetBitmap;
      
      private var m_showData:ExpedTreeTaskData;
      
      public function HistoryTaskGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_mcStatus = m_content["fla_mcStatus"];
         m_mcStatus.gotoAndStop(1);
         m_txtDay = new F_label(m_mcStatus["fla_txtHint"]);
         m_mcLock = m_content["fla_mcLock"];
         m_mcHead = m_content["fla_mcHead"];
         m_mcHead.mouseEnabled = false;
         m_mcHead.mouseChildren = false;
         m_mcLock.mouseEnabled = false;
         m_mcLock.mouseChildren = false;
         m_avatar = new ResetBitmap();
         m_mcHead.addChild(m_avatar);
         m_btnPass = m_content["fla_btnPass"] as SimpleButton;
         this.m_btnPass.addEventListener("click",onPassClick);
      }
      
      private function onPassClick(param1:MouseEvent) : void
      {
         if(!m_showData.shouldShow)
         {
            PromptControl.getInstance().autoDestroyText("未到开启时间");
            return;
         }
         Anniversary2Controller.instance.openTaskPanel(m_showData);
      }
      
      private function onCallBack() : void
      {
         MissionModule.getInstance().showTaskInfo(m_iTaskId);
      }
      
      public function setData() : void
      {
         m_showData = Anniversary2Controller.instance.taskData.getTaskDataByIndex(this.m_index + 1);
         if(m_showData)
         {
            m_avatar.getBitmapDataByStr(m_showData.soulHead);
            if(!m_showData.shouldShow)
            {
               this.m_txtDay.text = m_showData.startMonth + "月" + m_showData.startDay + "日开启";
               this.m_mcLock.visible = true;
               this.m_mcStatus.gotoAndStop(1);
               this.m_btnPass.enabled = false;
               this.m_mcLock.visible = true;
               this.m_mcHead.filters = F_button.FILTER_GREY_COLOR;
            }
            else
            {
               this.m_btnPass.enabled = true;
               this.m_mcLock.visible = false;
               this.m_mcHead.filters = null;
               if(AdventureModel.getInstance().checkAdventureOpenStatus(this.m_showData.passId))
               {
                  this.m_mcStatus.gotoAndStop(3);
               }
               else
               {
                  this.m_mcStatus.gotoAndStop(2);
               }
            }
         }
      }
   }
}

