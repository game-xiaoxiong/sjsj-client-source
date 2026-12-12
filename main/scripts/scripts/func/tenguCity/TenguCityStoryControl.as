package func.tenguCity
{
   import cookie.CacheData;
   import func.tenguCity.data.TenguCityData;
   import func.tiangou.MoonFlyAnimationPanel;
   import func.tiangou.PreStoryPanel;
   import ui.loading.FightLoadingControl;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   
   public class TenguCityStoryControl
   {
      
      private var m_storyId:int = 0;
      
      private var m_data:TenguCityData;
      
      private var m_preStoryPanel:PreStoryPanel;
      
      public function TenguCityStoryControl()
      {
         super();
         m_data = TenguCityModule.getInstance().tenguCityData;
      }
      
      public function checkAndPlayStory() : void
      {
         var _loc2_:MoonFlyAnimationPanel = null;
         if(m_storyId == m_data.storyId)
         {
            return;
         }
         var _loc1_:int = m_storyId;
         m_storyId = m_data.storyId;
         if(m_data.progressId > CacheData.getInstance().tenguStoryIndex)
         {
            if(m_data.progressId >= 12 && !CacheData.getInstance().hasShowMoon)
            {
               _loc2_ = new MoonFlyAnimationPanel();
               _loc2_.addStoryId(m_storyId);
               _loc2_.show();
               CacheData.getInstance().hasShowMoon = true;
            }
            else if(_loc1_ != 0)
            {
               if(!m_preStoryPanel)
               {
                  m_preStoryPanel = new PreStoryPanel();
               }
               m_preStoryPanel.addStoryId(m_storyId);
               m_preStoryPanel.setType(m_data.progressId);
               m_preStoryPanel.show();
            }
            else
            {
               NewStoryModule.getInstance().startStory(m_storyId);
            }
            CacheData.getInstance().tenguStoryIndex = m_data.progressId;
            if(!m_data.isOpenTime)
            {
               PromptControl.getInstance().debugText("没到开启时间");
            }
            return;
         }
         PromptControl.getInstance().debugText("这动画已经播过了");
      }
      
      public function showDialog(param1:Boolean = false, param2:Function = null) : void
      {
         if(param1)
         {
            FightLoadingControl.getInstance().type = 1;
            FightLoadingControl.getInstance().start(fightLoadingComplete);
         }
         else
         {
            NewStoryModule.getInstance().startStory(m_storyId);
         }
      }
      
      private function fightLoadingComplete() : void
      {
         NewStoryModule.getInstance().startStory(m_storyId);
      }
   }
}

