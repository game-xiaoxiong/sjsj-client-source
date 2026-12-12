package func.newOrbment
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.orbment.OrbmentModule;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import wx.events.ItemClickEvent;
   
   public class NewOrbmentResolvePanel
   {
      
      private var m_content:MovieClip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_btnAll:SimpleButton;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPage:F_label;
      
      private var m_stoneItems:Vector.<NewOrbmentStoneItem>;
      
      public function NewOrbmentResolvePanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_btnAll = m_content["fla_selectTypeAll"] as SimpleButton;
         m_tabBar = new F_tabBar();
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            m_tabBar.pushSimpleBtn(m_content["fla_selectType" + _loc1_] as SimpleButton);
            _loc1_++;
         }
         m_stoneItems = new Vector.<NewOrbmentStoneItem>();
         _loc1_ = 1;
         while(_loc1_ <= 10)
         {
            m_stoneItems.push(new NewOrbmentStoneItem(m_content["fla_mcResolveStone" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_btnPrePage = m_content["fla_btnPageDown"] as SimpleButton;
         m_btnNextPage = m_content["fla_btnPageUp"] as SimpleButton;
         m_txtPage = new F_label(m_content["fla_textPage"] as TextField);
      }
      
      public function refresh() : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = NewOrbmentControl.getInstance().panelData.resolveCurrentPage;
         var _loc1_:int = NewOrbmentControl.getInstance().panelData.resolveMaxPage;
         m_txtPage.text = _loc4_ + "/" + _loc1_;
         if(NewOrbmentControl.getInstance().panelData.synthKind == 0)
         {
            m_tabBar.resetSelectedButton();
         }
         var _loc3_:int = int(m_stoneItems.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _loc5_ = OrbmentModule.getInstance().getResolveStoneIdByTypeAndIndex(NewOrbmentControl.getInstance().panelData.synthKind,(_loc4_ - 1) * _loc3_ + _loc2_);
            m_stoneItems[_loc2_].showResloveBtn();
            m_stoneItems[_loc2_].resetData(_loc5_);
            _loc2_++;
         }
      }
      
      public function addAllEventListener() : void
      {
         var _loc1_:int = 0;
         m_btnAll.addEventListener("click",onChooseAll);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_btnNextPage.addEventListener("click",onNextPage);
         _loc1_ = 0;
         while(_loc1_ < m_stoneItems.length)
         {
            m_stoneItems[_loc1_].addAllListener();
            _loc1_++;
         }
      }
      
      public function removeAllEventListener() : void
      {
         var _loc1_:int = 0;
         m_btnAll.removeEventListener("click",onChooseAll);
         m_tabBar.removeEventListener("itemClick",onItemClick);
         m_btnPrePage.removeEventListener("click",onPrePage);
         m_btnNextPage.removeEventListener("click",onNextPage);
         _loc1_ = 0;
         while(_loc1_ < m_stoneItems.length)
         {
            m_stoneItems[_loc1_].removeAllListener();
            _loc1_++;
         }
      }
      
      private function onChooseAll(param1:MouseEvent) : void
      {
         m_tabBar.resetSelectedButton();
         NewOrbmentControl.getInstance().panelData.synthKind = 0;
         NewOrbmentControl.getInstance().refresh(2);
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         NewOrbmentControl.getInstance().panelData.synthKind = param1.index;
         NewOrbmentControl.getInstance().refresh(2);
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().changePage(10,-1);
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().changePage(10,1);
      }
   }
}

