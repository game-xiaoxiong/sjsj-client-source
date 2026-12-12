package func.moonReunion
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
      
      private var m_mcEff:MovieClip;
      
      private var m_grid:F_absGrid;
      
      private var m_mcHad:MovieClip;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_data:Object;
      
      private var rewardIdList:Array;
      
      public function RewardItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcEff = m_content["fla_mcEff"];
         m_mcEff.gotoAndStop(1);
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
         m_mcRedPoint = m_content["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
         m_data = MoonReunionControl.getInstance().getRewardDataById(m_index);
         rewardIdList = CommonUtils.readRewardArrFromXML(m_data["DayReward"]);
         var _loc1_:PropBaseData = rewardIdList[0];
         m_grid.addOrUpdateIcon(_loc1_);
         m_grid.content.filters = ColorTool.FILTER_GREY_COLOR;
         m_content.addEventListener("click",onBtnClick);
      }
      
      private function onBtnClick(param1:MouseEvent) : void
      {
         MoonReunionSend.requestSignReward(m_index);
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = MoonReunionControl.getInstance().m_signCount;
         var _loc3_:Array = MoonReunionControl.getInstance().m_signList;
         if(_loc2_ >= m_index)
         {
            m_mcEff.gotoAndStop(2);
            m_mcHad.visible = false;
            m_mcRedPoint.visible = true;
            if(_loc3_.length > 0)
            {
               _loc1_ = 0;
               while(_loc1_ < _loc3_.length)
               {
                  if(_loc3_[_loc1_] == m_index)
                  {
                     m_mcEff.gotoAndStop(1);
                     m_mcHad.visible = true;
                     m_mcRedPoint.visible = false;
                  }
                  _loc1_++;
               }
            }
            m_grid.content.filters = null;
         }
         else
         {
            m_mcEff.gotoAndStop(1);
            m_mcHad.visible = false;
            m_grid.content.filters = ColorTool.FILTER_GREY_COLOR;
            m_mcRedPoint.visible = false;
         }
      }
   }
}

