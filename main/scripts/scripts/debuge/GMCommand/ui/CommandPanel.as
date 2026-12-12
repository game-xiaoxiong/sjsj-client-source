package debuge.GMCommand.ui
{
   import debuge.GMCommand.data.CommandConfigData;
   import debuge.GMCommand.data.CommandConfigDataItem;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonMcButton;
   import ui.commonComponent.CommonWindow;
   
   public class CommandPanel extends CommonWindow
   {
      
      private static const commandItemCount:int = 8;
      
      private var m_commandIO:CommandIO;
      
      private var m_commandItemVec:Vector.<CommandItemUI> = new Vector.<CommandItemUI>();
      
      private var m_curPage:int = 0;
      
      private var m_btnLastPage:CommonMcButton;
      
      private var m_btnNextPage:CommonMcButton;
      
      private var m_totalPage:int;
      
      private var m_txtCurType:TextField;
      
      private var m_curType:String;
      
      private var m_txtCurPage:TextField;
      
      private var m_mcMoreTypeView:TypePanel;
      
      private var m_showVec:Vector.<CommandConfigDataItem>;
      
      public function CommandPanel()
      {
         super();
      }
      
      public function set curType(param1:String) : void
      {
         m_curType = param1;
         m_txtCurType.text = m_curType;
      }
      
      public function set showVec(param1:Vector.<CommandConfigDataItem>) : void
      {
         if(param1 == null)
         {
            param1 = new Vector.<CommandConfigDataItem>();
         }
         m_showVec = param1;
         m_totalPage = m_showVec.length / 8;
         if(m_showVec.length % 8 > 0)
         {
            m_totalPage += 1;
         }
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = false;
         moveable = true;
         m_barType = 2;
         layer = 10;
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_commandIO = new CommandIO(m_mainView["fla_mcIO"]);
         _loc1_ = 1;
         while(_loc1_ <= 8)
         {
            m_commandItemVec.push(new CommandItemUI(m_mainView["fla_mcCmdItem" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_btnLastPage = new CommonMcButton(m_mainView["fla_btnLastPage"]);
         m_btnLastPage.addEventListener("click",onLastPage);
         m_btnNextPage = new CommonMcButton(m_mainView["fla_btnNextPage"]);
         m_btnNextPage.addEventListener("click",onNextPage);
         m_mcMoreTypeView = new TypePanel(m_mainView["fla_mcMoreTypePanel"]);
         m_txtCurType = m_mainView["fla_txtCurType"];
         showVec = CommandConfigData.getInstance().getTypeItem("默认");
         m_txtCurPage = m_mainView["fla_txtCurPage"];
      }
      
      private function hideCloseBtn(param1:MouseEvent) : void
      {
         m_closeBtn.alpha = 0.4;
      }
      
      protected function showCloseBtn(param1:MouseEvent) : void
      {
         m_closeBtn.alpha = 1;
      }
      
      protected function onNextPage(param1:MouseEvent) : void
      {
         if(m_totalPage <= 0)
         {
            return;
         }
         m_curPage = m_curPage + 1;
         if(m_curPage + 1 > m_totalPage)
         {
            m_curPage %= m_totalPage;
         }
         updatePage(m_curPage);
      }
      
      protected function onLastPage(param1:MouseEvent) : void
      {
         if(m_totalPage <= 0)
         {
            return;
         }
         m_curPage = m_curPage - 1;
         if(m_curPage < 0)
         {
            m_curPage = m_totalPage - 1;
         }
         updatePage(m_curPage);
      }
      
      public function updatePage(param1:int = 0) : void
      {
         var _loc5_:int = 0;
         m_curPage = param1;
         var _loc4_:Vector.<CommandConfigDataItem> = m_showVec;
         m_txtCurPage.text = (m_curPage + 1 > m_totalPage ? m_totalPage : m_curPage + 1).toString() + "/" + m_totalPage;
         var _loc3_:int = 0;
         var _loc6_:int = param1 * 8;
         var _loc2_:int = param1 * 8 + 8 - 1;
         _loc5_ = _loc6_;
         while(_loc5_ <= _loc2_)
         {
            if(_loc5_ < _loc4_.length)
            {
               m_commandItemVec[_loc3_].configId = _loc4_[_loc5_].id;
            }
            else
            {
               m_commandItemVec[_loc3_].configId = -1;
            }
            _loc3_++;
            _loc5_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "CommandPanel";
         mainViewClass = "CommandPanel_MainView_Mc";
         moveable = true;
      }
      
      override public function show() : void
      {
         super.show();
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         updatePage(0);
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
      }
      
      public function setInputText(param1:String) : void
      {
         m_commandIO.setInputText(param1);
      }
      
      public function setOutputText(param1:String) : void
      {
         m_commandIO.setOutputText(param1);
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         this.startDrag();
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         this.stopDrag();
      }
   }
}

