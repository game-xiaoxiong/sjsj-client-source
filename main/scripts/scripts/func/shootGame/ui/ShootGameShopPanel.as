package func.shootGame.ui
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.shootGame.ShootGameControl;
   import func.shootGame.data.ShootGameData;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class ShootGameShopPanel extends CommonWindow
   {
      
      private var page:int = 6;
      
      private var exchArr:Vector.<ShootGameShopExchangeItem>;
      
      private var m_btnExchange:F_button;
      
      private var mcArr:Array;
      
      private var selectId:int;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_textPage:F_label;
      
      private var m_funcData:ShootGameData;
      
      public function ShootGameShopPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.y = -450;
         m_mainView.x = 0;
         exchArr = new Vector.<ShootGameShopExchangeItem>();
         _loc1_ = 0;
         while(_loc1_ < page)
         {
            exchArr.push(new ShootGameShopExchangeItem(m_mainView["fla_exchangeItem" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_btnPageUp = m_mainView["fla_btnPrePage"] as SimpleButton;
         m_btnPageDown = m_mainView["fla_btnNextPage"] as SimpleButton;
         m_textPage = new F_label(m_mainView["fla_textPageNum"] as TextField);
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
         m_curPage = 1;
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            update();
         }
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            update();
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ShootGame";
         mainViewClass = "ShootGame_Shop_Panel";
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
      
      public function updateView() : void
      {
         update();
      }
      
      public function update() : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc1_:Object = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc2_:Array = null;
         var _loc8_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_funcData = ShootGameControl.getInstance().funcData;
         _loc6_ = 0;
         while(_loc6_ < page)
         {
            exchArr[_loc6_].tipNum = 2;
            _loc7_ = (m_curPage - 1) * page + _loc6_ + 1;
            _loc1_ = ShootGameControl.getInstance().getExchangeDataById(_loc7_);
            if(_loc1_)
            {
               _loc5_ = int(StringUtil.extractStringToArray(_loc1_["ExchangeId"]));
               _loc3_ = ShootGameControl.getInstance().getExchangeTimes(_loc7_);
               _loc4_ = StringUtil.extractStringToArray(_loc1_["Cost"]);
               _loc2_ = StringUtil.extractStringToArray(_loc1_["RewardList"]);
               _loc8_ = m_funcData.trophyNum;
            }
            exchArr[_loc6_].update(_loc1_,_loc7_,_loc3_,_loc4_,_loc2_,_loc8_);
            _loc6_++;
         }
         m_maxPage = (ShootGameControl.getInstance().getExchangeDataLength() + page - 1) / page;
         if(m_maxPage <= 0)
         {
            m_maxPage = 1;
         }
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         m_textPage.text = m_curPage + "/" + m_maxPage;
      }
   }
}

