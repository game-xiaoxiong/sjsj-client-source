package func.changcheng
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class RewardItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcState:MovieClip;
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_had:MovieClip;
      
      private var m_mcTime:MovieClip;
      
      private var m_data:Object;
      
      private var m_onlineTime:int;
      
      private var COUNT:String;
      
      private var rewardIdList:Array;
      
      private var m_time:int;
      
      public function RewardItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcState = m_content["fla_mcEff"];
         m_mcState.gotoAndStop(1);
         m_mcTime = m_content["fla_mcTime"];
         m_mcTime.gotoAndStop(m_index);
         m_had = m_content["fla_mcHad1"];
         m_had.visible = false;
         m_grid1 = new F_absGrid(0,m_content["fla_grid1"]);
         m_grid2 = new F_absGrid(0,m_content["fla_grid2"]);
         m_content.addEventListener("click",onBtnAddClick);
         m_content.filters = ColorTool.FILTER_GREY_COLOR;
      }
      
      private function onBtnAddClick(param1:MouseEvent) : void
      {
         ChangChengSend.requestOnlineReward(m_index);
      }
      
      public function update(param1:Object) : void
      {
         var _loc3_:PropBaseData = null;
         var _loc5_:PropBaseData = null;
         var _loc4_:int = 0;
         if(param1 != null)
         {
            m_data = param1;
            this.COUNT = param1["OnlineTime"];
            m_onlineTime = this.COUNT.split(",")[m_index - 1];
            rewardIdList = CommonUtils.readRewardArrFromXML(param1["OnlineReward" + m_index]);
            _loc3_ = rewardIdList[0];
            m_grid1.addOrUpdateIcon(_loc3_);
            m_grid2.visible = false;
            if(rewardIdList.length >= 2)
            {
               _loc5_ = rewardIdList[1];
               m_grid2.addOrUpdateIcon(_loc5_);
               m_grid2.visible = true;
            }
         }
         m_had.visible = false;
         m_mcState.gotoAndStop(1);
         m_content.filters = ColorTool.FILTER_GREY_COLOR;
         if(m_time >= m_onlineTime)
         {
            m_mcState.gotoAndStop(2);
            m_content.filters = null;
         }
         var _loc2_:Array = ChangChengControl.getInstance().m_onlineRewardList;
         if(_loc2_.length > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               if(_loc2_[_loc4_] == m_index)
               {
                  m_had.visible = true;
                  m_mcState.gotoAndStop(1);
               }
               _loc4_++;
            }
         }
      }
      
      public function SetData(param1:int) : void
      {
         m_time = param1;
      }
   }
}

