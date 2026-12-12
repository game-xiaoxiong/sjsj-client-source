package ui.story
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import flash.utils.Dictionary;
   import func.leavePassGuide.LeavePassGuideControl;
   import module.ModuleWithProgressBar;
   import newFunc.beastWordMap.BeastWorldSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.newTower.NewTowerControl;
   import utils.HashMap;
   
   public class NewStoryModule extends ModuleWithProgressBar
   {
      
      private static var g_instance:NewStoryModule;
      
      private var m_storyId:int;
      
      private var m_toBeOpen:Boolean;
      
      private var m_adventureStoryMap:HashMap;
      
      private var storyMovie:NewStoryMovie;
      
      private var m_storyAnimationDic:Dictionary = new Dictionary();
      
      public function NewStoryModule()
      {
         super();
         if(g_instance)
         {
            throw new Error("NewStoryModule是单例");
         }
         this.m_barType = 1;
         m_adventureStoryMap = new HashMap();
         Global.g_LocalEvents.addEventListener("STORY_OVER",onStoryOver);
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
      }
      
      public static function getInstance() : NewStoryModule
      {
         if(!g_instance)
         {
            g_instance = new NewStoryModule();
         }
         return g_instance;
      }
      
      public function get curStoryId() : int
      {
         return m_storyId;
      }
      
      public function startStory(param1:int = 0, param2:Function = null, param3:int = 0) : void
      {
         var _loc4_:NewOneStory = null;
         if(param1 != 0)
         {
            m_storyId = param1;
         }
         if(!NewStoryDataControl.getInstance().getStoryStepArr(m_storyId))
         {
            return;
         }
         if(param2 != null)
         {
            Global.g_LocalEvents.addEventListener("STORY_OVER",param2);
         }
         if(!this.m_isComplete)
         {
            this.m_toBeOpen = true;
            if(!this.m_isLoading)
            {
               this.startLoading();
            }
         }
         else
         {
            this.m_toBeOpen = false;
            if(NewStoryDataControl.getInstance().getStoryStepArr(m_storyId))
            {
               if(this.m_adventureStoryMap.containsKey(m_storyId))
               {
                  _loc4_ = this.m_adventureStoryMap.getValue(this.m_storyId);
                  _loc4_.clear();
               }
               else
               {
                  _loc4_ = new NewOneStory();
                  this.m_adventureStoryMap.put(m_storyId,_loc4_);
               }
               _loc4_.startStory(this.m_storyId);
            }
         }
      }
      
      public function startLoading() : void
      {
         this.loadSwf("DialogPanel",true);
      }
      
      public function onStoryOver(param1:NewStoryEvent) : void
      {
         var _loc4_:PropBaseData = null;
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc2_:int = int(param1.Parameter);
         this.removeAdventureStory(_loc2_);
         if(_loc2_ == 160331)
         {
            _loc4_ = GameData.g_propList.getProp(620031);
            _loc4_.quality = 2;
            _loc4_.beastAbility = 1;
            _loc3_ = new PromptMsgCanCallBack("   一场全新的冒险等着你，送你一只火麒麟，快让它认主助你一臂之力吧！","欢迎来到玄冥谷",1,onReward);
            _loc3_.yesLabel = "领取";
            _loc3_.pustProp(_loc4_);
            PromptWindowControl.getInstance().prompt(_loc3_);
            return;
         }
         if(!NewTowerControl.getInstance().checkIsInWolongMap() && _loc2_ != 154901)
         {
            LeavePassGuideControl.getInstance().showGuide();
         }
      }
      
      private function onReward() : void
      {
         BeastWorldSend.requestBeastGiveReward();
      }
      
      private function removeAdventureStory(param1:int) : void
      {
         var _loc2_:NewOneStory = this.m_adventureStoryMap.getValue(param1);
         if(_loc2_)
         {
            _loc2_.clear();
         }
         this.m_adventureStoryMap.remove(param1);
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         if(this.m_toBeOpen)
         {
            this.startStory();
         }
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         if(staticCFG.currentFightArea == 0)
         {
            _loc3_ = this.m_adventureStoryMap.keys();
            for each(_loc2_ in _loc3_)
            {
               this.removeAdventureStory(_loc2_);
            }
            StoryAnimationControl.getInstance().clear();
         }
      }
      
      public function checkEvent(param1:int) : void
      {
         switch(param1 - 1)
         {
            case 0:
            case 1:
         }
      }
      
      public function onPlayStoryMovie(param1:String, param2:Function = null, param3:Boolean = true, param4:Number = 0, param5:Number = 0, param6:int = 0, param7:Number = 1, param8:Boolean = false) : void
      {
         if(storyMovie != null)
         {
            storyMovie.destroy();
            storyMovie = null;
         }
         storyMovie = new NewStoryMovie(param1,param2,param3,param4,param5,param6,param7,null,param8);
         storyMovie.show();
      }
      
      public function showStoryWithAnimation(param1:Array, param2:String, param3:String, param4:Function) : void
      {
         var _loc5_:CommonAnimationWithStoryPanel = null;
         if(m_storyAnimationDic[param3])
         {
            _loc5_ = m_storyAnimationDic[param3];
         }
         else
         {
            _loc5_ = new CommonAnimationWithStoryPanel(param1,param2,param3,param4);
         }
         _loc5_.show();
      }
   }
}

