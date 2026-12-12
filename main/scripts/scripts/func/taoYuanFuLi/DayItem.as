package func.taoYuanFuLi
{
   import control.prompt.PromptWindowControl;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class DayItem
   {
      
      private var m_index:int;
      
      private var m_content:MovieClip;
      
      private var m_grid:F_absGrid;
      
      private var m_mcDay:MovieClip;
      
      private var m_mcHad:MovieClip;
      
      private var m_mcBuQian:MovieClip;
      
      private var m_mcBg:MovieClip;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_time:int;
      
      private var m_data:Object;
      
      public function DayItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_mcDay = m_content["fla_mcDay"];
         m_mcDay.gotoAndStop(m_index);
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
         m_mcBuQian = m_content["fla_mcBuQian"];
         m_mcBuQian.visible = false;
         m_mcBg = m_content["fla_mcBg"];
         m_mcBg.gotoAndStop(1);
         m_mcRedPoint = m_content["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
         m_content.addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         if(TaoYuanFuLiControl.getInstance().m_isRetro && m_index == TaoYuanFuLiControl.getInstance().m_dayIndex + 1)
         {
            _loc2_ = new PromptMsgCanCallBack("需要花费98元宝进行补签，确认进行吗？","提示",2,requestRetro);
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else if(TaoYuanFuLiControl.getInstance().m_isRetro && m_index > TaoYuanFuLiControl.getInstance().m_dayIndex + 1 && TaoYuanFuLiControl.getInstance().m_dayIndex + TaoYuanFuLiControl.getInstance().m_isRetro >= m_index)
         {
            PromptControl.getInstance().autoDestroyText("需完成前一天签到才能补签");
         }
         else
         {
            TaoYuanFuLiSend.requestDayReward(m_index);
         }
      }
      
      private function requestRetro() : void
      {
         TaoYuanFuLiSend.requestRetro();
      }
      
      public function SetData(param1:int) : void
      {
         m_time = param1;
      }
      
      public function update() : void
      {
         var _loc1_:Array = null;
         var _loc3_:PropBaseData = null;
         var _loc4_:int = 0;
         m_data = TaoYuanFuLiControl.getInstance().getDayReward(m_index);
         if(m_data != null)
         {
            _loc1_ = [];
            _loc1_ = CommonUtils.readRewardArrFromXML(m_data["Reward"]);
            _loc3_ = _loc1_[0];
            m_grid.addOrUpdateIcon(_loc3_);
         }
         if(TaoYuanFuLiControl.getInstance().m_dayIndex == m_index)
         {
            m_mcBg.gotoAndStop(2);
         }
         else
         {
            m_mcBg.gotoAndStop(1);
         }
         if(TaoYuanFuLiControl.getInstance().m_dayIndex >= m_index)
         {
            m_grid.content.filters = null;
            m_mcRedPoint.visible = true;
            if(TaoYuanFuLiControl.getInstance().m_dayIndex != m_index)
            {
               if(TaoYuanFuLiControl.getInstance().m_dayIndex > m_index)
               {
                  m_mcRedPoint.visible = true;
               }
            }
         }
         else
         {
            m_grid.content.filters = ColorTool.FILTER_GREY_COLOR;
            m_mcRedPoint.visible = false;
         }
         m_mcHad.visible = false;
         var _loc6_:Array = TaoYuanFuLiControl.getInstance().m_dayArray;
         if(_loc6_ != null)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc6_.length)
            {
               if(_loc6_[_loc4_] == m_index)
               {
                  m_mcHad.visible = true;
                  m_mcRedPoint.visible = false;
               }
               _loc4_++;
            }
         }
         m_mcBuQian.visible = false;
         var _loc2_:int = TaoYuanFuLiControl.getInstance().m_isRetro;
         var _loc5_:int = TaoYuanFuLiControl.getInstance().m_dayIndex;
         if(_loc2_ > 0 && m_index - _loc5_ > 0 && _loc5_ + _loc2_ >= m_index)
         {
            m_grid.content.filters = null;
            m_mcBuQian.visible = true;
         }
      }
   }
}

