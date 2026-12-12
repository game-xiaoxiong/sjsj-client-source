package func.fireWork
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class GridItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcHad:MovieClip;
      
      private var m_mcState:MovieClip;
      
      private var m_gridReward:F_absGrid;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_data:Object;
      
      private var m_needPeopleNum:int;
      
      public function GridItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
         m_mcState = m_content["fla_mcGridState"];
         m_mcState.gotoAndStop(1);
         m_gridReward = new F_absGrid(0,m_content["fla_grid"]);
         m_data = FireWorkControl.getInstance().getRewardDataById(m_index);
         var _loc1_:Array = [];
         _loc1_ = CommonUtils.readRewardArrFromXML(m_data["Reward"]);
         var _loc2_:PropBaseData = _loc1_[0];
         m_gridReward.addOrUpdateIcon(_loc2_);
         m_mcRedPoint = m_content["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
         m_content.addEventListener("click",onGetGridReward);
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Array = FireWorkControl.getInstance().m_proRewardList;
         var _loc2_:int = FireWorkControl.getInstance().m_allProgress;
         m_needPeopleNum = int(m_data["Value"]);
         if(_loc2_ >= m_needPeopleNum)
         {
            m_mcState.gotoAndStop(2);
            m_mcRedPoint.visible = true;
            m_gridReward.content.filters = null;
            if(_loc1_.length > 0)
            {
               _loc3_ = 0;
               while(_loc3_ < _loc1_.length)
               {
                  if(_loc1_[_loc3_] == int(m_data["Id"]))
                  {
                     m_mcHad.visible = true;
                     m_mcState.gotoAndStop(1);
                     m_mcRedPoint.visible = false;
                  }
                  _loc3_++;
               }
            }
         }
         else
         {
            m_mcState.gotoAndStop(1);
            m_mcRedPoint.visible = false;
            m_gridReward.content.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      private function onGetGridReward(param1:MouseEvent) : void
      {
         FireWorkSend.requestProgressReward(int(m_data["Id"]));
      }
   }
}

