package func.yunTai
{
   import control.prompt.PromptWindowControl;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.StringUtil;
   
   public class YunTaiRewardGirdItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_type:int;
      
      private var m_gridReward:F_absGrid;
      
      private var m_state:int;
      
      public function YunTaiRewardGirdItem(param1:MovieClip, param2:int, param3:int)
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
         var _loc2_:Vector.<PropBaseData> = undefined;
         _loc1_ = null;
         _loc2_ = undefined;
         m_gridReward = new F_absGrid(0,m_content["fla_grid"]);
         m_gridReward.content.buttonMode = true;
         m_content.gotoAndStop(1);
         m_content.addEventListener("click",onClick);
         if(m_type == 1)
         {
            _loc1_ = YunTaiControl.getInstance().getSortShowReward(m_index);
            _loc2_ = StringUtil.readRewardVecFromXML(_loc1_["RewardList"]);
            m_gridReward.addOrUpdateIcon(_loc2_[0]);
         }
         if(m_type == 3)
         {
            _loc1_ = YunTaiControl.getInstance().getAllReward(m_index);
            _loc2_ = StringUtil.readRewardVecFromXML(_loc1_["RewardList"]);
            m_gridReward.addOrUpdateIcon(_loc2_[0]);
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _data:Object;
         var _propVec:Vector.<PropBaseData>;
         var _prompt:PromptMsgCanCallBack;
         var doLevelUp:*;
         var evt:MouseEvent = param1;
         if(m_type == 3)
         {
            if(m_state)
            {
               PromptControl.getInstance().autoDestroyText("该名将已完成征召");
               return;
            }
            _data = YunTaiControl.getInstance().getAllReward(m_index);
            if(_data != null)
            {
               doLevelUp = function():void
               {
                  YunTaiSend.requestSelectSoulIndex(m_index);
               };
               if(m_index == YunTaiControl.getInstance().m_selectId)
               {
                  return;
               }
               _propVec = StringUtil.readRewardVecFromXML(_data["RewardList"]);
               _prompt = new PromptMsgCanCallBack("是否确认选择<font color=\'#FF0000\'>" + _propVec[0].name + "</font>作为征召目标？","系统提示",4);
               _prompt.yesLabel = "确定";
               _prompt.noLabel = "取消";
               _prompt.yesCallBack = doLevelUp;
               PromptWindowControl.getInstance().prompt(_prompt);
            }
         }
      }
      
      public function setFrameState(param1:int) : void
      {
         m_content.gotoAndStop(param1);
      }
      
      public function update() : void
      {
         var _loc1_:Object = null;
         var _loc2_:Vector.<PropBaseData> = undefined;
         var _loc5_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:int = YunTaiControl.getInstance().m_selectId;
         m_state = 0;
         m_content.filters = null;
         if(m_type == 2)
         {
            _loc1_ = YunTaiControl.getInstance().getAllReward(_loc4_);
            if(_loc1_ != null)
            {
               _loc2_ = StringUtil.readRewardVecFromXML(_loc1_["RewardList"]);
               m_gridReward.addOrUpdateIcon(_loc2_[0]);
            }
            if(_loc4_ == 0)
            {
               m_gridReward.removeIcon();
               this.m_content.filters = ColorTool.FILTER_GREY_COLOR;
            }
         }
         if(m_type == 3)
         {
            if(_loc4_ == m_index)
            {
               m_content.gotoAndStop(2);
            }
            _loc5_ = YunTaiControl.getInstance().m_lotteryRewardList;
            if(_loc5_)
            {
               _loc3_ = 0;
               while(_loc3_ < _loc5_.length)
               {
                  if(_loc5_[_loc3_] == m_index)
                  {
                     m_state = 1;
                     m_content.filters = ColorTool.FILTER_GREY_COLOR;
                  }
                  _loc3_++;
               }
            }
         }
      }
   }
}

