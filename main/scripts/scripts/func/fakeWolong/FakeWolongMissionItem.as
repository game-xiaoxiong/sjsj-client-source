package func.fakeWolong
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.mission.DataMissionControl;
   import func.mission.MissionData;
   import func.mission.MissionLine;
   import func.mission.MissionModule;
   import uiComponent.tip.F_itemTip;
   
   public class FakeWolongMissionItem
   {
      
      private var m_itemTip:F_itemTip;
      
      private var m_content:MovieClip;
      
      private var m_data:MissionData;
      
      private var m_state:int;
      
      public function FakeWolongMissionItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_itemTip = new F_itemTip(m_content);
         m_content.mouseEnabled = true;
         m_content.mouseChildren = false;
         m_content.addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(m_data && m_state != 4)
         {
            MissionModule.getInstance().showTaskInfo(m_data.taskId);
         }
      }
      
      public function update(param1:MissionData) : int
      {
         var _loc5_:int = 0;
         var _loc3_:MissionLine = null;
         var _loc2_:MissionData = null;
         m_data = param1;
         var _loc4_:int = 1;
         if(!param1)
         {
            m_content.visible = false;
         }
         else
         {
            m_content.visible = true;
            if(param1.state == 0)
            {
               _loc5_ = param1.lineId;
               _loc3_ = DataMissionControl.getInstance().getMissionLine(_loc5_);
               if(_loc3_ && _loc3_.isFinished)
               {
                  _loc4_ = 4;
                  m_itemTip.tipContent = param1.taskName + "收集完成";
               }
               else
               {
                  _loc2_ = DataMissionControl.getInstance().getMissionData(520);
                  m_itemTip.tipContent = "完成“" + _loc2_.taskName + "”任务后可开始收集";
               }
            }
            else if(param1.state == 1)
            {
               _loc4_ = 2;
               m_itemTip.tipContent = param1.describe;
            }
            else if(param1.state == 2)
            {
               _loc4_ = 3;
               m_itemTip.tipContent = "点击领取奖励";
            }
         }
         m_content.gotoAndStop(_loc4_);
         m_state = _loc4_;
         if(m_state == 4)
         {
            this.m_content.buttonMode = false;
         }
         else
         {
            this.m_content.buttonMode = true;
         }
         return _loc4_;
      }
   }
}

