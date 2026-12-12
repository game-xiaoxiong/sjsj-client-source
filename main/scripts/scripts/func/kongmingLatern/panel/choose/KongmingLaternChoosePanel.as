package func.kongmingLatern.panel.choose
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.Event;
   import func.kongmingLatern.KongmingLaternControl;
   import func.kongmingLatern.data.KongmingWishData;
   import uiComponent.movieClip.F_page;
   import uiComponent.window.F_window;
   
   public class KongmingLaternChoosePanel extends F_window
   {
      
      private const ITEM_NUM:int = 6;
      
      private var m_type:int;
      
      private var m_dataList:Array;
      
      private var m_mcTitle:MovieClip;
      
      private var m_page:F_page;
      
      private var m_itemList:Array;
      
      public function KongmingLaternChoosePanel()
      {
         super();
      }
      
      override public function get height() : Number
      {
         return 258;
      }
      
      override public function get width() : Number
      {
         return 742;
      }
      
      public function openToType(param1:int) : void
      {
         m_type = param1;
         m_dataList = KongmingLaternControl.getInstance().getWishDataGroup(m_type);
         if(!m_dataList)
         {
            m_dataList = [];
         }
         this.show();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["KongmingLatern"];
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_KongmingLatern_ChooseItem") as MovieClip;
         m_mcTitle = m_mainView["fla_mcTitle"] as MovieClip;
         m_page = new F_page(m_mainView["fla_mcPage"] as MovieClip);
         m_page.rollAround = true;
         m_page.addEventListener("change",onPageChange);
         m_itemList = [];
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            m_itemList.push(new KongmingLaternChooseItem(m_mainView["fla_mcItem" + _loc1_] as MovieClip));
            _loc1_++;
         }
         super.createChildren();
         this.refresh();
      }
      
      override public function show() : void
      {
         super.show();
         if(m_loadCompleted)
         {
            this.refresh();
         }
      }
      
      private function onPageChange(param1:Event) : void
      {
         this.refresh();
      }
      
      private function refresh() : void
      {
         var _loc3_:int = 0;
         var _loc4_:KongmingLaternChooseItem = null;
         var _loc1_:KongmingWishData = null;
         m_mcTitle.gotoAndStop(m_type);
         m_page.maxPage = (m_dataList.length + 6 - 1) / 6;
         var _loc2_:int = (m_page.currentPage - 1) * 6;
         _loc3_ = 0;
         while(_loc3_ < 6)
         {
            _loc4_ = m_itemList[_loc3_];
            _loc1_ = m_dataList[_loc2_ + _loc3_];
            _loc4_.reset(_loc1_);
            _loc3_++;
         }
      }
   }
}

