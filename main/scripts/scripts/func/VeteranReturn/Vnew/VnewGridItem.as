package func.VeteranReturn.Vnew
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.VeteranReturn.VeteranReturnSend;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class VnewGridItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcHad:MovieClip;
      
      private var m_gridReward:F_absGrid;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_data:Object;
      
      private var COUNT:Array = [];
      
      private var m_score:int;
      
      public function VnewGridItem(param1:MovieClip, param2:int)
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
         m_gridReward = new F_absGrid(0,m_content["fla_grid"]);
         m_mcRedPoint = m_content["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
         m_gridReward.addEventListener("click",onGetGridReward);
         m_gridReward.content.filters = ColorTool.FILTER_GREY_COLOR;
         var _loc1_:Object = VeteranReturnNewControl.getInstance().getRewardDataById(m_index);
         var _loc2_:Array = CommonUtils.readRewardArrFromXML(_loc1_["ScoreReward"]);
         m_gridReward.addOrUpdateIcon(_loc2_[0]);
         m_score = _loc1_["Score"];
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         m_mcHad.visible = false;
         var _loc1_:Array = VeteranReturnNewControl.getInstance().m_receiveFuLiArr;
         if(VeteranReturnNewControl.getInstance().m_jiDian >= m_score)
         {
            m_gridReward.content.filters = null;
            m_mcRedPoint.visible = true;
            if(_loc1_.length > 0)
            {
               _loc2_ = 0;
               while(_loc2_ < _loc1_.length)
               {
                  if(_loc1_[_loc2_] == m_index)
                  {
                     m_mcRedPoint.visible = false;
                     m_mcHad.visible = true;
                  }
                  _loc2_++;
               }
            }
         }
         else
         {
            m_gridReward.content.filters = ColorTool.FILTER_GREY_COLOR;
            m_mcRedPoint.visible = false;
         }
      }
      
      private function onGetGridReward(param1:MouseEvent) : void
      {
         VeteranReturnSend.requestFuLiReward(m_index);
      }
   }
}

