package ui.vip
{
   import cfg.Global;
   import control.MoneyControl;
   import control.gp.GPControl;
   import data.vip.VipEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class GPQuickLevelUpPanel extends F_window
   {
      
      private var m_mcRecommentType:MovieClip;
      
      private var m_textNowLevel:F_label;
      
      private var m_textCurGPInfo:F_label;
      
      private var m_textBuyInfo:F_label;
      
      private var m_textBuyInfo2:F_label;
      
      private var m_textNextLevel:F_label;
      
      private var m_goldLabel:F_label;
      
      private var m_cardVec:Vector.<GPCardItem>;
      
      public function GPQuickLevelUpPanel()
      {
         this.m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_GPQuickLevelUp") as MovieClip;
         super();
         this.hasMask = true;
         this.layer = 9;
         initName();
      }
      
      public function initName() : void
      {
         var _loc1_:int = 0;
         m_cardVec = new Vector.<GPCardItem>(4);
         m_cardVec[0] = new GPCardItem(m_mainView["fla_mcMonthCard"] as MovieClip,1);
         m_cardVec[1] = new GPCardItem(m_mainView["fla_mcSeasonCard"] as MovieClip,2);
         m_cardVec[2] = new GPCardItem(m_mainView["fla_mcHalfyearCard"] as MovieClip,3);
         m_cardVec[3] = new GPCardItem(m_mainView["fla_mcYearCard"] as MovieClip,4);
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_cardVec[_loc1_].setData(GPControl.getInstance().getCardData(_loc1_ + 1));
            _loc1_++;
         }
         m_mcRecommentType = m_mainView["fla_mcRecommentType"] as MovieClip;
         m_textNowLevel = new F_label(m_mainView["fla_textNowLevel"] as TextField);
         m_textCurGPInfo = new F_label(m_mainView["fla_textCurGPInfo"] as TextField);
         m_textBuyInfo = new F_label(m_mainView["fla_textBuyInfo"] as TextField);
         m_textBuyInfo2 = new F_label(m_mainView["fla_textBuyInfo2"] as TextField);
         m_textNextLevel = new F_label(m_mainView["fla_textNextLevel"] as TextField);
         m_goldLabel = new F_label(m_mainView["fla_textGold"] as TextField);
      }
      
      public function reset() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:int = GPControl.getInstance().myGPData.vipLevel;
         var _loc8_:int = 10;
         if(GPControl.getInstance().myGPData.hasYearCard)
         {
            _loc8_ = 15;
         }
         if(_loc6_ == 12)
         {
            m_textNowLevel.text = "GP" + _loc6_;
            m_textCurGPInfo.text = "购买GP卡可延长GP有效期，持续享受GP特权";
            m_textCurGPInfo.y = 90;
            m_mcRecommentType.gotoAndStop(1);
            m_mcRecommentType.visible = false;
            m_textBuyInfo.visible = false;
            m_textBuyInfo2.visible = false;
            m_textNextLevel.visible = false;
         }
         else
         {
            m_textCurGPInfo.y = 76;
            m_mcRecommentType.visible = true;
            m_textBuyInfo.visible = true;
            m_textBuyInfo2.visible = false;
            m_textNextLevel.visible = true;
            _loc2_ = GPControl.getInstance().getGPLevelData(_loc6_ + 1).power - GPControl.getInstance().myGPData.vipPower;
            _loc1_ = (_loc2_ - 1) / _loc8_ + 1;
            m_textNowLevel.text = "GP" + _loc6_;
            m_textCurGPInfo.text = "到下一级所需电能:" + _loc2_.toString() + "\n下次升级所需时间:" + _loc1_.toString() + "天";
            _loc4_ = 1;
            while(_loc4_ < 5)
            {
               if(GPControl.getInstance().getCardData(_loc4_).power > _loc2_)
               {
                  _loc3_ = int(GPControl.getInstance().getCardData(_loc4_).power);
                  m_mcRecommentType.gotoAndStop(_loc4_);
                  break;
               }
               _loc4_++;
            }
            if(_loc4_ >= 5)
            {
               m_mcRecommentType.gotoAndStop(4);
            }
            _loc5_ = GPControl.getInstance().myGPData.vipPower + _loc3_;
            m_textNextLevel.text = "下一级:GP" + (GPControl.getInstance().myGPData.vipLevel + 1);
         }
         _loc7_ = 0;
         while(_loc7_ < 4)
         {
            m_cardVec[_loc7_].setData(GPControl.getInstance().getCardData(_loc7_ + 1));
            _loc7_++;
         }
      }
      
      override public function show() : void
      {
         super.show();
         m_goldLabel.text = MoneyControl.getInstance().gold.toString();
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new VipEvent("CLOSE_QUICK_LEVEL_UP_PANEL"));
      }
      
      override protected function measure() : void
      {
         measuredWidth = this.m_mainView.width;
         measuredHeight = this.m_mainView.height;
      }
   }
}

