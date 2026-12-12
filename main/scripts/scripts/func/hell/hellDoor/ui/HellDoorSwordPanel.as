package func.hell.hellDoor.ui
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.passData.PassData;
   import event.GameEvent;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.hell.hellDoor.HellDoorControl;
   import func.hell.hellDoor.data.HellDoorData;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   
   public class HellDoorSwordPanel extends CommonWindow
   {
      
      private var m_btnStart:SimpleButton;
      
      private var m_btnShilian:SimpleButton;
      
      private var m_btnFengyin:SimpleButton;
      
      private var m_txtNum:F_label;
      
      private var m_txtLeaveTime:F_label;
      
      private var m_funcData:HellDoorData;
      
      private var m_swordUI:SwordSubUI;
      
      public function HellDoorSwordPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_funcData = HellDoorControl.getInstance().funcData;
         m_btnFengyin = m_mainView["fla_btnFengyin"];
         m_btnShilian = m_mainView["fla_btnShilian"];
         m_btnStart = m_mainView["fla_btnStart"];
         m_btnStart.addEventListener("click",onStartClick);
         m_btnFengyin.addEventListener("click",onFengyinClick);
         m_btnShilian.addEventListener("click",onShilianClick);
         m_txtLeaveTime = new F_label(m_mainView["fla_txtTime"]);
         m_txtNum = new F_label(m_mainView["fla_txtNum"]);
         m_txtLeaveTime.bold = true;
         m_txtNum.bold = true;
         m_swordUI = new SwordSubUI(m_mainView["fla_mcSword"],this,0);
      }
      
      private function startRestoreGame() : void
      {
         if(m_funcData.swordGhostNum > 0)
         {
            m_swordUI.startRestoreGame();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("你没有玲珑玄铁");
         }
      }
      
      private function onShilianClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(GameData.g_comPassList.getPassComCount(197501));
         var _loc3_:PassData = GameData.g_passKeyBox.getValue(197501);
         if(_loc3_)
         {
            m_txtNum.text = m_funcData.swordGhostNum.toString();
            if(_loc3_.cycleCount - _loc2_ <= 0)
            {
               PromptControl.getInstance().autoDestroyText("你今天进入这个副本的次数太多了，请明天再来");
               return;
            }
            this.hide();
            RoomControl.getInstance().requestAccessToOnePass(197501);
            Global.g_NetEvents.addEventListener("GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS",exitToWorld);
            return;
         }
      }
      
      protected function exitToWorld(param1:GameEvent) : void
      {
         HellDoorControl.getInstance().clickKingdomStuff();
         Global.g_NetEvents.removeEventListener("GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS",exitToWorld);
      }
      
      private function onFengyinClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         this.hide();
         if(GameData.me.level <= 20)
         {
            _loc2_ = 225222;
         }
         else if(GameData.me.level > 20 && GameData.me.level <= 50)
         {
            _loc2_ = 225524;
         }
         else
         {
            _loc2_ = 225826;
         }
         AdventureMapContorl.getInstance().openToPass(_loc2_);
      }
      
      public function onStartClick(param1:MouseEvent = null) : void
      {
         var _loc3_:String = "协助周泰修复轩辕剑，用锤子敲击剑身上的光点，全部点中有惊喜";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"规则说明",4);
         _loc2_.yesLabel = "废话太多";
         _loc2_.noLabel = "容我查下攻略";
         _loc2_.tipContent = "每次敲打都会消耗掉所有的玲珑玄铁";
         _loc2_.yesCallBack = startRestoreGame;
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "HellDoor";
         mainViewClass = "HellDoor_Sword_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         var _loc1_:int = int(GameData.g_comPassList.getPassComCount(197501));
         var _loc2_:PassData = GameData.g_passKeyBox.getValue(197501);
         if(_loc2_)
         {
            m_txtNum.text = m_funcData.swordGhostNum.toString();
            if(_loc2_.cycleCount - _loc1_ > 0)
            {
               m_txtLeaveTime.text = (_loc2_.cycleCount - _loc1_).toString();
            }
            else
            {
               m_txtLeaveTime.text = "0";
            }
         }
         m_swordUI.updateSwordProgress(m_funcData.swordStep,211);
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

