package newFunc.newPlayerSave2
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import newFunc.bookAppoint.BookAppointPanelControl;
   import newFunc.bookAppoint.BookAppointPanelSend;
   import newFunc.newPlayerSave.NewPlayerSaveControl;
   import newFunc.newPlayerSave.NewPlayerSaveSend;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.CommonUtils;
   import utils.StringUtil;
   
   public class NPSGridItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_type:int;
      
      private var m_mcHad:MovieClip;
      
      private var m_gridReward:F_absGrid;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_data:Object;
      
      private var COUNT:Array = [];
      
      private var m_score:int;
      
      public function NPSGridItem(param1:MovieClip, param2:int, param3:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_type = param3;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:Object = null;
         _loc1_ = null;
         _loc1_ = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         _loc3_ = null;
         var _loc2_:Vector.<PropBaseData> = undefined;
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
         m_gridReward = new F_absGrid(0,m_content["fla_grid"]);
         m_mcRedPoint = m_content["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
         m_gridReward.addEventListener("click",onGetGridReward);
         m_gridReward.content.filters = ColorTool.FILTER_GREY_COLOR;
         if(m_type == 1)
         {
            _loc1_ = NewPlayerSaveControl.getInstance().getRewardCFG4(23 + m_index);
         }
         else if(m_type == 2)
         {
            _loc1_ = NewPlayerSaveControl.getInstance().getRewardCFG5(33 + m_index);
         }
         else if(m_type == 3)
         {
            _loc1_ = BookAppointPanelControl.getInstance().getRewardDataById(1);
         }
         if(m_type == 3)
         {
            _loc3_ = CommonUtils.readRewardArrFromXML(_loc1_["ProR" + m_index]);
            m_gridReward.addOrUpdateIcon(_loc3_[0]);
            _loc4_ = String(_loc1_["ProArr"]).split(",");
            m_score = _loc4_[m_index - 1];
            m_gridReward.content.filters = null;
         }
         else
         {
            _loc3_ = CommonUtils.readRewardArrFromXML(_loc1_["RewardList"]);
            _loc2_ = StringUtil.readRewardVecFromXML(_loc1_["RewardList"]);
            m_gridReward.addOrUpdateIcon(_loc2_[0]);
            m_score = _loc1_["Cond"];
         }
      }
      
      public function update() : void
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         _loc1_ = null;
         _loc2_ = 0;
         _loc1_ = null;
         _loc2_ = 0;
         m_mcHad.visible = false;
         m_mcRedPoint.visible = false;
         if(m_type == 1)
         {
            _loc1_ = NewPlayerSaveControl.getInstance().taoYuanArr;
            if(NewPlayerSaveControl.getInstance().m_lv >= m_score)
            {
               m_gridReward.content.filters = null;
               m_mcRedPoint.visible = true;
               if(_loc1_.length > 0)
               {
                  _loc2_ = 0;
                  while(_loc2_ < _loc1_.length)
                  {
                     if(_loc1_[_loc2_] == m_score)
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
         else if(m_type == 2)
         {
            _loc1_ = NewPlayerSaveControl.getInstance().lotteryArr;
            if(NewPlayerSaveControl.getInstance().m_totalLotteryCount >= m_score)
            {
               m_gridReward.content.filters = null;
               m_mcRedPoint.visible = true;
               if(_loc1_.length > 0)
               {
                  _loc2_ = 0;
                  while(_loc2_ < _loc1_.length)
                  {
                     if(_loc1_[_loc2_] == m_score)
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
         else if(m_type == 3)
         {
            _loc1_ = BookAppointPanelControl.getInstance().m_rewardList;
            if(BookAppointPanelControl.getInstance().m_progress >= m_score)
            {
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
               m_mcRedPoint.visible = false;
            }
         }
      }
      
      private function onGetGridReward(param1:MouseEvent) : void
      {
         if(m_type == 1)
         {
            NewPlayerSaveSend.requestReward(4,m_score);
         }
         else if(m_type == 2)
         {
            NewPlayerSaveSend.requestReward(5,m_score);
         }
         else if(m_type == 3)
         {
            BookAppointPanelSend.requestProgressReward(m_index);
         }
      }
      
      public function refresh(param1:int) : void
      {
         if(m_gridReward)
         {
            m_gridReward.render(param1);
         }
      }
   }
}

