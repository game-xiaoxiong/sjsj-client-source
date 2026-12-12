package ui.soul.soulInfo.weaponSoul.soulTreasure
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.soul.soulInfo.weaponSoul.SoulTreasurePanel;
   import uiComponent.F_displayPlugin;
   import uiComponent.text.F_label;
   
   public class SoulTreasureSearchPanel extends F_displayPlugin
   {
      
      private static const SEARCH_MAP_NUM_ONE:int = 3;
      
      private static const SEARCH_MAP_NUM_OTHER:int = 4;
      
      private static const SEARCH_MAP_PAGE_NUM:int = 2;
      
      private var m_kMainView:MovieClip;
      
      private var m_kParent:SoulTreasurePanel;
      
      private var m_vecMap:Vector.<SoulTreasureSearchMap>;
      
      private var m_mcSetting:SoulTreasureSearchSetting;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_txtPage:F_label;
      
      private var m_iPage:int;
      
      public function SoulTreasureSearchPanel(param1:MovieClip, param2:SoulTreasurePanel)
      {
         super(param1);
         m_kMainView = param1;
         m_kParent = param2;
         m_iPage = 1;
         initUI();
         RegisterEvent();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_vecMap = new Vector.<SoulTreasureSearchMap>();
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            m_vecMap.push(new SoulTreasureSearchMap(m_kMainView["fla_mcSearchLv" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_mcSetting = new SoulTreasureSearchSetting(m_kMainView["fla_mcSetting"]);
         m_btnNextPage = m_kMainView["fla_btnNextPage"];
         m_btnPrePage = m_kMainView["fla_btnPrePage"];
         m_txtPage = new F_label(m_kMainView["fla_textPage"]);
      }
      
      private function RegisterEvent() : void
      {
         m_btnNextPage.addEventListener("click",OnBtnNextPageClicked);
         m_btnPrePage.addEventListener("click",OnBtnPrePageClicked);
      }
      
      public function Update() : void
      {
         UpdatePage();
      }
      
      public function UpdatePage() : void
      {
         m_txtPage.text = m_iPage + "/" + 2;
         m_mcSetting.visible = true;
         var _loc3_:int = 1;
         var _loc1_:int = 3;
         if(m_iPage > 1)
         {
            _loc3_ = 3 + (m_iPage - 2) * 4 + 1;
            _loc1_ = 3 + (m_iPage - 1) * 4;
            m_mcSetting.visible = false;
         }
         for each(var _loc2_:SoulTreasureSearchMap in m_vecMap)
         {
            if(_loc2_.mapID >= _loc3_ && _loc2_.mapID <= _loc1_)
            {
               _loc2_.visible = true;
               _loc2_.update();
            }
            else
            {
               _loc2_.visible = false;
            }
         }
         if(m_mcSetting.visible == true)
         {
            m_mcSetting.Update();
         }
      }
      
      private function OnBtnNextPageClicked(param1:MouseEvent) : void
      {
         if(m_iPage < 2)
         {
            m_iPage = m_iPage + 1;
         }
         UpdatePage();
      }
      
      private function OnBtnPrePageClicked(param1:MouseEvent) : void
      {
         if(m_iPage > 1)
         {
            m_iPage = m_iPage - 1;
         }
         UpdatePage();
      }
   }
}

