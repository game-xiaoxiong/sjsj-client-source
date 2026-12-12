package ui.catchCat
{
   import cfg.Global;
   import control.AchieveControl;
   import control.catchCat.CatchCatData;
   import control.catchCat.CatchCatModule;
   import control.catchCat.CatchCatResControl;
   import control.catchCat.DataCatchCatControl;
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class CatchCatPanel extends UIComponent
   {
      
      private static const TYPE_BIT_MAP:Array = ["","Fla_CatchCatBattle_Png","Fla_CatchCatFind_Png","Fla_CatchCatDragonTower_Png","Fla_CatchCatConquer_Png","Fla_CatchCatAdventure_Png","Fla_CatchCatStory_Png"];
      
      private var m_content:MovieClip;
      
      private var m_catItemVec:Vector.<CatchCatItem>;
      
      private var m_mcQuestion:MovieClip;
      
      private var m_mcQuestionContent:F_label;
      
      private var m_mcResetBitmap:ResetBitmap;
      
      private var m_mcQuestionType:MovieClip;
      
      private var m_mcActivityDiscribe:MovieClip;
      
      private var m_textTaskNum:F_label;
      
      private var m_btnClose:F_button;
      
      private var m_btnAchieve:SimpleButton;
      
      private var m_textMonthDeadLine:F_label;
      
      private var m_liwuVec:Vector.<CatchCatMonthReward>;
      
      private var m_btnSendQuestion:F_button;
      
      public function CatchCatPanel()
      {
         super();
         initName();
         this.hasMask = true;
         this.addChild(m_content);
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_CatchCatPanel_Mc") as MovieClip;
         m_catItemVec = new Vector.<CatchCatItem>();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_catItemVec.push(new CatchCatItem(_loc1_,m_content["fla_mcTouXiangKuang" + (_loc1_ + 1)] as MovieClip));
            _loc1_++;
         }
         m_btnAchieve = m_content["fla_btnAchieve"];
         m_btnAchieve.addEventListener("click",onAchieveClick);
         m_btnAchieve.visible = false;
         m_mcQuestion = m_content["fla_mcQuestion"] as MovieClip;
         m_mcQuestionContent = new F_label(m_content["fla_mcQuestion"]["fla_mcQuestionContent"] as TextField);
         m_mcQuestionType = m_content["fla_mcQuestion"]["fla_mcQuestionType"] as MovieClip;
         m_mcActivityDiscribe = m_content["fla_mcActivityDiscribe"] as MovieClip;
         m_textTaskNum = new F_label(m_content["fla_mcActivityDiscribe"]["fla_textTaskNum"] as TextField);
         m_textMonthDeadLine = new F_label(m_content["fla_mcActivityDiscribe"]["fla_textMonthDeadLine"] as TextField);
         m_btnClose = new F_button(m_content["fla_btnClose"] as SimpleButton);
         this.m_liwuVec = new Vector.<CatchCatMonthReward>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            this.m_liwuVec.push(new CatchCatMonthReward(_loc1_,m_content["fla_mcLiWu" + (_loc1_ + 1)] as MovieClip));
            _loc1_++;
         }
         m_mcResetBitmap = new ResetBitmap();
         this.m_mcQuestionType.addChild(this.m_mcResetBitmap);
         CatchCatResControl.getInstance().pushObjectOnContainer(71,"CatchCatResource_CatchCat_Zhouyu_Weapon",m_content["fla_mcCatchCatLayer"] as MovieClip);
         m_btnSendQuestion = new F_button(m_content["fla_btnSendQuestion"] as SimpleButton);
         m_btnClose.addEventListener("click",onClose);
         m_btnSendQuestion.addEventListener("click",onSendQuestion);
      }
      
      private function onAchieveClick(param1:MouseEvent) : void
      {
         this.hide();
         AchieveControl.getInstance().openPanel();
      }
      
      public function refresh() : void
      {
         var _loc1_:CatchCatData = null;
         var _loc3_:int = 0;
         var _loc2_:int = CatchCatModule.getInstance().currentShowIndex;
         if(_loc2_ == -1)
         {
            this.m_mcQuestion.visible = false;
            this.m_mcActivityDiscribe.visible = true;
         }
         else
         {
            this.m_mcQuestion.visible = true;
            this.m_mcActivityDiscribe.visible = false;
            _loc1_ = CatchCatModule.getInstance().getCatchCatDataByIndex(_loc2_);
            m_mcQuestionContent.text = _loc1_.describe;
            m_mcResetBitmap.getBitmapDataByStr(TYPE_BIT_MAP[_loc1_.type]);
         }
         m_textTaskNum.text = CatchCatModule.getInstance().totalScore.toString();
         m_textMonthDeadLine.text = DataCatchCatControl.getInstance().monthRewardTime;
         _loc3_ = 0;
         while(_loc3_ < 7)
         {
            m_catItemVec[_loc3_].refresh();
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            this.m_liwuVec[_loc3_].refresh();
            _loc3_++;
         }
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         this.hide();
         CatchCatModule.getInstance().reset();
      }
      
      private function onSendQuestion(param1:MouseEvent) : void
      {
         CatchCatModule.getInstance().showSendQuestionPanel();
      }
   }
}

