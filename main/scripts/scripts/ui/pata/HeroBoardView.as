package ui.pata
{
   import cfg.Global;
   import com.page.IPageItem;
   import com.page.PageManager;
   import data.pata.PaTaData;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import ui.PopUpControl;
   import wx.core.UIComponent;
   
   public class HeroBoardView extends UIComponent
   {
      
      private var m_main:Sprite;
      
      private var m_pageMrg:PageManager;
      
      private var m_itemVector:Vector.<IPageItem>;
      
      public function HeroBoardView()
      {
         var _loc1_:PageItemPaTaBoard = null;
         super();
         m_main = Global.g_ResourcesManager.getResForDisObj("NSJ_Pata_HeroBoard_Spr") as Sprite;
         addChild(m_main);
         hasMask = true;
         var _loc2_:int = 0;
         m_itemVector = new Vector.<IPageItem>();
         while(_loc2_ < 10)
         {
            _loc1_ = new PageItemPaTaBoard();
            _loc1_.x = 54;
            _loc1_.y = 155 + _loc2_ * 23;
            m_itemVector.push(_loc1_);
            m_main.addChild(_loc1_);
            _loc2_++;
         }
         m_pageMrg = new PageManager(m_main["f_btnLeft"],m_main["f_btnRight"],m_itemVector,onPageChange);
      }
      
      private function onPageChange() : void
      {
         m_main["f_txtPage"].text = m_pageMrg.currentPage + "/" + m_pageMrg.totalPage;
      }
      
      public function updateData() : void
      {
         m_pageMrg.dataProvider = PaTaData.heroList;
      }
      
      override public function show() : void
      {
         super.show();
         setActualSize(373,463);
         PopUpControl.centerPopUp(this);
         m_main["f_btnClose"].addEventListener("click",onClose);
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         m_main["f_btnClose"].removeEventListener("click",onClose);
         PopUpControl.removePopUp(this);
      }
   }
}

