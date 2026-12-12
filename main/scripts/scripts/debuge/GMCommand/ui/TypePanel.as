package debuge.GMCommand.ui
{
   import debuge.GMCommand.data.CommandConfigData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonMcButton;
   
   public class TypePanel
   {
      
      private static const typeItemCount:int = 8;
      
      private var m_content:MovieClip;
      
      private var m_totalPage:int;
      
      private var m_curPage:int;
      
      private var m_txtCurPage:TextField;
      
      private var m_btnLastPage:CommonMcButton;
      
      private var m_btnNextPage:CommonMcButton;
      
      private var m_typeItemVec:Vector.<TypeItemUI> = new Vector.<TypeItemUI>();
      
      private var m_typeVec:Vector.<String>;
      
      public function TypePanel(param1:MovieClip)
      {
         var _loc2_:int = 0;
         super();
         m_content = param1;
         m_txtCurPage = m_content["fla_txtCurPage"];
         m_btnLastPage = new CommonMcButton(m_content["fla_btnLastPage"]);
         m_btnNextPage = new CommonMcButton(m_content["fla_btnNextPage"]);
         m_typeVec = CommandConfigData.getInstance().typeVec;
         m_totalPage = m_typeVec.length / 8;
         if(m_typeVec.length % 8 > 0)
         {
            m_totalPage += 1;
         }
         m_btnLastPage.addEventListener("click",onLastPage);
         m_btnNextPage.addEventListener("click",onNextPage);
         _loc2_ = 1;
         while(_loc2_ <= 8)
         {
            m_typeItemVec.push(new TypeItemUI(m_content["fla_mcTypeItem" + _loc2_],_loc2_));
            _loc2_++;
         }
         updatePage();
      }
      
      public function updatePage(param1:int = 0) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Vector.<String> = m_typeVec;
         m_txtCurPage.text = param1 + 1 + "/" + m_totalPage;
         var _loc3_:int = 0;
         var _loc6_:int = param1 * 8;
         var _loc2_:int = param1 * 8 + 8 - 1;
         _loc5_ = _loc6_;
         while(_loc5_ <= _loc2_)
         {
            if(_loc5_ < _loc4_.length)
            {
               m_typeItemVec[_loc3_].type = _loc4_[_loc5_];
            }
            else
            {
               m_typeItemVec[_loc3_].type = "";
            }
            _loc3_++;
            _loc5_++;
         }
      }
      
      protected function onNextPage(param1:MouseEvent) : void
      {
         m_curPage = m_curPage + 1;
         if(m_curPage + 1 > m_totalPage)
         {
            m_curPage %= m_totalPage;
         }
         updatePage(m_curPage);
      }
      
      protected function onLastPage(param1:MouseEvent) : void
      {
         m_curPage = m_curPage - 1;
         if(m_curPage < 0)
         {
            m_curPage = m_totalPage - 1;
         }
         updatePage(m_curPage);
      }
   }
}

