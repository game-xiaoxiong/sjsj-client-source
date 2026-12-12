package ui.room.PKKing
{
   import data.GameData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.mainUI.CompeteLevelIcon;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class PlayerPKValue extends UIComponent
   {
      
      private var m_view:MovieClip;
      
      private var m_PKLevelIconHodler:CompeteLevelIcon;
      
      private var m_duelTxt:F_label;
      
      private var m_integralTxt:F_label;
      
      private var m_catchUpTxt:F_label;
      
      private var m_catchUpInfoTxt:F_label;
      
      private var m_resultTxt:F_label;
      
      private var m_winTxt:F_label;
      
      private var m_lostTxt:F_label;
      
      private var m_medals:Array;
      
      private var m_isComplete:Boolean;
      
      private var m_closeBtn:F_button;
      
      private var m_mcMaxDuelValOfPreSeason:MovieClip;
      
      private var m_mcMaxDuelValOfThisSeason:MovieClip;
      
      private var m_origionY:Number;
      
      private var m_preSeasonValue:F_label;
      
      private var m_thisSceasonValue:F_label;
      
      public function PlayerPKValue(param1:MovieClip)
      {
         super();
         m_view = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_view.visible = false;
         m_PKLevelIconHodler = new CompeteLevelIcon(m_view["fla_mcIconHolder"]);
         m_duelTxt = new F_label(m_view["fla_txtduel"]);
         m_integralTxt = new F_label(m_view["fla_txtInterger"]);
         m_catchUpTxt = new F_label(m_view["fla_txtBaiFenBi"]);
         m_catchUpInfoTxt = new F_label(m_view["fla_txtCatchUpInfo"]);
         m_resultTxt = new F_label(m_view["fla_txtResult"]);
         m_winTxt = new F_label(m_view["fla_txtWin"]);
         m_lostTxt = new F_label(m_view["fla_txtLost"]);
         m_mcMaxDuelValOfPreSeason = m_view["fla_mcMaxDuelValOfPreSeason"];
         m_mcMaxDuelValOfThisSeason = m_view["fla_mcMaxDuelValOfThisSeason"];
         m_origionY = m_mcMaxDuelValOfThisSeason.y;
         editorTxt(m_duelTxt,false);
         editorTxt(m_integralTxt,false);
         editorTxt(m_catchUpTxt,false);
         editorTxt(m_catchUpInfoTxt,false);
         editorTxt(m_resultTxt,false);
         editorTxt(m_winTxt,false);
         editorTxt(m_lostTxt,false);
         m_medals = [];
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_medals.push(m_view["fla_mcMedal" + _loc1_.toString()]);
            m_medals[_loc1_].visible = false;
            _loc1_++;
         }
         m_closeBtn = new F_button(m_view["fla_btnClose"]);
         m_closeBtn.addEventListener("click",onClosePanel);
         m_preSeasonValue = new F_label(m_mcMaxDuelValOfPreSeason["fla_txtValue"]);
         m_thisSceasonValue = new F_label(m_mcMaxDuelValOfThisSeason["fla_txtValue"]);
         m_isComplete = true;
         updateData();
      }
      
      private function editorTxt(param1:F_label, param2:Boolean) : void
      {
         param1.bold = true;
         param1.text = "";
      }
      
      private function onClosePanel(param1:MouseEvent) : void
      {
         closePanel();
      }
      
      public function openPanel() : void
      {
         m_view.visible = true;
         updateData();
      }
      
      public function updateData() : void
      {
         var _loc2_:int = 0;
         if(!m_isComplete)
         {
            return;
         }
         m_PKLevelIconHodler.resetPlayerData(GameData.me);
         m_duelTxt.text = PKKingData.duelValue.toString();
         m_integralTxt.text = PKKingData.integral.toString();
         var _loc1_:int = 1;
         if(PKKingData.catchUpPers < 10)
         {
            _loc1_ = 1;
            m_catchUpInfoTxt.text = "尽管尚未入门，但是每天完成日常活动，去远航探险，你会成为武林高手的哦！";
         }
         else if(PKKingData.catchUpPers < 50)
         {
            _loc1_ = 2;
            m_catchUpInfoTxt.text = "恭喜你已经入门了，请继续努力，成为武林高手！";
         }
         else if(PKKingData.catchUpPers < 70)
         {
            _loc1_ = 3;
            m_catchUpInfoTxt.text = "恭喜你成为武林新秀！";
         }
         else if(PKKingData.catchUpPers < 90)
         {
            _loc1_ = 4;
            m_catchUpInfoTxt.text = "恭喜你成为武林高手！";
         }
         else
         {
            _loc1_ = 5;
            m_catchUpInfoTxt.text = "恭喜你成为绝顶高手！";
         }
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            m_medals[_loc2_].visible = true;
            _loc2_++;
         }
         m_catchUpTxt.text = PKKingData.catchUpPers + "%";
         if(PKKingData.pre_month_value == 0)
         {
            this.m_mcMaxDuelValOfPreSeason.visible = false;
            this.m_mcMaxDuelValOfThisSeason.y = this.m_origionY - 11;
         }
         else
         {
            this.m_mcMaxDuelValOfPreSeason.visible = true;
            this.m_mcMaxDuelValOfThisSeason.y = this.m_origionY;
            this.m_preSeasonValue.text = PKKingData.pre_month_value.toString();
         }
         this.m_thisSceasonValue.text = PKKingData.max_value.toString();
         m_resultTxt.text = PKKingData.result.toString();
         m_winTxt.text = PKKingData.win.toString();
         m_lostTxt.text = PKKingData.lost.toString();
      }
      
      public function closePanel() : void
      {
         m_view.visible = false;
      }
   }
}

