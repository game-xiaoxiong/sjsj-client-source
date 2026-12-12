package func.handBook.ui.soulInfo
{
   import control.JumpToModuleControl;
   import control.data.DataBackpackControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.handBook.HandBookModule;
   import func.handBook.ui.soulCollect.HandBookCollectControl;
   import net.protocol.handBook.Send;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class HandBookOneTaskItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_soulId:int;
      
      private var m_btnGO:F_button;
      
      private var m_mcFinish:MovieClip;
      
      private var m_textDescribe:F_label;
      
      public function HandBookOneTaskItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_btnGO = new F_button(m_content["fla_btnGO"] as SimpleButton);
         m_btnGO.addEventListener("click",onGo);
         m_mcFinish = m_content["fla_mcFinish"];
         m_textDescribe = new F_label(m_content["fla_textDescribe"] as TextField);
         var _loc1_:HandBookSoulRewardData = HandBookCollectControl.getInstance().getSoulRewardByIndex(m_index);
         m_textDescribe.text = _loc1_.Description;
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         var _loc2_:HandBookSoulRewardData = HandBookCollectControl.getInstance().getSoulRewardByIndex(m_index);
         if(DataBackpackControl.getInstance().getEmptyStationCount() < 1)
         {
            PromptControl.getInstance().autoDestroyText("你的背包已经满了，请整理后再来吧");
            return;
         }
         Send.requestSoulRewardHandler(m_soulId,m_index);
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         switch(m_index - 1)
         {
            case 0:
               _loc2_ = JumpToModuleControl.jumpToCatchSoul(m_soulId);
               break;
            case 1:
               _loc2_ = JumpToModuleControl.jumpToCatchSoul(m_soulId);
               break;
            case 2:
               _loc2_ = JumpToModuleControl.jumpToHunterSoul(m_soulId);
               break;
            case 3:
               _loc2_ = JumpToModuleControl.jumpToHunterSoul(m_soulId);
               break;
            case 4:
               _loc2_ = JumpToModuleControl.jumpToHunterSoul(m_soulId);
         }
         if(_loc2_)
         {
            HandBookModule.getInstance().closePanel();
         }
      }
      
      public function set status(param1:int) : void
      {
         switch(param1)
         {
            case 0:
            case 1:
               m_btnGO.visible = true;
               m_mcFinish.visible = false;
               break;
            case 2:
               m_btnGO.visible = false;
               m_mcFinish.visible = true;
               break;
            case 3:
               m_btnGO.visible = false;
               m_mcFinish.visible = true;
         }
      }
      
      public function set soulId(param1:int) : void
      {
         m_soulId = param1;
      }
   }
}

