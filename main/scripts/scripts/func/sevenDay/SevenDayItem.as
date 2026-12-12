package func.sevenDay
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class SevenDayItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_btnReward1:SimpleButton;
      
      private var m_btnReward2:SimpleButton;
      
      private var m_mcHad1:MovieClip;
      
      private var m_mcHad2:MovieClip;
      
      private var m_mcState:MovieClip;
      
      private var m_mcPorgress:MovieClip;
      
      private var m_mcGreyDay:MovieClip;
      
      private var m_mcDay:MovieClip;
      
      private var m_data:Object;
      
      private var rewardIdList1:Array;
      
      private var rewardIdList2:Array;
      
      private var m_commonVec:Vector.<F_absGrid>;
      
      private var m_specialVec:Vector.<F_absGrid>;
      
      public function SevenDayItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBaseData = null;
         var _loc3_:PropBaseData = null;
         m_btnReward1 = m_content["fla_btnGet0"];
         m_btnReward1.filters = ColorTool.FILTER_GREY_COLOR;
         m_btnReward2 = m_content["fla_btnGet1"];
         m_btnReward2.filters = ColorTool.FILTER_GREY_COLOR;
         m_mcHad1 = m_content["fla_mcHad0"];
         m_mcHad1.visible = false;
         m_mcHad2 = m_content["fla_mcHad1"];
         m_mcHad2.visible = false;
         m_mcState = m_content["fla_mcState"];
         m_mcState.gotoAndStop(1);
         m_mcPorgress = m_content["fla_mcProgress"];
         m_mcPorgress.visible = false;
         m_mcGreyDay = m_content["fla_mcGreyDay"];
         m_mcGreyDay.gotoAndStop(m_index);
         m_mcDay = m_content["fla_mcDay"];
         m_mcDay.gotoAndStop(m_index);
         m_mcDay.visible = false;
         m_data = SevenDayControl.getInstance().getRewardDataById(m_index);
         rewardIdList1 = CommonUtils.readRewardArrFromXML(m_data["Reward"]);
         rewardIdList2 = CommonUtils.readRewardArrFromXML(m_data["SeniorReward"]);
         m_commonVec = new Vector.<F_absGrid>();
         m_specialVec = new Vector.<F_absGrid>();
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            m_commonVec.push(new F_absGrid(0,m_content["fla_grid0" + (_loc2_ + 1)]));
            _loc1_ = rewardIdList1[_loc2_];
            m_commonVec[_loc2_].addOrUpdateIcon(_loc1_);
            m_specialVec.push(new F_absGrid(0,m_content["fla_grid1" + (_loc2_ + 1)]));
            _loc3_ = rewardIdList2[_loc2_];
            m_specialVec[_loc2_].addOrUpdateIcon(_loc3_);
            _loc2_++;
         }
         m_btnReward1.addEventListener("click",onGetReward1);
         m_btnReward2.addEventListener("click",onGetReward2);
      }
      
      private function onGetReward1(param1:MouseEvent) : void
      {
         SevenDaySend.requestReward(1,m_index);
      }
      
      private function onGetReward2(param1:MouseEvent) : void
      {
         SevenDaySend.requestReward(2,m_index);
      }
      
      public function update() : void
      {
         if(m_index <= SevenDayControl.getInstance().m_signDay)
         {
            m_mcState.gotoAndStop(2);
            m_mcPorgress.visible = true;
            m_mcGreyDay.visible = false;
            m_mcDay.visible = true;
            m_btnReward1.filters = null;
            if(SevenDayControl.getInstance().m_isUnLock)
            {
               m_btnReward2.filters = null;
            }
            else
            {
               m_btnReward2.filters = ColorTool.FILTER_GREY_COLOR;
            }
         }
         else
         {
            m_mcState.gotoAndStop(1);
            m_mcPorgress.visible = false;
            m_mcGreyDay.visible = true;
            m_mcDay.visible = false;
            m_btnReward1.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnReward2.filters = ColorTool.FILTER_GREY_COLOR;
         }
         m_mcHad1.visible = false;
         m_mcHad2.visible = false;
         m_btnReward1.visible = false;
         m_btnReward2.visible = false;
         var _loc1_:Array = SevenDayControl.getInstance().m_lisy;
         if(_loc1_ != null)
         {
            m_mcHad1.visible = _loc1_[m_index - 1][0];
            m_mcHad2.visible = _loc1_[m_index - 1][1];
            m_btnReward1.visible = !_loc1_[m_index - 1][0];
            m_btnReward2.visible = !_loc1_[m_index - 1][1];
         }
      }
   }
}

