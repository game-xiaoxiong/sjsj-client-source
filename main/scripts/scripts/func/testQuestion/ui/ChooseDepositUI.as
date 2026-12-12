package func.testQuestion.ui
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.testQuestion.TestQuestionControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.tip.F_itemTip;
   import uiComponent.window.F_window;
   import wx.events.ItemClickEvent;
   
   public class ChooseDepositUI extends F_window
   {
      
      private var m_payBtnVec:Vector.<DepositBtn>;
      
      private var m_tabBar:F_tabBar;
      
      private var m_buttonTip:F_itemTip;
      
      private var m_buttonStart:F_button;
      
      private var m_curDeposit:int;
      
      public function ChooseDepositUI(param1:MovieClip)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         this.hasMask = true;
         this.m_resourceList = ["TestQuestion"];
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_buttonTip = new F_itemTip(m_mainView["fla_mcConfirm"] as MovieClip);
         m_buttonStart = new F_button(m_mainView["fla_mcConfirm"]["fla_btnConfirm"] as SimpleButton);
         m_tabBar = new F_tabBar();
         m_payBtnVec = new Vector.<DepositBtn>();
         _loc1_ = 1;
         while(_loc1_ <= 1)
         {
            m_payBtnVec.push(new DepositBtn(m_mainView["fla_mcPay" + _loc1_] as MovieClip));
            m_tabBar.pushSimpleBtn(m_payBtnVec[_loc1_ - 1].m_selectBtn);
            _loc1_++;
         }
         m_buttonTip.tipContent = "押金越多，收获越多哦~";
         m_buttonStart.addEventListener("click",onStartClicked);
         m_tabBar.addClickListener(onSwitchTab);
         init();
         super.createChildren();
      }
      
      override protected function startLoad() : void
      {
         this.m_startLoad = true;
         this.onLoadingCompleted();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.init();
      }
      
      private function init() : void
      {
         var _loc1_:int = 0;
         m_tabBar.clearSelectItem();
         m_buttonStart.enabled = false;
         var _loc2_:Vector.<int> = TestQuestionControl.getInstance().m_curDeposit;
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_payBtnVec[_loc1_].m_goldNum = _loc2_[_loc1_];
            _loc1_++;
         }
      }
      
      private function onStartClicked(param1:MouseEvent) : void
      {
         TestQuestionControl.getInstance().startToTest(m_tabBar.selectIndex,m_curDeposit,this.hide);
      }
      
      private function onSwitchTab(param1:ItemClickEvent) : void
      {
         m_curDeposit = m_payBtnVec[m_tabBar.selectIndex - 1].m_goldNum;
         m_buttonStart.enabled = true;
      }
   }
}

