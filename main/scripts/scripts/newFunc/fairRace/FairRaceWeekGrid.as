package newFunc.fairRace
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class FairRaceWeekGrid extends UIComponent
   {
      
      private var m_view:MovieClip;
      
      private var m_descTxt:F_label;
      
      private var m_progressTxt:F_label;
      
      private var m_scoreTxt:F_label;
      
      private var m_jungongTxt:F_label;
      
      private var m_getBtn:SimpleButton;
      
      private var m_mcGet:MovieClip;
      
      private var m_index:int;
      
      private var m_weekProgress:int;
      
      private var m_weekRewardCount:int;
      
      private var m_scoreWeek:int;
      
      private var m_jungong:int;
      
      private var isGet:Boolean;
      
      public function FairRaceWeekGrid(param1:int, param2:MovieClip)
      {
         super();
         m_index = param1;
         m_view = param2;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_descTxt = new F_label(m_view["fla_txtDescWeek"]);
         m_progressTxt = new F_label(m_view["fla_txtProgressWeek"]);
         m_scoreTxt = new F_label(m_view["fla_txtScoreWeek"]);
         m_jungongTxt = new F_label(m_view["fla_txtJunGongWeek"]);
         m_mcGet = m_view["fla_mcGetWeek"] as MovieClip;
         m_mcGet.visible = false;
         m_getBtn = m_view["fla_btnGetWeek"];
         m_getBtn.addEventListener("click",onGetClick);
      }
      
      public function onGetClick(param1:MouseEvent) : void
      {
         if(isGet)
         {
            FairRaceControl.getInstance().requestgetReward(5);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("还不能领取");
         }
      }
      
      public function setData() : void
      {
         var _loc2_:Object = null;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         var _loc3_:Array = null;
         var _loc1_:Array = FairRaceControl.getInstance().taskList[4];
         if(_loc1_)
         {
            _loc2_ = FairRaceControl.getInstance().taskCFGList[_loc1_[0]];
            m_descTxt.text = _loc2_.Desc;
            m_weekProgress = _loc1_[2];
            _loc4_ = StringUtil.extractStringToArray(_loc2_.Reward.toString(),";");
            _loc5_ = StringUtil.extractStringToIntArray(_loc4_[0]);
            m_scoreWeek = _loc5_[1];
            _loc3_ = StringUtil.extractStringToIntArray(_loc4_[1]);
            m_jungong = _loc3_[1];
            if(m_weekProgress < _loc2_.Progress)
            {
               m_getBtn.filters = ColorTool.FILTER_GREY_COLOR;
               isGet = false;
            }
            else
            {
               m_getBtn.filters = [];
               isGet = true;
            }
            m_progressTxt.text = m_weekProgress + "/" + _loc2_.Progress;
            m_scoreTxt.text = m_scoreWeek + "兑换积分";
            m_jungongTxt.text = m_jungong + "军功";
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

