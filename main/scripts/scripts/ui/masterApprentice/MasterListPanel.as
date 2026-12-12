package ui.masterApprentice
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   
   public class MasterListPanel extends CommonWindow
   {
      
      private var m_btnRefresh:SimpleButton;
      
      private var m_gridVec:Vector.<MasterListGrid>;
      
      private var m_mcTips:MovieClip;
      
      private var m_list:Array = [];
      
      public function MasterListPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:MasterListGrid = null;
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.y = 30;
         m_mainView.x = 113;
         m_mcTips = m_mainView["fla_mcTips"];
         m_mcTips.visible = false;
         m_btnRefresh = m_mainView["fla_mcList"]["fla_btnRefresh"];
         m_btnRefresh.addEventListener("click",onRefreshClick);
         m_gridVec = new Vector.<MasterListGrid>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            _loc2_ = new MasterListGrid(_loc1_,m_mainView["fla_mcList"]["fla_mcItem" + _loc1_]);
            m_gridVec.push(_loc2_);
            _loc1_++;
         }
         this.updateList(this.m_list);
      }
      
      private function onRefreshClick(param1:MouseEvent) : void
      {
         MasterApprenticeSend.requestGetMasterList(1);
      }
      
      public function updateList(param1:Array) : void
      {
         var _loc2_:MasterApprenticeData = null;
         var _loc4_:MasterListGrid = null;
         var _loc3_:int = 0;
         this.m_list = param1;
         if(this.m_mainView)
         {
            _loc3_ = 0;
            while(_loc3_ < this.m_gridVec.length)
            {
               _loc2_ = param1[_loc3_];
               _loc4_ = this.m_gridVec[_loc3_];
               _loc4_.setData(_loc2_);
               _loc3_++;
            }
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "MasterApprentice_Res";
         mainViewClass = "SJ_MasterList_Mc";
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
         this.m_mcTips.visible = MasterApprenticeControl.getInstance().doAction == 0 || MasterApprenticeControl.getInstance().doAction == 1;
         this.m_btnRefresh.visible = MasterApprenticeControl.getInstance().doAction == 2 || MasterApprenticeControl.getInstance().doAction == 3;
         super.updateWhenShow();
      }
   }
}

