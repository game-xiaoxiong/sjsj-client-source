package func.horoscope
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   
   public class HoroscopeGetPanel extends CommonWindow
   {
      
      private var m_btnGet:F_button;
      
      private var m_btnBuy:F_button;
      
      private var m_txtDay:TextField;
      
      private var m_txtHadCount:TextField;
      
      private var LOGINLIST:Array = [[2,5],[5,10],[8,15],[11,20],[14,25]];
      
      public function HoroscopeGetPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtDay = m_mainView["fla_txtDay"];
         m_txtHadCount = m_mainView["fla_txtHadCount"];
         m_btnGet = new F_button(m_mainView["fla_btnGet"] as SimpleButton);
         m_btnGet.addEventListener("click",onGet);
         m_btnBuy = new F_button(m_mainView["fla_btnBuy"] as SimpleButton);
         m_btnBuy.addEventListener("click",onBuy);
      }
      
      private function onGet(param1:MouseEvent) : void
      {
         HoroscopeSend.requestLogin();
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         _loc2_ = MallDataControl.getInstance().getMallDataById(30509);
         var _loc3_:PropBaseData = _loc2_.prop;
         ShopControl.getInstance().openBuyWindow(_loc3_,2,0,_loc2_,true);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "Horoscope";
         mainViewClass = "SJ_HoroscopePane_Get_MC";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_txtDay.text = HoroscopeControl.getInstance().m_loginDay;
         m_txtHadCount.text = "已领取:" + int(HoroscopeControl.getInstance().m_loginReward * 5) + "/25";
         m_btnGet.addGrey(true);
         var _loc1_:int = HoroscopeControl.getInstance().m_loginDay;
         var _loc2_:int = HoroscopeControl.getInstance().m_loginReward;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            if(_loc1_ >= LOGINLIST[_loc3_][0] && _loc1_ < LOGINLIST[_loc3_ + 1][0])
            {
               if(_loc2_ * 5 < LOGINLIST[_loc3_][1])
               {
                  m_btnGet.addGrey(false);
               }
               else
               {
                  m_btnGet.addGrey(true);
               }
            }
            _loc3_++;
         }
         if(_loc1_ >= LOGINLIST[4][0])
         {
            if(_loc2_ * 5 < LOGINLIST[4][1])
            {
               m_btnGet.addGrey(false);
            }
            else
            {
               m_btnGet.addGrey(true);
            }
         }
      }
   }
}

