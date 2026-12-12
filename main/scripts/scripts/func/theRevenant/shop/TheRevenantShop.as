package func.theRevenant.shop
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.theRevenant.TheRevenantControl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   
   public class TheRevenantShop extends CommonWindow
   {
      
      private var m_currentPage:int;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 8;
      
      private var m_txtMaterial:TextField;
      
      private var m_itemList:Vector.<TheRevenantShopItem>;
      
      private var m_icon:F_absGrid;
      
      private var m_list:Array;
      
      private var m_materialNum:int;
      
      private var m_materialId:int;
      
      private var m_event:String;
      
      public function TheRevenantShop()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_currentPage = 1;
         m_itemList = new Vector.<TheRevenantShopItem>();
         _loc1_ = 0;
         while(_loc1_ < m_pageSize)
         {
            m_itemList.push(new TheRevenantShopItem(m_mainView["fla_mcItem" + _loc1_],_loc1_ + 1));
            _loc1_++;
         }
         var _loc2_:MovieClip = m_mainView["fla_mcPage"];
         m_btnPrePage = _loc2_["fla_btnPrePage"];
         m_btnNextPage = _loc2_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc2_["fla_textPageNum"];
         m_txtPageNum.text = "0/0";
         m_txtMaterial = m_mainView["fla_txtMaterial"];
         m_icon = new F_absGrid(0,m_mainView["fla_mcIcon"]);
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_list = TheRevenantControl.getInstance().g_exchangeArr;
         var _loc1_:int = int(m_list.length);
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
         this.refreshPage();
         var _loc2_:PropBaseData = GameData.g_propList.getProp(this.m_materialId);
         m_icon.addOrUpdateIcon(_loc2_);
         m_txtMaterial.text = this.m_materialNum;
      }
      
      private function refreshView() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Object = null;
         var _loc2_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc3_ = 0;
         while(_loc3_ < this.m_pageSize)
         {
            _loc1_ = m_list[_loc3_ + _loc2_];
            m_itemList[_loc3_].update(m_event,_loc1_,_loc3_ + _loc2_ + 1);
            _loc3_++;
         }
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
      
      public function setData(param1:*) : void
      {
         this.m_materialNum = param1;
         this.update();
      }
      
      public function setResource(param1:String, param2:String, param3:String, param4:int) : void
      {
         resourceName = param1;
         mainViewClass = param2;
         m_event = param3;
         m_materialId = param4;
         m_curPage = 1;
         this.update();
      }
   }
}

