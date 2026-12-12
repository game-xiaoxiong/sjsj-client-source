package func.mission
{
   import cfg.Global;
   import control.catchCat.CatchCatModule;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   
   public class MissionTestPanel extends F_window
   {
      
      private var m_textTask1:TextField;
      
      private var m_textTask2:TextField;
      
      private var m_textTask3:TextField;
      
      private var m_textTask4:TextField;
      
      private var m_textTask:TextField;
      
      private var m_btnSendList:F_button;
      
      private var m_btnDeleteTask:F_button;
      
      private var m_btnAddTask:F_button;
      
      private var m_btnCompleteTask:F_button;
      
      private var m_textSubTaskId:TextField;
      
      private var m_textSubTaskProcess:TextField;
      
      private var m_btnSendSubTask:F_button;
      
      public function MissionTestPanel(param1:MovieClip = null)
      {
         param1 = Global.g_ResourcesManager.getResForDisObj("Fla_TestTaskPanel_Mc") as MovieClip;
         super(param1);
         initName();
      }
      
      private function initName() : void
      {
         m_textTask1 = m_mainView["fla_textTask1"] as TextField;
         m_textTask2 = m_mainView["fla_textTask2"] as TextField;
         m_textTask3 = m_mainView["fla_textTask3"] as TextField;
         m_textTask4 = m_mainView["fla_textTask4"] as TextField;
         m_textTask = m_mainView["fla_textTask"] as TextField;
         m_btnSendList = new F_button(m_mainView["fla_btnSendList"] as SimpleButton);
         m_btnDeleteTask = new F_button(m_mainView["fla_btnDeleteTask"] as SimpleButton);
         m_btnAddTask = new F_button(m_mainView["fla_btnAddTask"] as SimpleButton);
         m_btnCompleteTask = new F_button(m_mainView["fla_btnCompleteTask"] as SimpleButton);
         m_textSubTaskId = m_mainView["fla_textSubTaskId"] as TextField;
         m_textSubTaskProcess = m_mainView["fla_textSubTaskProcess"] as TextField;
         m_btnSendSubTask = new F_button(m_mainView["fla_btnSendSubTask"] as SimpleButton);
         m_textTask1.restrict = "0-9";
         m_textTask2.restrict = "0-9";
         m_textTask3.restrict = "0-9";
         m_textTask4.restrict = "0-9";
         m_textTask.restrict = "0-9";
         m_textSubTaskId.restrict = "0-9";
         m_textSubTaskProcess.restrict = "0-9";
         m_btnSendList.addEventListener("click",onSendList);
         m_btnDeleteTask.addEventListener("click",onDeleteTask);
         m_btnAddTask.addEventListener("click",onAddTask);
         m_btnCompleteTask.addEventListener("click",onCompleteTask);
         m_btnSendSubTask.addEventListener("click",onSendSubTask);
         this.addEventListener("keyDown",onKeyDown);
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      private function onSendList(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:MissionData = null;
         var _loc5_:Array = [int(m_textTask1.text),int(m_textTask2.text),int(m_textTask3.text),int(m_textTask4.text)];
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc4_ = int(_loc5_[_loc3_]);
            _loc2_ = DataMissionControl.getInstance().getMissionData(_loc4_);
            _loc2_.state = 1;
            _loc3_++;
         }
         MissionModule.getInstance().receiveTaskArr(_loc5_,null);
      }
      
      private function onDeleteTask(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.m_textTask.text);
         MissionModule.getInstance().removeTask(_loc2_);
      }
      
      private function onAddTask(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.m_textTask.text);
         if(_loc2_ == 999)
         {
            CatchCatModule.getInstance().startId = CatchCatModule.getInstance().startId + 7;
            return;
         }
         MissionModule.getInstance().addTask(_loc2_);
      }
      
      private function onCompleteTask(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.m_textTask.text);
         MissionModule.getInstance().receiveChangeTaskState(_loc2_,2);
      }
      
      private function onSendSubTask(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = int(this.m_textSubTaskId.text);
         if(_loc4_ == 666)
         {
            MissionModule.getInstance().getFunctionArr([true,true,true]);
            return;
         }
         if(_loc4_ == 888)
         {
            MissionModule.getInstance().getFunctionArr([false,false,false]);
            return;
         }
         if(this.m_textTask.text == "999")
         {
            _loc2_ = int(this.m_textSubTaskProcess.text);
            CatchCatModule.getInstance().receiveChangeState(_loc4_,_loc2_);
            return;
         }
         var _loc3_:int = int(this.m_textSubTaskProcess.text);
         MissionModule.getInstance().receiveSubTaskProcess(_loc4_,_loc3_);
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
      }
   }
}

