package ui.vip
{
   import cfg.Global;
   import control.MoneyControl;
   import control.gp.GPControl;
   import data.vip.VipEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class GPQuickPayPanel extends F_window
   {
      
      private var m_cardVec:Vector.<GPCardItem>;
      
      private var m_goldLabel:F_label;
      
      public function GPQuickPayPanel()
      {
         this.m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_GPQuickBuyPanel") as MovieClip;
         super();
         this.hasMask = true;
         this.layer = 9;
         m_cardVec = new Vector.<GPCardItem>(4);
         initName();
      }
      
      public function initName() : void
      {
         var _loc1_:int = 0;
         m_cardVec[0] = new GPCardItem(m_mainView["fla_mcMonthCard"] as MovieClip,1);
         m_cardVec[1] = new GPCardItem(m_mainView["fla_mcSeasonCard"] as MovieClip,2);
         m_cardVec[2] = new GPCardItem(m_mainView["fla_mcHalfyearCard"] as MovieClip,3);
         m_cardVec[3] = new GPCardItem(m_mainView["fla_mcYearCard"] as MovieClip,4);
         m_goldLabel = new F_label(m_mainView["fla_textGold"]);
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_cardVec[_loc1_].setData(GPControl.getInstance().getCardData(_loc1_ + 1));
            _loc1_++;
         }
      }
      
      override public function show() : void
      {
         super.show();
         m_goldLabel.text = MoneyControl.getInstance().gold.toString();
      }
      
      override protected function measure() : void
      {
         measuredWidth = this.m_mainView.width;
         measuredHeight = this.m_mainView.height;
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new VipEvent("CLOSE_QUICK_PAY_PANEL"));
      }
   }
}

