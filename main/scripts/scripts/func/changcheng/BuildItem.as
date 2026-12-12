package func.changcheng
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class BuildItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcState:MovieClip;
      
      private var m_mcHad:MovieClip;
      
      private var m_txtProgress:TextField;
      
      private var m_data:Object;
      
      private var m_gridIcon:F_absGrid;
      
      private var m_pro:int;
      
      private var rewardIdList:Array;
      
      public function BuildItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcState = m_content["fla_mcState"];
         m_mcState.gotoAndStop(1);
         m_mcState.filters = ColorTool.FILTER_GREY_COLOR;
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
         m_txtProgress = m_content["fla_textScore"];
         m_txtProgress.text = "0";
         m_gridIcon = new F_absGrid(0,m_content["fla_grid"]);
         m_content.addEventListener("click",onBtnAddClick);
      }
      
      private function onBtnAddClick(param1:MouseEvent) : void
      {
         ChangChengSend.requestProgressReward(m_index);
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Object = ChangChengControl.getInstance().getRewardDataById(m_index);
         if(_loc1_ != null)
         {
            m_data = _loc1_;
            m_pro = int(_loc1_["Value"]);
            m_txtProgress.text = m_pro;
            rewardIdList = CommonUtils.readRewardArrFromXML(m_data["Reward"]);
            m_gridIcon.addOrUpdateIcon(rewardIdList[0]);
         }
         var _loc2_:Array = ChangChengControl.getInstance().m_proRewardList;
         m_mcHad.visible = false;
         if(ChangChengControl.getInstance().m_progress >= m_pro)
         {
            m_mcState.filters = null;
            m_mcState.gotoAndStop(2);
            if(_loc2_.length > 0)
            {
               _loc3_ = 0;
               while(_loc3_ < _loc2_.length)
               {
                  if(_loc2_[_loc3_] == m_index)
                  {
                     m_mcState.gotoAndStop(1);
                     m_mcHad.visible = true;
                  }
                  _loc3_++;
               }
            }
         }
         else
         {
            m_mcState.filters = ColorTool.FILTER_GREY_COLOR;
            m_mcState.gotoAndStop(1);
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         if(rewardIdList == null)
         {
            return;
         }
         ChangChengControl.getInstance().updateDetailTips(m_index,true,rewardIdList[0]);
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         if(rewardIdList == null)
         {
            return;
         }
         ChangChengControl.getInstance().updateDetailTips(1,false,rewardIdList[0]);
      }
   }
}

