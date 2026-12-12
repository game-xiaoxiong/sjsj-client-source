package ui.masterApprentice
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.text.F_label;
   
   public class ApprenticeListPanel extends CommonWindow
   {
      
      private var m_btnShop:SimpleButton;
      
      private var m_btnRefresh:SimpleButton;
      
      private var m_btnEdit:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_gridVec:Vector.<ApprenticeListGrid>;
      
      private var m_txtDecalation:F_label;
      
      private var m_txtLength:F_label;
      
      private var m_mcTips:MovieClip;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_selectedIndex:int;
      
      private var m_list:Array = [];
      
      public function ApprenticeListPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:ApprenticeListGrid = null;
         var _loc1_:int = 0;
         _loc1_ = 0;
         super.abs_initChildrenName();
         m_mainView.y = 30;
         m_mainView.x = 113;
         m_txtDecalation = new F_label(m_mainView["fla_txtDecalation"]);
         m_txtLength = new F_label(m_mainView["fla_txtlength"]);
         m_btnShop = m_mainView["fla_btnShop"];
         m_btnRefresh = m_mainView["fla_mcList"]["fla_btnRefresh"];
         m_btnEdit = m_mainView["fla_btnEdit"];
         m_mcTips = m_mainView["fla_mcTips"];
         m_btnEdit.addEventListener("click",onEditClick);
         m_btnShop.addEventListener("click",onShopClick);
         m_btnRefresh.addEventListener("click",onRefreshClick);
         m_gridVec = new Vector.<ApprenticeListGrid>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            _loc2_ = new ApprenticeListGrid(_loc1_,m_mainView["fla_mcList"]["fla_mcItem" + _loc1_]);
            m_gridVec.push(_loc2_);
            _loc1_++;
         }
         m_checkboxGroup = new F_checkBoxGroup();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_checkboxGroup.pushCheckBoxMc(m_mainView["fla_checkBox" + _loc1_] as MovieClip);
            _loc1_++;
         }
         m_checkboxGroup.selectLimit = 1;
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
         update();
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_checkboxGroup.firstSelectedItem());
         if(_loc2_ != m_selectedIndex)
         {
            if(_loc2_ == 1 && MasterApprenticeControl.getInstance().declaration == "")
            {
               PromptControl.getInstance().autoDestroyText("收徒宣言不能为空");
               this.updateDeclarationInfo();
               return;
            }
            MasterApprenticeSend.sendReleaseDeclaration(_loc2_);
         }
      }
      
      private function onEditClick(param1:MouseEvent) : void
      {
         MasterApprenticeControl.getInstance().openEditPanel();
      }
      
      private function onShopClick(param1:MouseEvent) : void
      {
         MasterApprenticeControl.getInstance().openShopPanel();
      }
      
      private function onRefreshClick(param1:MouseEvent) : void
      {
         MasterApprenticeSend.requestGetApprenticeList(1);
      }
      
      private function update() : void
      {
         updateDeclarationInfo();
         updateApprenticeList(this.m_list);
      }
      
      public function updateDeclarationInfo() : void
      {
         if(this.m_mainView)
         {
            this.m_txtDecalation.text = MasterApprenticeControl.getInstance().declaration;
            this.m_txtLength.text = this.m_txtDecalation.text.length + "/25";
            m_selectedIndex = MasterApprenticeControl.getInstance().isRelease;
            if(m_selectedIndex > 0)
            {
               m_checkboxGroup.selectItem(m_selectedIndex);
            }
            else
            {
               m_checkboxGroup.cleanSelected();
            }
         }
      }
      
      public function updateApprenticeList(param1:Array) : void
      {
         var _loc2_:MasterApprenticeData = null;
         var _loc4_:ApprenticeListGrid = null;
         var _loc3_:int = 0;
         this.m_list = param1;
         if(this.m_mainView)
         {
            _loc3_ = 0;
            while(_loc3_ < this.m_gridVec.length)
            {
               _loc4_ = this.m_gridVec[_loc3_];
               _loc2_ = param1[_loc3_];
               _loc4_.setData(_loc2_);
               _loc3_++;
            }
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "MasterApprentice_Res";
         mainViewClass = "SJ_ApprenticeList_Mc";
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
      }
      
      override protected function updateWhenShow() : void
      {
         this.m_mcTips.visible = MasterApprenticeControl.getInstance().doAction == 0 || MasterApprenticeControl.getInstance().doAction == 2;
         this.m_btnRefresh.visible = MasterApprenticeControl.getInstance().doAction == 1 || MasterApprenticeControl.getInstance().doAction == 3;
         super.updateWhenShow();
      }
   }
}

