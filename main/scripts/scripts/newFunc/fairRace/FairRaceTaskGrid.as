package newFunc.fairRace
{
   import data.PackRewardConfigData;
   import data.PackRewardConfigDataItem;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class FairRaceTaskGrid extends UIComponent
   {
      
      private var m_view:MovieClip;
      
      private var m_descTxt:F_label;
      
      private var m_scoreTxt:F_label;
      
      private var m_progressTxt:F_label;
      
      private var m_nameTxt:F_label;
      
      private var m_getBtn:SimpleButton;
      
      private var m_mcGet:MovieClip;
      
      private var m_status:int = 2;
      
      private var m_stage:int;
      
      private var m_reward:int = 0;
      
      private var m_get:Boolean;
      
      private var m_packId:int;
      
      private var m_index:int;
      
      private var m_progress:int;
      
      private var m_scoreNum:int;
      
      private var isGet:Boolean;
      
      public function FairRaceTaskGrid(param1:int, param2:MovieClip)
      {
         super();
         m_index = param1;
         m_view = param2;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_descTxt = new F_label(m_view["fla_txtDesc"]);
         m_progressTxt = new F_label(m_view["fla_txtProgress"]);
         m_scoreTxt = new F_label(m_view["fla_txtScore"]);
         m_mcGet = m_view["fla_mcGet"];
         m_mcGet.visible = false;
         m_getBtn = m_view["fla_btnGet"];
         m_getBtn.addEventListener("click",onGetClick);
      }
      
      public function onGetClick(param1:MouseEvent) : void
      {
         if(isGet)
         {
            FairRaceControl.getInstance().requestgetReward(this.m_index);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("还不能领取");
         }
      }
      
      public function setData() : void
      {
         var _loc3_:Object = null;
         var _loc2_:PropBaseData = null;
         var _loc4_:PackRewardConfigDataItem = null;
         var _loc5_:Array = null;
         var _loc6_:Array = null;
         var _loc1_:Array = FairRaceControl.getInstance().taskList[this.m_index - 1];
         if(_loc1_)
         {
            _loc3_ = FairRaceControl.getInstance().taskCFGList[_loc1_[0]];
            m_packId = int(_loc3_.Pack);
            _loc4_ = PackRewardConfigData.getInstance().getItem(m_packId);
            if(_loc4_ && _loc4_.rawList && _loc4_.rawList.length > 0)
            {
               _loc2_ = _loc4_.rawList[0];
            }
            if(!_loc2_)
            {
            }
            m_descTxt.text = _loc3_.Desc;
            m_progress = _loc1_[2];
            m_progressTxt.text = m_progress + "/" + _loc3_.Progress;
            _loc5_ = StringUtil.extractStringToArray(_loc3_.Reward.toString(),";");
            for each(var _loc7_:String in _loc5_)
            {
               _loc6_ = StringUtil.extractStringToIntArray(_loc7_);
               m_scoreNum = _loc6_[1];
            }
            m_scoreTxt.text = m_scoreNum.toString() + "兑换积分";
            if(m_progress < _loc3_.Progress)
            {
               m_getBtn.filters = ColorTool.FILTER_GREY_COLOR;
               isGet = false;
            }
            else
            {
               m_getBtn.filters = [];
               isGet = true;
            }
            m_getBtn.visible = _loc1_[1] == 0;
            m_mcGet.visible = _loc1_[1] == 1;
            this.m_view.visible = true;
         }
         else
         {
            this.m_view.visible = false;
         }
      }
   }
}

