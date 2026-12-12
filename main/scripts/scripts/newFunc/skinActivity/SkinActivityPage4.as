package newFunc.skinActivity
{
   import data.soul.SoulSkinData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.newGuide.panel.GuideSoulSkillAnimation;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class SkinActivityPage4
   {
      
      private var m_content:MovieClip;
      
      private var m_mcContainer:MovieClip;
      
      private var m_vecItem:Vector.<SkinActivityItem1>;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_btnPrePage:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var _numPage:int = 4;
      
      private var m_txtPage:F_label;
      
      private var _maxPage:int = 0;
      
      private var _curPage:int = 1;
      
      private var m_mallData:SkinActivityData;
      
      private var m_guideSoulSkillAnimation:GuideSoulSkillAnimation;
      
      private var m_viewPreview:SkinActivityPagePreview;
      
      private var _skinList:Array = null;
      
      private var SOUL_STYLE:int = 3;
      
      public function SkinActivityPage4(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function init() : void
      {
         var _loc1_:int = 0;
         m_vecItem = new Vector.<SkinActivityItem1>();
         _loc1_ = 1;
         while(_loc1_ <= _numPage)
         {
            m_vecItem.push(new SkinActivityItem1(m_content["fla_mcActivityDiySkinList"]["fla_mcItem" + _loc1_]));
            _loc1_++;
         }
         m_viewPreview = new SkinActivityPagePreview(m_content["fla_preContainer"]);
         m_mallData = SkinActivityControl.getInstance().getCFGById(10);
         m_viewPreview.resetSkillAnimation1(m_mallData);
         m_btnPrePage = new F_button(m_content["fla_mcActivityDiySkinList"]["fla_btnPageDown"]);
         m_btnNextPage = new F_button(m_content["fla_mcActivityDiySkinList"]["fla_btnPageUp"]);
         m_txtPage = new F_label(m_content["fla_mcActivityDiySkinList"]["fla_textPage"]);
         m_btnPrePage.visible = false;
         m_btnNextPage.visible = false;
         m_txtPage.visible = false;
         m_btnPrePage.addEventListener("click",onPrePage);
         m_btnNextPage.addEventListener("click",onNextPage);
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_content)
         {
            return;
         }
         _skinList = SkinActivityControl.getInstance().getCFGByType(3);
         if(_skinList.length % _numPage == 0)
         {
            _maxPage = _skinList.length / _numPage;
         }
         else
         {
            _maxPage = _skinList.length / _numPage + 1;
         }
         if(_skinList.length - 1 <= _numPage)
         {
            m_txtPage.text = "1/1";
            m_btnPrePage.enabled = false;
            m_btnNextPage.enabled = false;
         }
         else
         {
            m_txtPage.text = _curPage + "/" + _maxPage;
         }
         _loc1_ = 0;
         while(_loc1_ < _numPage)
         {
            m_vecItem[_loc1_].update(_skinList[_loc1_],SOUL_STYLE);
            _loc1_++;
         }
      }
      
      public function previewSoulSkin(param1:SoulSkinData) : void
      {
         m_viewPreview.selectItem(SOUL_STYLE);
         m_viewPreview.previewSkin(param1);
      }
      
      private function refreshData(param1:int) : void
      {
         var _loc2_:int = 0;
         m_txtPage.text = param1 + "/" + _maxPage;
         var _loc3_:int = 0;
         if(_skinList.length > _numPage)
         {
            _loc3_ = (param1 - 1) * _numPage;
         }
         _loc2_ = 0;
         while(_loc2_ < _numPage)
         {
            m_vecItem[_loc2_].update(_skinList[_loc3_ + _loc2_],SOUL_STYLE);
            _loc2_++;
         }
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         _curPage -= 1;
         if(_curPage == 0)
         {
            _curPage = 1;
         }
         refreshData(_curPage);
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         _curPage += 1;
         if(_curPage > _maxPage)
         {
            _curPage = _maxPage;
         }
         refreshData(_curPage);
      }
   }
}

