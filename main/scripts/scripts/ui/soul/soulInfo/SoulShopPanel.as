package ui.soul.soulInfo
{
   import cfg.Global;
   import control.data.DataBackpackControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import utils.DisplayObjectUtils;
   
   public class SoulShopPanel extends CommonWindow
   {
      
      private var m_points:TextField;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 6;
      
      private var m_rewardVec:Vector.<SoulShopItem>;
      
      private var m_list:Array;
      
      private var m_pd:PropBaseData;
      
      public function SoulShopPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:SoulShopItem = null;
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnPrePage = m_mainView["fla_mcPage"]["fla_btnPrePage"];
         m_btnNextPage = m_mainView["fla_mcPage"]["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = m_mainView["fla_mcPage"]["fla_textPageNum"];
         m_txtPageNum.text = "0/0";
         m_rewardVec = new Vector.<SoulShopItem>();
         _loc1_ = 0;
         while(_loc1_ < this.m_pageSize)
         {
            _loc2_ = new SoulShopItem(_loc1_,m_mainView["fla_mcExchange"]["fla_mcItem" + _loc1_]);
            m_rewardVec.push(_loc2_);
            _loc1_++;
         }
         m_points = m_mainView["fla_txtPoints"];
         Global.g_LocalEvents.addEventListener("updatePackNum",onItemChange);
         this.update();
      }
      
      private function onItemChange(param1:LocalEvent) : void
      {
         if(visible == false)
         {
            return;
         }
         this.update();
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(this.m_curPage > 1)
         {
            this.m_curPage--;
            refreshPage();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(this.m_curPage < this.m_maxPage)
         {
            this.m_curPage++;
            refreshPage();
         }
      }
      
      public function refreshPage() : void
      {
         m_txtPageNum.text = this.m_curPage + "/" + this.m_maxPage;
         this.refreshView();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SoulShop";
         mainViewClass = "SoulShopPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
         DisplayObjectUtils.stopMovieClip(m_mainView);
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(this.m_mainView)
         {
            SoulShopControl.getInstance().sortExchangeData();
            m_list = SoulShopControl.getInstance().exchangeData;
            _loc1_ = int(m_list.length);
            this.m_maxPage = 0;
            if(_loc1_ % this.m_pageSize == 0)
            {
               this.m_maxPage = _loc1_ / this.m_pageSize;
            }
            else
            {
               this.m_maxPage = int(_loc1_ / this.m_pageSize) + 1;
            }
            if(this.m_maxPage == 0)
            {
               this.m_curPage = 0;
            }
            this.m_pd = GameData.g_propList.getProp(12252);
            this.m_pd.curHeapNum = DataBackpackControl.getInstance().getCountBySubType(12252);
            m_points.text = this.m_pd.curHeapNum;
            this.refreshPage();
         }
      }
      
      private function refreshView() : void
      {
         var _loc4_:SoulShopItem = null;
         var _loc1_:Object = null;
         var _loc3_:int = 0;
         var _loc2_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc3_ = 0;
         while(_loc3_ < this.m_pageSize)
         {
            _loc4_ = m_rewardVec[_loc3_];
            _loc1_ = m_list[_loc3_ + _loc2_];
            _loc4_.setData(_loc1_);
            _loc3_++;
         }
      }
   }
}

