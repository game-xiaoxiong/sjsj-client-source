package debuge.newstoryediter
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryDataControl;
   import ui.story.NewStoryDialogData;
   import ui.story.NewStoryEvent;
   import ui.story.NewStoryModule;
   import uiComponent.button.F_button;
   import uiComponent.text.F_textInput;
   import uiComponent.window.F_window;
   
   public class NewStoryPanel extends F_window
   {
      
      private var m_btnOpen:F_button;
      
      private var m_txtStoryId:F_textInput;
      
      private var m_btnSee:F_button;
      
      private var m_btnReset:F_button;
      
      private var m_viewSteps:NewStoryStepsView;
      
      private var m_content:NewStoryContent;
      
      private var m_istoryId:int;
      
      private var m_actionEditor:NewStoryActionEditor;
      
      private var m_showXML:NewStoryShowXML;
      
      public function NewStoryPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_resourceList = ["NewEditerStoryAnimation"];
         this.closeByEsc = false;
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_NewEditer_StoryAnimation") as MovieClip;
         initPanel();
         super.createChildren();
      }
      
      override public function show() : void
      {
         super.show();
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      private function initPanel() : void
      {
         this.moveable = true;
         m_btnOpen = new F_button(m_mainView["fla_btnOpen"]);
         m_txtStoryId = new F_textInput(m_mainView["fla_txtStoryId"]);
         m_txtStoryId.maxChars = 6;
         m_txtStoryId.restrict = "0-9";
         m_btnOpen.addEventListener("click",onOpenStory);
         m_btnSee = new F_button(m_mainView["fla_btnSee"]);
         m_btnSee.addEventListener("click",onSeeStory);
         m_btnReset = new F_button(m_mainView["fla_btnReset"]);
         m_btnReset.addEventListener("click",onResetStory);
         m_viewSteps = new NewStoryStepsView(m_mainView["fla_mcSteps"]);
         m_content = new NewStoryContent(m_mainView["fla_mcStoryContent"]);
         m_actionEditor = new NewStoryActionEditor(m_mainView["fla_mcActionEditor"]);
         m_actionEditor.updateActionEditor(null);
         m_showXML = new NewStoryShowXML(m_mainView["fla_mcShow"]);
         m_showXML.showOrHide(false);
      }
      
      private function onOpenStory(param1:MouseEvent) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = int(m_txtStoryId.text);
         var _loc4_:Array = NewStoryDataControl.getInstance().getStoryStepArr(_loc2_);
         if(_loc4_ == null)
         {
            PromptControl.getInstance().debugText("该剧情不存在哦");
         }
         else
         {
            _loc5_ = 0;
            m_istoryId = _loc2_;
            for each(var _loc3_:NewStoryDialogData in _loc4_)
            {
               _loc5_++;
               PromptControl.getInstance().debugText("剧情ID:" + _loc3_.stepId);
            }
            m_viewSteps.updateStep(_loc5_);
         }
      }
      
      private function onSeeStory(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_txtStoryId.text);
         NewStoryModule.getInstance().startStory(_loc2_);
         this.hide();
         Global.g_LocalEvents.addEventListener("STORY_OVER",onStoryOver);
      }
      
      private function onStoryOver(param1:NewStoryEvent) : void
      {
         this.show();
         Global.g_LocalEvents.removeEventListener("STORY_OVER",onStoryOver);
      }
      
      private function onResetStory(param1:MouseEvent) : void
      {
         NewStoryDataControl.getInstance().resetAllStory();
      }
      
      public function updateConte(param1:int) : void
      {
         if(m_content != null)
         {
            m_content.updateContent(m_istoryId,param1);
         }
      }
      
      public function updateActionEditor(param1:String) : void
      {
         if(m_actionEditor != null)
         {
            m_actionEditor.updateActionEditor(param1);
         }
      }
      
      public function updateActionContent(param1:int) : void
      {
         if(m_actionEditor != null)
         {
            m_actionEditor.updateActionContent(param1);
         }
      }
      
      public function showXMLcontent(param1:String) : void
      {
         if(m_showXML != null)
         {
            m_showXML.updateXMLContent(param1);
         }
      }
   }
}

