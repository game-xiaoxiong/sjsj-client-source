package func.sevenDay
{
   import control.prompt.PromptWindowControl;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   
   public class SevenDayPanel extends CommonWindow
   {
      
      private var m_btnReward:SimpleButton;
      
      private var m_mcVec:Vector.<SevenDayItem>;
      
      public function SevenDayPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnReward = m_mainView["fla_btnReward"];
         m_btnReward.addEventListener("click",onGetReward);
         m_mcVec = new Vector.<SevenDayItem>();
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            m_mcVec.push(new SevenDayItem(m_mainView["fla_mcItem" + (_loc1_ - 1)],_loc1_));
            _loc1_++;
         }
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         var evt:MouseEvent = param1;
         var onOk:* = function():void
         {
            SevenDaySend.requestBuy();
         };
         var _str:String = "是否花费398元宝自动解锁高级奖励？";
         var _prompt:PromptMsgCanCallBack = new PromptMsgCanCallBack(_str,"提示",2,onOk);
         _prompt.yesLabel = "确定";
         _prompt.noLabel = "取消";
         PromptWindowControl.getInstance().prompt(_prompt);
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_btnReward.visible = !SevenDayControl.getInstance().m_isUnLock;
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            m_mcVec[_loc1_ - 1].update();
            _loc1_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SevenDayPanel";
         mainViewClass = "SJ_SevenDayPanel_Main";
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
   }
}

