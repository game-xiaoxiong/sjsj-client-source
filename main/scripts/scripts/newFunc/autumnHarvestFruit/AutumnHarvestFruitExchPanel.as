package newFunc.autumnHarvestFruit
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class AutumnHarvestFruitExchPanel extends CommonWindow
   {
      
      private var page:int = 5;
      
      private var exchArr:Vector.<ExchItem>;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      private var m_page:MovieClip;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_textPage:F_label;
      
      public function AutumnHarvestFruitExchPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView = Global.g_ResourcesManager.getResForDisObj("AutumnHarvestFruitExchPanel") as MovieClip;
         m_page = m_mainView["fla_mcPage"];
         exchArr = new Vector.<ExchItem>();
         _loc1_ = 0;
         while(_loc1_ < page)
         {
            exchArr.push(new ExchItem(m_mainView["fla_exchItem" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_btnPageUp = m_page["fla_btnPrePage"] as SimpleButton;
         m_btnPageDown = m_page["fla_btnNextPage"] as SimpleButton;
         m_textPage = new F_label(m_page["fla_textPageNum"] as TextField);
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
         m_curPage = 1;
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            update();
         }
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            update();
         }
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
      
      public function update() : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc5_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < page)
         {
            _loc6_ = (m_curPage - 1) * page + _loc4_ + 1;
            _loc1_ = AutumnHarvestFruitControl.getInstance().getExchangeDataById(_loc6_);
            if(_loc1_)
            {
               _loc2_ = AutumnHarvestFruitControl.getInstance().getExchangeTimes(_loc6_);
               _loc3_ = StringUtil.extractStringToArray(_loc1_["Cost"]);
               _loc5_[0] = AutumnHarvestFruitControl.getInstance().getResNum(_loc3_[0]);
            }
            exchArr[_loc4_].update(_loc1_,_loc6_,_loc2_,_loc3_,_loc5_);
            _loc4_++;
         }
         m_maxPage = (AutumnHarvestFruitControl.getInstance().getExchangeDataLength() + page - 1) / page;
         if(m_maxPage <= 0)
         {
            m_maxPage = 1;
         }
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         m_textPage.text = m_curPage + "/" + m_maxPage;
      }
   }
}

