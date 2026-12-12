package ui.room.PKKing
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import utils.DateManage;
   import wx.core.UIComponent;
   
   public class ExchangePanel extends UIComponent
   {
      
      private var m_view:MovieClip;
      
      private var m_closeBtn:F_button;
      
      private var m_leftBtn:F_button;
      
      private var m_rigthBtn:F_button;
      
      private var m_txtPage:TextField;
      
      private var m_products:Array;
      
      private var m_openProductsData:Array;
      
      private var m_productsData:Array;
      
      private var m_pageNum:int = 1;
      
      private const PAGE_NUM:int = 8;
      
      private var m_pageAll:int;
      
      private var m_txtMyValue:TextField;
      
      private var m_txtClearValue:TextField;
      
      public function ExchangePanel(param1:MovieClip)
      {
         super();
         m_view = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_view.visible = false;
         m_closeBtn = new F_button(m_view["fla_btnClose"]);
         m_leftBtn = new F_button(m_view["fla_btnLeft"]);
         m_leftBtn.name = "left";
         m_rigthBtn = new F_button(m_view["fla_btnRight"]);
         m_rigthBtn.name = "right";
         m_txtPage = m_view["fla_txtPage"];
         m_txtMyValue = m_view["fla_txtMyValue"];
         m_txtMyValue.text = "";
         m_txtClearValue = m_view["fla_txtClearValue"];
         m_txtClearValue.text = "";
         editorTxt(m_txtPage,false);
         editorTxt(m_txtMyValue,false);
         editorTxt(m_txtClearValue,false);
         initData();
         updateOpenProductsData();
         updatePageInfo();
         m_products = [];
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_products.push(new ProductInfo(m_view["fla_mcProduct" + _loc1_.toString()]));
            _loc1_++;
         }
         initListener();
         onChangePage(null);
      }
      
      public function updateProduct() : void
      {
         var _loc4_:int = 0;
         this.updateOpenProductsData();
         this.updatePageInfo();
         var _loc3_:int = (m_pageNum - 1) * 8;
         _loc4_ = 0;
         while(_loc4_ < m_products.length)
         {
            m_products[_loc4_].visibleOrNot(false);
            if(_loc3_ < m_openProductsData.length)
            {
               m_products[_loc4_].visibleOrNot(true);
               m_products[_loc4_].updateContent(m_openProductsData[_loc3_][0],m_openProductsData[_loc3_][1],m_openProductsData[_loc3_][2],m_openProductsData[_loc3_][3],m_openProductsData[_loc3_][4],1);
            }
            _loc3_++;
            _loc4_++;
         }
         m_txtPage.text = m_pageNum + "/" + m_pageAll;
         m_txtMyValue.text = "剩余积分:" + PKKingData.integral;
         var _loc1_:Date = DateManage.getInstance().getCheckedNowTime();
         var _loc5_:int = _loc1_.fullYearUTC;
         var _loc2_:int = _loc1_.monthUTC;
         if(_loc2_ % 2 == 1)
         {
            _loc2_ += 2;
         }
         else
         {
            _loc2_++;
         }
         if(_loc2_ > 11)
         {
            _loc2_ = _loc2_ - 11 - 1;
            _loc5_++;
         }
         trace("时间---------------------" + _loc5_ + "===" + _loc2_);
         m_txtClearValue.text = "积分将于" + _loc5_ + "年" + (int(_loc2_ + 1)) + "月1日清空";
      }
      
      private function initData() : void
      {
         var _loc2_:XML = null;
         var _loc1_:Array = null;
         var _loc4_:XML = Global.g_ResourcesManager.getResXML("propPKKing");
         var _loc3_:XMLList = _loc4_..item;
         PKKingData.productsData = [];
         m_productsData = PKKingData.productsData;
         for each(_loc2_ in _loc3_)
         {
            _loc1_ = [];
            _loc1_.push(_loc2_.@Id);
            _loc1_.push(_loc2_.@ProductId);
            _loc1_.push(_loc2_.@ProductName);
            _loc1_.push(_loc2_.@ProductValue);
            _loc1_.push(_loc2_.@NumLimit);
            m_productsData.push(_loc1_);
         }
      }
      
      private function updateOpenProductsData() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Array = null;
         var _loc4_:Array = PKKingData.shopProudct;
         this.m_openProductsData = [];
         _loc2_ = 0;
         while(_loc2_ < m_productsData.length)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc4_.length)
            {
               if(_loc4_[_loc3_][0] == m_productsData[_loc2_][0])
               {
                  _loc1_ = [];
                  _loc1_.push(m_productsData[_loc2_][0]);
                  _loc1_.push(m_productsData[_loc2_][1]);
                  _loc1_.push(m_productsData[_loc2_][2]);
                  _loc1_.push(m_productsData[_loc2_][3]);
                  _loc1_.push(m_productsData[_loc2_][4]);
                  this.m_openProductsData.push(_loc1_);
               }
               _loc3_++;
            }
            _loc2_++;
         }
      }
      
      private function updatePageInfo() : void
      {
         var _loc1_:int = int(m_openProductsData ? m_openProductsData.length : 0);
         m_pageAll = Math.ceil(_loc1_ / 8);
         if(m_pageAll <= 0)
         {
            m_pageAll = 1;
         }
         if(m_pageNum > m_pageAll)
         {
            m_pageNum = m_pageAll;
         }
         if(m_pageNum < 1)
         {
            m_pageNum = 1;
         }
      }
      
      private function editorTxt(param1:TextField, param2:Boolean) : void
      {
         param1.mouseEnabled = param2;
         param1.selectable = param2;
         param1.text = "";
      }
      
      private function initListener() : void
      {
         m_closeBtn.addEventListener("click",onClosePanel);
         m_leftBtn.addEventListener("click",onChangePage);
         m_rigthBtn.addEventListener("click",onChangePage);
      }
      
      private function onChangePage(param1:MouseEvent) : void
      {
         if(param1)
         {
            switch(param1.target.name)
            {
               case "left":
                  m_pageNum = m_pageNum - 1;
                  break;
               case "right":
                  m_pageNum = m_pageNum + 1;
            }
         }
         if(m_pageNum <= 1)
         {
            m_pageNum = 1;
         }
         if(m_pageNum >= m_pageAll)
         {
            m_pageNum = m_pageAll;
         }
         m_leftBtn.enabled = true;
         m_rigthBtn.enabled = true;
         updateProduct();
      }
      
      private function onClosePanel(param1:MouseEvent) : void
      {
         m_view.visible = false;
      }
      
      public function openPanel() : void
      {
         m_view.visible = true;
      }
      
      public function closePanel() : void
      {
         m_view.visible = false;
      }
   }
}

