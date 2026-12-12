package func.WaterComeBack
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonSubUI;
   import ui.story.NewStoryEvent;
   import ui.story.NewStoryModule;
   import wx.core.UIComponent;
   
   public class WaterComeBackPanel extends CommonSubUI
   {
      
      private var m_btnClose:SimpleButton;
      
      private var m_mcContent:MovieClip;
      
      public function WaterComeBackPanel(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      public function get mcContent() : MovieClip
      {
         return m_content as MovieClip;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnClose = m_content["fla_btnConfirm"];
         m_btnClose.addEventListener("click",onClosePanel);
      }
      
      private function onClosePanel(param1:MouseEvent) : void
      {
         m_content.visible = false;
         NewStoryModule.getInstance().startStory(500077,overTheAnimation);
      }
      
      private function overTheAnimation(param1:NewStoryEvent) : void
      {
         (m_parentPanel as WaterComeBackContainer).hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "ComeBack";
         m_className = "ComeBack_MainView_Mc";
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
   }
}

