package func.MieMieYear.ui
{
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.MieMieYear.MieMieYearControl;
   import func.MieMieYear.data.MieMieYearRedBagTreeData;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   import utils.DisplayObjectUtils;
   
   public class MieMieYearRedBagRecord extends CommonWindow
   {
      
      public static const NUM_OF_PAGE:int = 6;
      
      private var m_txtName:F_label;
      
      private var m_btnClose:SimpleButton;
      
      private var m_txtPage:F_label;
      
      private var m_btnPre:SimpleButton;
      
      private var m_btnNext:SimpleButton;
      
      private var m_vecItem:Vector.<MieMieYearRedBagRecordItem>;
      
      private var m_iPage:int;
      
      private var m_iMaxPage:int;
      
      public function MieMieYearRedBagRecord(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_txtName = new F_label(m_mainView["fla_txtName"]);
         m_btnClose = m_mainView["fla_btnClose"];
         m_txtPage = new F_label(m_mainView["fla_textPageNum"]);
         m_btnNext = m_mainView["fla_btnNextPage"];
         m_btnPre = m_mainView["fla_btnPrePage"];
         m_iPage = 1;
         m_iMaxPage = 1;
         m_vecItem = new Vector.<MieMieYearRedBagRecordItem>();
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            m_vecItem.push(new MieMieYearRedBagRecordItem(m_mainView["fla_mcFriend" + _loc1_],_loc1_,this));
            _loc1_++;
         }
         RegisterEvent();
      }
      
      private function RegisterEvent() : void
      {
         m_btnNext.addEventListener("click",OnBtnNextPageClicked);
         m_btnPre.addEventListener("click",OnBtnPrePageClicked);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "MieMieYearRedBag";
         mainViewClass = "MieMieYearRedBagRecord";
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
         Update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_mainView.x = 200;
         m_mainView.y = 20;
         Update();
      }
      
      public function Update() : void
      {
         var _loc1_:Boolean = MieMieYearControl.getInstance().otherKingdomData.playerData.id == GameData.me.id;
         var _loc2_:MieMieYearRedBagTreeData = _loc1_ ? MieMieYearControl.getInstance().selfPlayerTree : MieMieYearControl.getInstance().curPlayerTree;
         if(!_loc2_)
         {
            return;
         }
         m_iMaxPage = Math.floor(Math.max(_loc2_.vecHang.length - 1,0) / 6) + 1;
         m_txtName.text = MieMieYearControl.getInstance().otherKingdomData.playerData.name;
         m_txtPage.text = m_iPage + "/" + m_iMaxPage;
         for each(var _loc3_:MieMieYearRedBagRecordItem in m_vecItem)
         {
            _loc3_.Update();
         }
      }
      
      public function set page(param1:int) : void
      {
         m_iPage = param1;
      }
      
      public function get page() : int
      {
         return m_iPage;
      }
      
      private function OnBtnNextPageClicked(param1:MouseEvent) : void
      {
         if(m_iPage >= m_iMaxPage)
         {
            return;
         }
         m_iPage = m_iPage + 1;
         Update();
      }
      
      private function OnBtnPrePageClicked(param1:MouseEvent) : void
      {
         if(m_iPage <= 1)
         {
            return;
         }
         m_iPage = m_iPage - 1;
         Update();
      }
   }
}

