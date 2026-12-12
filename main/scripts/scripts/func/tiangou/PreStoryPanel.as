package func.tiangou
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.Event;
   import ui.story.NewStoryModule;
   import uiComponent.window.ResetUIComponent;
   
   public class PreStoryPanel extends ResetUIComponent
   {
      
      protected var m_storyId:int;
      
      private var m_type:int;
      
      private var m_conent:MovieClip;
      
      public function PreStoryPanel()
      {
         super();
      }
      
      public function addStoryId(param1:int) : void
      {
         m_storyId = param1;
      }
      
      public function setType(param1:int) : void
      {
         if(param1 <= 5)
         {
            m_type = 1;
         }
         else if(param1 <= 11)
         {
            m_type = 2;
         }
         else
         {
            m_type = 3;
         }
      }
      
      override protected function initialize() : void
      {
         if(initialized)
         {
            return;
         }
         this.m_barType = 2;
         m_layer = 8;
         tabEnabled = false;
         this.addResourceArr(["BuildingBreak"]);
      }
      
      override public function show() : void
      {
         super.show();
         this.start();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.initName();
         this.start();
      }
      
      protected function initName() : void
      {
         m_conent = Global.g_ResourcesManager.getResForDisObj("BuildingBreak_Mc") as MovieClip;
         this.addChild(m_conent);
      }
      
      protected function start() : void
      {
         if(this.m_loadCompleted)
         {
            (m_conent["fla_mcMainView"]["fla_mcType"] as MovieClip).gotoAndStop(m_type);
            m_conent.gotoAndPlay(1);
            (m_conent["fla_mcMainView"] as MovieClip).gotoAndPlay(1);
            m_conent.addEventListener("STOP",onComplete);
         }
      }
      
      protected function onComplete(param1:Event) : void
      {
         this.allComplete();
      }
      
      protected function allComplete() : void
      {
         NewStoryModule.getInstance().startStory(m_storyId);
         this.hide();
      }
   }
}

