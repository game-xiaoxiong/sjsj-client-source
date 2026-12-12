package func.soulStarSplendor
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_GridPack;
   import uiComponent.text.F_label;
   
   public class SoulStarSplendorBackPack extends F_displayPlugin
   {
      
      private static const NUM_OF_ONE_PAGE:int = 42;
      
      private var m_mcParent:MovieClip;
      
      private var m_kParent:SoulStarSplendorPanel;
      
      private var m_vecItem:Vector.<F_GridPack>;
      
      private var m_txtPage:F_label;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnSort:SimpleButton;
      
      private var m_iPage:int;
      
      private var m_iMaxPage:int;
      
      private var m_selectGrid:int;
      
      private var m_iStatus:int;
      
      public function SoulStarSplendorBackPack(param1:MovieClip, param2:SoulStarSplendorPanel)
      {
         super(param1);
         m_mcParent = param1;
         m_kParent = param2;
         m_iPage = 1;
         m_iMaxPage = 1;
         initUI();
         registerEvent();
      }
      
      private function initUI() : void
      {
         var _loc1_:F_GridPack = null;
         var _loc2_:int = 0;
         m_vecItem = new Vector.<F_GridPack>();
         _loc2_ = 1;
         while(_loc2_ <= 42)
         {
            _loc1_ = new F_GridPack(_loc2_,m_mcParent["fla_mcGrid" + _loc2_]);
            _loc1_.funDoubleClcik = onGridDoubleClicked;
            m_vecItem.push(_loc1_);
            _loc1_.lock = false;
            _loc2_++;
         }
         m_txtPage = new F_label(m_mcParent["fla_textPage"]);
         m_btnNextPage = m_mcParent["fla_btnNextPage"];
         m_btnPrePage = m_mcParent["fla_btnPrePage"];
      }
      
      private function registerEvent() : void
      {
         m_btnPrePage.addEventListener("click",OnBtnPrePageClicked);
         m_btnNextPage.addEventListener("click",OnBtnNextPageClicked);
      }
      
      private function onGridDoubleClicked(param1:int, param2:int, param3:int) : void
      {
         var _loc5_:int = SoulStarSplendorBackPackData.getInstance().getItemCount(param3);
         var _loc4_:PropBaseData = GameData.g_propList.getProp(param3);
         _loc4_.curHeapNum = _loc5_;
         if(_loc4_.itemId != SoulStarSplendorControl.getInstance().soulStarSplendorNormalItem)
         {
            SoulStarSplendorControl.getInstance().openExchangePanel(_loc4_);
         }
      }
      
      public function refreshGridSelectEffect() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= 42)
         {
            m_vecItem[_loc1_ - 1].setUnSelectEffect();
            _loc1_++;
         }
      }
      
      public function SwatchStatus(param1:int) : void
      {
         m_iStatus = param1;
         Update();
      }
      
      public function Update() : void
      {
         var _loc2_:PropBaseData = null;
         var _loc1_:F_GridPack = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Array = SoulStarSplendorBackPackData.getInstance().materialCountDataList();
         _loc3_ = 1;
         while(_loc3_ <= 42)
         {
            _loc1_ = m_vecItem[_loc3_ - 1];
            _loc4_ = (m_iPage - 1) * 42 + _loc3_ - 1;
            _loc2_ = _loc5_[_loc4_];
            _loc1_.addOrUpdateIcon(_loc2_,6,true);
            _loc3_++;
         }
         m_txtPage.text = m_iPage + "/" + m_iMaxPage;
         refreshGridSelectEffect();
      }
      
      private function OnBtnPrePageClicked(param1:MouseEvent) : void
      {
         if(m_iPage > 1)
         {
            m_iPage = m_iPage - 1;
         }
         Update();
      }
      
      private function OnBtnNextPageClicked(param1:MouseEvent) : void
      {
         if(m_iPage < m_iMaxPage)
         {
            m_iPage = m_iPage + 1;
         }
         Update();
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(param1 == false)
         {
            for each(var _loc2_:F_GridPack in m_vecItem)
            {
               _loc2_.StopQualityMovie();
            }
         }
      }
   }
}

