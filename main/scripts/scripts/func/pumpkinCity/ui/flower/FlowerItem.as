package func.pumpkinCity.ui.flower
{
   import control.DelayManage;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import func.pumpkinCity.PumpkinCityModule;
   import func.pumpkinCity.data.PumpkinCityData;
   import func.rewardBubble.RewardBubbleControl;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import utils.DisplayObjectUtils;
   
   public class FlowerItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcProgress:MovieClip;
      
      private var m_txtProgress:F_label;
      
      private var m_mcBubble:MovieClip;
      
      private var m_btnFlower:SimpleButton;
      
      private var m_txtThank:F_label;
      
      private var m_mcCrit:MovieClip;
      
      private var m_mcFlowerEnough:MovieClip;
      
      private var m_mcSanhua:MovieClip;
      
      private var m_funcData:PumpkinCityData;
      
      private var m_isHuaing:Boolean = false;
      
      private var m_time:int = 10;
      
      private var m_timeEx:int = 20;
      
      public function FlowerItem(param1:MovieClip, param2:int)
      {
         super();
         m_funcData = PumpkinCityModule.getInstance().getFuncData();
         m_content = param1;
         m_index = param2;
         m_mcBubble = m_content["fla_mcBubble"];
         m_mcSanhua = m_content["fla_mcSanhua"];
         DisplayObjectUtils.stopAndResetMovieClip(m_mcSanhua);
         m_mcSanhua.visible = false;
         m_mcCrit = m_content["fla_mcCrit"];
         m_mcCrit.visible = false;
         m_mcFlowerEnough = m_content["fla_mcFlowerEnough"];
         m_mcFlowerEnough.visible = false;
         m_mcBubble.visible = false;
         m_txtThank = new F_label(m_mcBubble["fla_txtThank"]);
         m_mcProgress = m_content["fla_mcProgress"];
         m_txtProgress = new F_label(m_mcProgress["fla_txtProgress"]);
         m_btnFlower = m_content["fla_btnFlower"];
         m_txtThank.bold = true;
         switch(m_index - 1)
         {
            case 0:
               m_txtThank.text = "果然还是美美的鲜花最适合花鬘了~";
               break;
            case 1:
               m_txtThank.text = "哈哈哈，战鬼王肯定是我！";
               break;
            case 2:
               m_txtThank.text = "我会好好加油的！";
         }
         m_btnFlower.addEventListener("click",onFlowerClick);
      }
      
      protected function onFlowerClick(param1:MouseEvent) : void
      {
         if(PumpkinCityModule.getInstance().checkVoteEnable())
         {
            startSanhua();
         }
         else
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("今天投票次数已用完，请明天再来");
         }
      }
      
      private function startSanhua() : void
      {
         if(m_isHuaing)
         {
            return;
         }
         m_isHuaing = true;
         DisplayObjectUtils.playMovieClip(m_mcSanhua);
         m_mcSanhua.gotoAndPlay(1);
         m_mcSanhua.visible = true;
         m_mcSanhua.addEventListener("enterFrame",onSanhua);
      }
      
      protected function onSanhua(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            DisplayObjectUtils.stopAndResetMovieClip(_loc2_);
            _loc2_.visible = false;
            PumpkinCityModule.getInstance().requestVoteSomeone(m_index);
            m_mcSanhua.removeEventListener("enterFrame",onSanhua);
            m_isHuaing = false;
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc3_:int = 20;
         var _loc2_:int = int(m_funcData.flowerInfo[m_index]);
         if(_loc2_ >= _loc3_)
         {
            m_mcFlowerEnough.visible = true;
            m_mcProgress.visible = false;
            DisplayObjectUtils.stopMovieClip(m_mcProgress);
         }
         else
         {
            _loc1_ = Math.floor(_loc2_ / _loc3_ * 9) + 1;
            m_mcProgress.gotoAndStop(_loc1_);
            m_txtProgress.text = _loc2_.toString() + "/" + _loc3_.toString();
         }
      }
      
      public function afterSuccess(param1:Boolean) : void
      {
         m_mcBubble.visible = true;
         if(param1)
         {
            PromptControl.getInstance().debugText(m_index + "暴击");
            m_mcCrit.visible = true;
            m_mcCrit.gotoAndPlay(1);
            m_mcCrit.addEventListener("enterFrame",onEnterFrame);
            if(m_index == 1)
            {
               m_txtThank.text = "我知道你是天命小武将，偷偷收下这份大礼，别被人发现哦~";
            }
         }
         else
         {
            if(m_index == 1)
            {
               m_txtThank.text = "果然还是美美的鲜花最适合花鬘了~";
            }
            PromptControl.getInstance().debugText(m_index + "普通");
            tanReward();
         }
         DelayManage.getInstance().doDelay(2000,afterBubble);
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            _loc2_.visible = false;
            tanRewardEx();
            _loc2_.removeEventListener("enterFrame",onEnterFrame);
         }
      }
      
      private function afterBubble() : void
      {
         m_mcBubble.visible = false;
      }
      
      private function tanReward() : void
      {
         m_time = m_time - 1;
         if(m_time < 0)
         {
            m_time = 10;
            PromptControl.getInstance().autoDestroyText("你获得了50个万鬼糖果");
            return;
         }
         var _loc1_:Point = m_content.localToGlobal(new Point(m_btnFlower.x,m_btnFlower.y));
         RewardBubbleControl.getInstance().addBubble(30136,5,_loc1_,1);
         DelayManage.getInstance().doDelay(100,tanReward);
      }
      
      private function hideTitle() : void
      {
         m_mcBubble.visible = false;
      }
      
      private function tanRewardEx() : void
      {
         m_timeEx = m_timeEx - 1;
         if(m_timeEx < 0)
         {
            m_timeEx = 20;
            PromptControl.getInstance().autoDestroyText("你获得了100个万鬼糖果");
            return;
         }
         var _loc1_:Point = m_content.localToGlobal(new Point(m_btnFlower.x,m_btnFlower.y));
         RewardBubbleControl.getInstance().addBubble(30136,5,_loc1_,1);
         DelayManage.getInstance().doDelay(100,tanRewardEx);
      }
   }
}

