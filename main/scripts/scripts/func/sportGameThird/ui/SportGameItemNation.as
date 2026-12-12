package func.sportGameThird.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportNationData;
   import func.sportGameThird.data.SportSubNationData;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class SportGameItemNation extends CommonSubUI
   {
      
      private var m_mcNation:MovieClip;
      
      private var m_txtTodayScore:F_label;
      
      private var m_txtTotalScore:F_label;
      
      public function SportGameItemNation(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcNation = m_content["fla_mcNation"];
         m_txtTodayScore = new F_label(m_content["fla_txtTodayScore"]);
         m_txtTotalScore = new F_label(m_content["fla_txtTotalScore"]);
         m_txtTodayScore.bold = true;
         m_txtTotalScore.bold = true;
         m_txtTodayScore.text = "";
         m_txtTotalScore.text = "";
         m_mcNation.gotoAndStop(1);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         var _loc1_:SportNationData = SportGameThirdControl.getInstance().dataNation;
         var _loc2_:SportSubNationData = _loc1_.firstStepNationVec[m_uiIndex];
         if(_loc2_)
         {
            m_mcNation.gotoAndStop(_loc2_.nationId);
            m_txtTodayScore.text = _loc2_.todayScore.toString();
            m_txtTotalScore.text = _loc2_.totalScore.toString();
         }
      }
   }
}

