package func.expedTreeman.task
{
   import data.newTask.NewSubTaskData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.expedTreeman.ExpedTreemanControl;
   import func.mission.MissionModule;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class ExpedTreeTaskIntroduction
   {
      
      private var m_content:MovieClip;
      
      private var m_data:NewSubTaskData;
      
      private var m_txtTaskName:F_label;
      
      private var m_txtTaskDescribe:F_label;
      
      private var m_txtPassDescribe:F_label;
      
      private var m_btnExchange:F_button;
      
      private var m_btnGoNow:F_button;
      
      public function ExpedTreeTaskIntroduction(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_txtTaskName = new F_label(m_content["fla_txtCondName"] as TextField);
         m_txtTaskName.bold = true;
         m_txtTaskDescribe = new F_label(m_content["fla_txtCondCondition"] as TextField);
         m_txtTaskDescribe.bold = true;
         m_txtPassDescribe = new F_label(m_content["fla_txtCondDesc"] as TextField);
         m_btnExchange = new F_button(m_content["fla_btnExchange"] as SimpleButton);
         m_btnGoNow = new F_button(m_content["fla_btnGo"] as SimpleButton);
      }
      
      public function abs_addInit() : void
      {
         m_btnExchange.addEventListener("click",onExchange);
         m_btnGoNow.addEventListener("click",onGoNow);
      }
      
      public function abs_removeInit() : void
      {
         m_btnExchange.removeEventListener("click",onExchange);
         m_btnGoNow.removeEventListener("click",onGoNow);
      }
      
      private function onExchange(param1:MouseEvent) : void
      {
         ExpedTreemanControl.getInatance().openPanelExchange();
      }
      
      private function onGoNow(param1:MouseEvent) : void
      {
         if(m_data)
         {
            MissionModule.getInstance().missionJumpModule(m_data,0,false);
            ExpedTreemanControl.getInatance().windowClose();
         }
      }
      
      public function update(param1:NewSubTaskData, param2:String) : void
      {
         if(param1)
         {
            m_data = param1;
            m_txtTaskDescribe.text = m_data.describe;
            m_txtTaskName.text = m_data.name;
            m_txtPassDescribe.text = param2;
         }
      }
   }
}

