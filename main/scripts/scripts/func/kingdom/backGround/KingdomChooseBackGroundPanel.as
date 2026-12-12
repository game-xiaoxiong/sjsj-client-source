package func.kingdom.backGround
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.kingdom.PlayerKingdomControl;
   import func.kingdom.other.OtherKingdomData;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.window.F_window;
   import wx.events.ItemClickEvent;
   
   public class KingdomChooseBackGroundPanel extends F_window
   {
      
      private static const ITEM_COUNT:int = 6;
      
      private static const TAG_COUNT:int = 3;
      
      private var m_itemVec:Vector.<OneBackgroundItem>;
      
      private var m_btnTags:F_tabBar;
      
      private var m_btnPre:F_button;
      
      private var m_btnNext:F_button;
      
      private var m_iCurPage:int;
      
      private var m_iAllPage:int;
      
      private var m_iType:int;
      
      public function KingdomChooseBackGroundPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_barType = 2;
         hasMask = true;
         m_resourceList = ["Kingdom"];
      }
      
      override public function show() : void
      {
         this.x = 150;
         this.y = 100;
         super.show();
         this.update();
         initEvent();
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Kingdom_UseBackGround_Mc") as MovieClip;
         m_itemVec = new Vector.<OneBackgroundItem>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_itemVec.push(new OneBackgroundItem(m_mainView["fla_mcBackGround" + (_loc1_ + 1)],_loc1_));
            _loc1_++;
         }
         m_btnTags = new F_tabBar();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_btnTags.pushButton(new F_button(this.m_mainView["fla_btnTag" + _loc1_]));
            _loc1_++;
         }
         m_btnPre = new F_button(this.m_mainView["fla_btnPre"]);
         m_btnNext = new F_button(this.m_mainView["fla_btnNext"]);
         this.m_mainView["fla_txtPage"].text = "";
         super.createChildren();
         this.update();
         initEvent();
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         if(!this.m_loadCompleted)
         {
            return;
         }
         if(!this.isPopUp)
         {
            return;
         }
         var _loc1_:int = (m_iCurPage - 1) * 6;
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            m_itemVec[_loc2_].setData(KingdomBackGroundData.getDataByIndex(m_iType,_loc2_ + _loc1_));
            _loc2_++;
         }
         this.m_mainView["fla_txtPage"].text = m_iCurPage + "/" + m_iAllPage;
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         removeEvent();
      }
      
      private function initEvent() : void
      {
         if(!this.m_loadCompleted)
         {
            return;
         }
         if(!this.isPopUp)
         {
            return;
         }
         m_btnTags.addEventListener("itemClick",onItemClick);
         m_btnTags.selectIndex = 1;
         m_btnPre.addEventListener("click",onChangePage);
         m_btnNext.addEventListener("click",onChangePage);
      }
      
      private function removeEvent() : void
      {
         m_btnTags.removeEventListener("itemClick",onItemClick);
         m_btnPre.removeEventListener("click",onChangePage);
         m_btnNext.removeEventListener("click",onChangePage);
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         m_iType = param1.index - 1;
         m_iCurPage = 1;
         var _loc2_:OtherKingdomData = PlayerKingdomControl.getInstance().getMyData();
         m_iAllPage = Math.ceil(_loc2_.getNumByType(m_iType) / 6);
         this.update();
      }
      
      private function onChangePage(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.currentTarget as F_button;
         switch(_loc2_.button.name)
         {
            case "fla_btnPre":
               m_iCurPage = m_iCurPage - 1;
               break;
            case "fla_btnNext":
               m_iCurPage = m_iCurPage + 1;
         }
         if(m_iCurPage < 1)
         {
            m_iCurPage = 1;
         }
         if(m_iCurPage > m_iAllPage)
         {
            m_iCurPage = m_iAllPage;
         }
         this.update();
      }
   }
}

