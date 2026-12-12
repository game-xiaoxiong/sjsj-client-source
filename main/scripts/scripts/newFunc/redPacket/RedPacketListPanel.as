package newFunc.redPacket
{
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   
   public class RedPacketListPanel extends CommonWindow
   {
      
      private var m_vecTabBtn:Vector.<F_button>;
      
      private var m_sendListPanel:RedPacketSendList;
      
      private var m_getListPanel:RedPacketGetList;
      
      private var m_tabIndex:int = 0;
      
      public var openIndex:int;
      
      public function RedPacketListPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         this.m_mainView.x = 220;
         this.m_mainView.y = 15;
         this.m_sendListPanel = new RedPacketSendList(this.m_mainView["fla_mcSendList"]);
         this.m_getListPanel = new RedPacketGetList(this.m_mainView["fla_mcRedPacketList"]);
         this.m_sendListPanel.visible = false;
         m_vecTabBtn = new Vector.<F_button>();
         _loc1_ = 1;
         while(_loc1_ < 3)
         {
            m_vecTabBtn.push(new F_button(m_mainView["fla_btnTab" + _loc1_]));
            m_vecTabBtn[_loc1_ - 1].index = _loc1_;
            m_vecTabBtn[_loc1_ - 1].addEventListener("click",OnBtnTabClicked);
            _loc1_++;
         }
         this.switchTab(openIndex);
      }
      
      private function OnBtnTabClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         if(this.m_tabIndex != _loc2_.index)
         {
            switchTab(_loc2_.index);
         }
      }
      
      public function switchTab(param1:int) : void
      {
         if(this.m_mainView)
         {
            for each(var _loc2_:F_button in m_vecTabBtn)
            {
               _loc2_.selected = false;
            }
            if(this.m_tabIndex != param1)
            {
               this.m_tabIndex = param1;
               this.m_getListPanel.visible = this.m_tabIndex == 1;
               this.m_sendListPanel.visible = this.m_tabIndex == 2;
            }
            m_vecTabBtn[this.m_tabIndex - 1].selected = true;
            this.refreshView();
         }
      }
      
      public function refreshView() : void
      {
         switch(this.m_tabIndex - 1)
         {
            case 0:
               this.m_getListPanel.refresh();
               break;
            case 1:
               RedPacketSend.requestSendList();
         }
      }
      
      public function refreshGetListData() : void
      {
         this.m_getListPanel.refresh();
      }
      
      public function refreshSendListData(param1:Array) : void
      {
         this.m_sendListPanel.refresh(param1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "RedPacket";
         mainViewClass = "RedPacketListPanel";
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override public function show() : void
      {
         super.show();
         this.switchTab(this.openIndex);
      }
   }
}

