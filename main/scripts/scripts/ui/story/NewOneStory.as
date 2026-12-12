package ui.story
{
   import cfg.Global;
   import control.player.RoleMonsterControl;
   import control.vibrate.VibrateControl;
   import data.GameData;
   import data.ServerList;
   import flash.events.Event;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class NewOneStory
   {
      
      private var m_storyId:int;
      
      private var m_stepId:int;
      
      private var m_dialogPanel:NewStoryDialogPanel;
      
      private var m_condition:NewStoryCondition;
      
      private var m_swfPlay:NewStoryMovie;
      
      private var m_storyPanel:StoryStepPanel;
      
      private var m_currentData:NewStoryDialogData;
      
      private var m_specialArr:Array;
      
      public function NewOneStory()
      {
         super();
         this.m_dialogPanel = new NewStoryDialogPanel();
         m_condition = new NewStoryCondition();
      }
      
      public function startStory(param1:int) : void
      {
         this.m_storyId = param1;
         this.m_stepId = 1;
         showCurrentStep();
      }
      
      private function initSpecial() : void
      {
         var _loc5_:String = null;
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         m_specialArr = [];
         if(!m_currentData)
         {
            return;
         }
         var _loc1_:Array = this.m_currentData.special.split(";");
         for each(_loc5_ in _loc1_)
         {
            _loc3_ = _loc5_.split(":");
            m_specialArr[_loc3_[0]] = _loc3_[1];
         }
         if(int(this.m_specialArr["hideMonster"]) != 0)
         {
            RoleMonsterControl.getInstance().hideAllMonster();
         }
         if(int(this.m_specialArr["shake"]) != 0)
         {
            _loc2_ = int(this.m_specialArr["shakeType"]);
            _loc4_ = int(this.m_specialArr["shakeDelay"]);
            if(_loc2_ == 0)
            {
               _loc2_ = 12;
            }
            VibrateControl.getInstance().addVibrateByCFGID(-1,Global.g_SceneManager,_loc2_,_loc4_);
         }
      }
      
      private function onDialogComplete(param1:Event) : void
      {
         this.stepComplete();
      }
      
      private function onConditionComplete(param1:Event) : void
      {
         this.stepComplete();
      }
      
      private function onSwfOver(param1:String) : void
      {
         this.stepComplete();
      }
      
      private function stepComplete() : void
      {
         if(int(this.m_specialArr["event"]) != 0)
         {
            NewStoryModule.getInstance().checkEvent(int(this.m_specialArr["event"]));
         }
         StoryAnimationControl.getInstance().clear();
         RoleMonsterControl.getInstance().showAllMonster();
         this.m_stepId++;
         showCurrentStep();
      }
      
      private function showCurrentStep() : void
      {
         var _loc1_:Boolean = false;
         m_currentData = NewStoryDataControl.getInstance().getStoryStep(this.m_storyId,this.m_stepId);
         this.initSpecial();
         if(m_currentData)
         {
            if(m_currentData.type == 1)
            {
               this.m_dialogPanel.dialogData = m_currentData;
               if(!this.m_dialogPanel.isPopUp)
               {
                  m_dialogPanel.addEventListener("complete",onDialogComplete);
                  Global.g_LocalEvents.addEventListener("JUMP_OVER",onStoryJumpOver);
               }
               m_dialogPanel.show();
            }
            else if(m_currentData.type == 2)
            {
               m_dialogPanel.hide();
               m_dialogPanel.removeEventListener("complete",onDialogComplete);
               Global.g_LocalEvents.removeEventListener("JUMP_OVER",onStoryJumpOver);
               this.m_condition.addEventListener("complete",onConditionComplete);
               this.m_condition.data = m_currentData;
            }
            else if(m_currentData.type == 3)
            {
               m_dialogPanel.hide();
               m_dialogPanel.removeEventListener("complete",onDialogComplete);
               Global.g_LocalEvents.removeEventListener("JUMP_OVER",onStoryJumpOver);
               _loc1_ = m_currentData.headDir == -1;
               this.m_swfPlay = new NewStoryMovie(this.m_currentData.speakerName,onSwfOver,_loc1_,this.m_currentData.headX,this.m_currentData.headY,1);
               m_swfPlay.show();
            }
            else if(m_currentData.type == 4)
            {
               m_dialogPanel.hide();
               m_dialogPanel.removeEventListener("complete",onDialogComplete);
               Global.g_LocalEvents.removeEventListener("JUMP_OVER",onStoryJumpOver);
               this.m_storyPanel = StoryStepPanel.createPanel(int(this.m_specialArr["panel"]));
               this.m_storyPanel.addEventListener("SWF_OVER",onSwfOver);
               this.m_storyPanel.show();
            }
            if(this.m_currentData)
            {
               if(this.m_currentData.animationArr != "")
               {
                  StoryAnimationControl.getInstance().play(this.m_currentData.animationArr);
               }
               if(this.m_currentData.skillAnimation != "")
               {
                  StoryAnimationControl.getInstance().playSkill(this.m_currentData.skillAnimation);
               }
            }
         }
         else
         {
            m_dialogPanel.hide();
            m_dialogPanel.removeEventListener("complete",onDialogComplete);
            Global.g_LocalEvents.removeEventListener("JUMP_OVER",onStoryJumpOver);
            PromptControl.getInstance().debugText("故事剧情[" + this.m_storyId + "]结束！");
            Global.g_LocalEvents.dispatchEvent(new NewStoryEvent("STORY_OVER",this.m_storyId));
         }
         this.checkPlayStory();
      }
      
      private function checkPlayStory() : void
      {
         if(!m_currentData || this.m_currentData.type == 2 && this.m_currentData.tipType != 3)
         {
            NewStoryDataControl.getInstance().playStory = false;
         }
         else
         {
            NewStoryDataControl.getInstance().playStory = true;
         }
         RoleInfoManager.showRockingBar();
      }
      
      public function clear() : void
      {
         if(this.m_dialogPanel)
         {
            m_dialogPanel.removeEventListener("complete",onDialogComplete);
            m_dialogPanel.hide();
         }
         Global.g_LocalEvents.removeEventListener("JUMP_OVER",onStoryJumpOver);
         if(this.m_condition)
         {
            this.m_condition.clear();
         }
         if(this.m_swfPlay)
         {
            this.m_swfPlay.destroy();
            this.m_swfPlay = null;
         }
         RoleMonsterControl.getInstance().showAllMonster();
         this.m_stepId = 1;
      }
      
      public function onStoryJumpOver(param1:NewStoryEvent) : void
      {
         var _loc2_:Array = null;
         StoryAnimationControl.getInstance().clear();
         if(this.m_currentData && m_currentData.storyId == int(param1.Parameter))
         {
            if(this.m_currentData.jumpStep == 0)
            {
               throw new Error("没有配置要跳到的剧情步骤");
            }
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "storyId":m_currentData.storyId
            });
            ReportLogUtils.send(_loc2_,"receiveJumpStory");
            this.m_stepId = this.m_currentData.jumpStep;
            showCurrentStep();
         }
      }
   }
}

