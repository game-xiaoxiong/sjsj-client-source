package func.hell.hellDoor.data
{
   import data.newTask.NewSubTaskData;
   import flash.utils.Dictionary;
   import func.hell.hellDoor.HellDoorControl;
   
   public class HellDoorData
   {
      
      private var m_currentSubTask:NewSubTaskData;
      
      private var m_curConfigDataItem:HellDoorConfigDataItem;
      
      private var m_curHellDoorTaskId:int;
      
      private var m_pass_ed:Array = [];
      
      private var m_swordStep:int;
      
      private var m_swordGhostNum:int;
      
      private var m_mon_ed:Array = [];
      
      private var m_mission_line:Dictionary = new Dictionary();
      
      public function HellDoorData()
      {
         super();
      }
      
      public function get curConfigDataItem() : HellDoorConfigDataItem
      {
         return m_curConfigDataItem;
      }
      
      public function set curConfigDataItem(param1:HellDoorConfigDataItem) : void
      {
         m_curConfigDataItem = param1;
      }
      
      public function get curHellDoorTaskId() : int
      {
         return m_curHellDoorTaskId;
      }
      
      public function set curHellDoorTaskId(param1:int) : void
      {
         m_curHellDoorTaskId = param1;
         if(HellDoorControl.getInstance().checkCurTaskStatus(m_curHellDoorTaskId) == 3 && m_curHellDoorTaskId < HellDoorConfigData.getInstance().getDicLength())
         {
            m_curHellDoorTaskId = m_curHellDoorTaskId + 1;
         }
         m_curConfigDataItem = HellDoorConfigData.getInstance().getItem(m_curHellDoorTaskId);
         m_currentSubTask = m_curConfigDataItem.missionDataItem;
      }
      
      public function get mon_ed() : Array
      {
         return m_mon_ed;
      }
      
      public function set mon_ed(param1:Array) : void
      {
         m_mon_ed = param1;
      }
      
      public function get mission_line() : Dictionary
      {
         return m_mission_line;
      }
      
      public function set mission_line(param1:Dictionary) : void
      {
         m_mission_line = param1;
      }
      
      public function get pass_ed() : Array
      {
         return m_pass_ed;
      }
      
      public function set pass_ed(param1:Array) : void
      {
         m_pass_ed = param1;
      }
      
      public function get swordGhostNum() : int
      {
         return m_swordGhostNum;
      }
      
      public function set swordGhostNum(param1:int) : void
      {
         m_swordGhostNum = param1;
      }
      
      public function get swordStep() : int
      {
         return m_swordStep;
      }
      
      public function set swordStep(param1:int) : void
      {
         m_swordStep = param1;
      }
      
      public function get currentSubTask() : NewSubTaskData
      {
         return m_currentSubTask;
      }
   }
}

