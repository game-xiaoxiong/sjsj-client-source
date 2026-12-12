package func.pumpkinCity.ui.vote
{
   import control.DelayManage;
   import control.TimeManage;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import func.rewardBubble.RewardBubbleControl;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class VoteItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_txtTodayVote:F_label;
      
      private var m_btnVote:SimpleButton;
      
      private var m_mcTips:F_itemTip;
      
      private var m_mcThank:MovieClip;
      
      private var m_txtThank:F_label;
      
      private var m_time:int = 10;
      
      private var m_timeEx:int = 20;
      
      public function VoteItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_btnVote = m_content["fla_btnVote"];
         m_btnVote.addEventListener("click",onClick);
         m_txtTodayVote = new F_label(m_content["fla_txtVote"]);
         m_mcTips = new F_itemTip(m_content["fla_mcTips"]);
         m_mcThank = m_content["fla_mcBubble"];
         m_mcThank.visible = false;
         m_txtThank = new F_label(m_mcThank["fla_txtThank"]);
         m_txtThank.bold = true;
         switch(m_index - 1)
         {
            case 0:
               m_txtThank.text = "若我成为战鬼王，整个神州将成为死神杀戮的地狱！";
               break;
            case 1:
               m_txtThank.text = "亲，通通把手里的票票砸给我吧，投一票香一个哦~";
               break;
            case 2:
               m_txtThank.text = "听我镰刀清响，随梦魇踏遍神州大陆。";
               break;
            case 3:
               m_txtThank.text = "除了小渊之外……心里有了其他在意的人……";
         }
         m_mcTips.tipContent = "当前票数";
         updateVote();
         TimeManage.getInstance().add(1000,updateVote);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
      }
      
      public function startTick() : void
      {
         updateVote();
         TimeManage.getInstance().add(1000,updateVote);
      }
      
      public function stopTick() : void
      {
         TimeManage.getInstance().remove(updateVote);
      }
      
      public function updateBtn() : void
      {
      }
      
      private function countCurVoteNum(param1:int) : int
      {
         return -1;
      }
      
      private function updateVote() : void
      {
         m_txtTodayVote.text = countCurVoteNum(m_index).toString();
      }
      
      public function afterVoteNormal() : void
      {
         if(m_index == 2)
         {
            m_txtThank.text = "亲，通通把手里的票票砸给我吧，投一票香一个哦~";
         }
         m_mcThank.visible = true;
         tanReward();
         DelayManage.getInstance().doDelay(1500,hideTitle);
      }
      
      private function tanReward() : void
      {
         m_time = m_time - 1;
         if(m_time < 0)
         {
            m_time = 10;
            PromptControl.getInstance().autoDestroyText("你获得了50个鬼币");
            return;
         }
         var _loc1_:Point = m_content.localToGlobal(new Point(m_btnVote.x,m_btnVote.y));
         RewardBubbleControl.getInstance().addBubble(30136,5,_loc1_,1);
         DelayManage.getInstance().doDelay(100,tanReward);
      }
      
      public function afterVoteCrit() : void
      {
         m_txtThank.text = "我知道你是天命小武将，偷偷收下这份大礼，别被人发现哦~";
         m_mcThank.visible = true;
         tanRewardEx();
         DelayManage.getInstance().doDelay(1500,hideTitle);
      }
      
      private function hideTitle() : void
      {
         m_mcThank.visible = false;
      }
      
      private function tanRewardEx() : void
      {
         m_timeEx = m_timeEx - 1;
         if(m_timeEx < 0)
         {
            m_timeEx = 20;
            PromptControl.getInstance().autoDestroyText("你获得了100个鬼币");
            return;
         }
         var _loc1_:Point = m_content.localToGlobal(new Point(m_btnVote.x,m_btnVote.y));
         RewardBubbleControl.getInstance().addBubble(30136,5,_loc1_,1);
         DelayManage.getInstance().doDelay(100,tanRewardEx);
      }
   }
}

