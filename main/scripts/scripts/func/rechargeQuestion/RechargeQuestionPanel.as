package func.rechargeQuestion
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import net.protocol.vip.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   import utils.DateManage;
   
   public class RechargeQuestionPanel extends F_window
   {
      
      public static const ITEM_COUNT:int = 12;
      
      private var m_btnConfirm:F_button;
      
      private var m_itemVec:Vector.<OneSoulSelectItem>;
      
      private var m_selectedIndex:int = -1;
      
      private var m_mcMonth:MovieClip;
      
      private var m_mcMonthSmall:MovieClip;
      
      public function RechargeQuestionPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["FirstChargeQuestion"];
      }
      
      override public function show() : void
      {
         this.x = 73;
         this.y = 35;
         super.show();
      }
      
      override protected function createChildren() : void
      {
         var _loc2_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_FirstChargeQuestion_Mc") as MovieClip;
         this.m_itemVec = new Vector.<OneSoulSelectItem>();
         _loc2_ = 0;
         while(_loc2_ < 12)
         {
            this.m_itemVec.push(new OneSoulSelectItem(m_mainView["fla_mcSoul" + (_loc2_ + 1)],_loc2_));
            m_itemVec[_loc2_].addEventListener("select",onSelected);
            _loc2_++;
         }
         m_btnConfirm = new F_button(m_mainView["fla_btnConfirm"] as SimpleButton);
         m_btnConfirm.addEventListener("click",onConfirm);
         m_mcMonth = m_mainView["fla_mcMonth"];
         m_mcMonthSmall = m_mainView["fla_mcMonthSmall"];
         var _loc1_:int = int(DateManage.getInstance().getCheckedTime().monthUTC);
         var _loc3_:int = (_loc1_ + 1) % 12 + 1;
         m_mcMonth.gotoAndStop(_loc3_);
         m_mcMonthSmall.gotoAndStop(_loc3_);
         super.createChildren();
      }
      
      private function onSelected(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = (param1.target as OneSoulSelectItem).index;
         _loc3_ = 0;
         while(_loc3_ < 12)
         {
            if(_loc3_ == _loc2_)
            {
               m_itemVec[_loc3_].selected = true;
            }
            else
            {
               m_itemVec[_loc3_].selected = false;
            }
            _loc3_++;
         }
         m_selectedIndex = _loc2_;
      }
      
      private function onConfirm(param1:Event) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         if(m_selectedIndex < 0)
         {
            PromptControl.getInstance().autoDestroyText("请先选择一个武魂");
         }
         else
         {
            _loc2_ = new PromptMsgCanCallBack("感谢您的参与，我们会根据投票结果决定下月的首充赠送武魂","提示");
            _loc2_.yesLabel = "我知道了";
            PromptWindowControl.getInstance().prompt(_loc2_);
            Send.sendResearch(3,[{
               "type":0,
               "answer":m_selectedIndex
            }]);
            RechargeQuestionModule.getInstance().closePanel(false);
         }
      }
      
      override public function windowClose() : void
      {
         RechargeQuestionModule.getInstance().closePanel(true);
      }
   }
}

