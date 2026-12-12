package ui.mainUI
{
   import cfg.Global;
   import control.CompeteLevelDataControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.PlayerData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.SWFUtils;
   
   public class CompeteLevelIcon
   {
      
      private var m_mcBtnCompeteLevel:MovieClip;
      
      private var m_tip4:F_itemTip;
      
      private var m_competeExpTip:MovieClip;
      
      private var m_textCompeteLevel:F_label;
      
      private var m_textExpNum:F_label;
      
      private var m_textExp:F_label;
      
      private var m_textCreditValue:F_label;
      
      private var m_textPKValue:F_label;
      
      private var m_mcExpBar:MovieClip;
      
      private var m_levelIcon:ResetBitmap;
      
      private var m_playerData:PlayerData;
      
      public function CompeteLevelIcon(param1:MovieClip, param2:PlayerData = null)
      {
         super();
         m_mcBtnCompeteLevel = param1;
         m_mcBtnCompeteLevel.gotoAndStop(1);
         m_tip4 = new F_itemTip(param1);
         if(GameData.g_isClassicMode)
         {
            m_levelIcon = new ResetBitmap();
            SWFUtils.replaceDisplayObject(param1["fla_mcCompeteLevelIconHolder"],m_levelIcon);
         }
         m_competeExpTip = Global.g_ResourcesManager.getResForDisObj("Fla_CompeteExp_Mc") as MovieClip;
         this.m_tip4.pushTipImg(m_competeExpTip);
         m_textCompeteLevel = new F_label(this.m_competeExpTip["fla_textCompeteLevel"] as TextField);
         m_textExpNum = new F_label(this.m_competeExpTip["fla_textExpNum"] as TextField);
         m_mcExpBar = this.m_competeExpTip["fla_mcExpBar"] as MovieClip;
         m_textExp = new F_label(this.m_competeExpTip["fla_textExp"] as TextField);
         m_textPKValue = new F_label(this.m_competeExpTip["fla_textPKKingValue"] as TextField);
         m_textCreditValue = new F_label(this.m_competeExpTip["fla_textCredit"] as TextField);
         this.resetPlayerData(param2);
      }
      
      public function resetPlayerData(param1:PlayerData) : void
      {
         if(!param1)
         {
            this.m_playerData = null;
            m_competeExpTip.x = 5;
            m_competeExpTip.y = 5;
            m_tip4.tipContent = " <p></p><p></p><p></p><p></p><p></p><p></p><p></p><p></p><p></p><p></p><p></p><p></p>";
            m_tip4.tipWidth = 250;
            this.refresh();
            Global.g_LocalEvents.addEventListener("UPDATE_COMPETE_LEVEL",onUpdataCompeteLevel);
            Global.g_LocalEvents.addEventListener("UPDATE_COMPETE_EXP",onUpdataCompeteExp);
         }
         else
         {
            this.m_playerData = param1;
            m_tip4.tipContent = " <p></p><p></p><p></p><p></p><p></p><p></p><p></p><p></p><p></p><p></p><p></p><p></p>";
            m_tip4.tipWidth = 250;
            this.refresh();
            Global.g_LocalEvents.removeEventListener("UPDATE_COMPETE_LEVEL",onUpdataCompeteLevel);
            Global.g_LocalEvents.removeEventListener("UPDATE_COMPETE_EXP",onUpdataCompeteExp);
         }
      }
      
      private function onUpdataCompeteLevel(param1:LocalEvent) : void
      {
         this.refresh();
      }
      
      private function onUpdataCompeteExp(param1:LocalEvent) : void
      {
         this.refresh();
      }
      
      private function refresh() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!this.m_playerData)
         {
            _loc1_ = CompeteLevelDataControl.getInstance().getLevelExp(GameData.me.competeLevel);
            _loc2_ = GameData.me.competeExp * 100 / _loc1_;
            m_textCompeteLevel.text = "竞技等级 LV" + GameData.me.competeLevel;
            m_textPKValue.text = "决斗值 " + GameData.me.pkKingValue;
            m_textCreditValue.text = "信誉分 " + GameData.me.credit + "/100";
            m_textExpNum.text = GameData.me.competeExp.toString() + "/" + _loc1_;
            if(_loc2_ <= 0)
            {
               _loc2_ = 1;
            }
            else if(_loc2_ > 100)
            {
               _loc2_ = 100;
            }
            m_mcExpBar.gotoAndStop(_loc2_);
            if(GameData.g_isClassicMode)
            {
               m_levelIcon.getBitmapDataByStr(CompeteLevelDataControl.getInstance().getLevelIcon(GameData.me.competeLevel));
            }
         }
         else
         {
            m_textCompeteLevel.text = "竞技等级 LV" + this.m_playerData.competeLevel;
            m_textPKValue.text = "决斗值 " + this.m_playerData.pkKingValue;
            m_textCreditValue.text = "信誉分 " + this.m_playerData.credit + "/100";
            m_textExpNum.visible = false;
            m_mcExpBar.visible = false;
            m_textExp.visible = false;
            m_mcExpBar.gotoAndStop(1);
            if(GameData.g_isClassicMode)
            {
               m_levelIcon.getBitmapDataByStr(CompeteLevelDataControl.getInstance().getLevelIcon(this.m_playerData.competeLevel));
            }
         }
      }
   }
}

