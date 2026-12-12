package newFunc.MoringStar
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import newFunc.beastWordMap.BeastWorldSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   
   public class MoringStarPanel extends CommonWindow
   {
      
      private var m_btnOpenStory:SimpleButton;
      
      private var m_mcStory:MovieClip;
      
      private var m_btnStoryClose:SimpleButton;
      
      private var m_btnReward:SimpleButton;
      
      public function MoringStarPanel()
      {
         super();
      }
      
      private static function onReward1() : void
      {
         BeastWorldSend.requestMoringStarReward();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnOpenStory = m_mainView["fla_btnOpenStory"];
         m_btnOpenStory.addEventListener("click",onStory);
         m_mcStory = m_mainView["fla_mcStory"];
         m_mcStory.visible = false;
         m_btnStoryClose = m_mainView["fla_mcStory"]["fla_btnClose"];
         m_btnStoryClose.addEventListener("click",onStoryClose);
         m_btnReward = m_mainView["fla_btnReward"];
         m_btnReward.addEventListener("click",onReward);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "MoringStart";
         mainViewClass = "MoringStartPanel";
      }
      
      private function onStory(param1:MouseEvent) : void
      {
         m_mcStory.visible = true;
      }
      
      private function onStoryClose(param1:MouseEvent) : void
      {
         m_mcStory.visible = false;
      }
      
      private function onReward(param1:MouseEvent) : void
      {
         var _loc3_:PropBaseData = GameData.g_propList.getProp(18404);
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack("恭喜您获得彩蛋小礼品：幸运升级丹*1","提示",1,onReward1);
         _loc2_.yesLabel = "领取";
         _loc2_.pustProp(_loc3_);
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
   }
}

