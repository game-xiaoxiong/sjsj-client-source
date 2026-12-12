package func.mission
{
   import cfg.Global;
   import data.newTask.NewSubTaskData;
   import flash.utils.ByteArray;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class DataSubMissionControl
   {
      
      private static var g_instance:DataSubMissionControl;
      
      private var m_subTaskObj:Object;
      
      public function DataSubMissionControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("DataSubMissionControl是单例");
         }
      }
      
      public static function getInstance() : DataSubMissionControl
      {
         if(g_instance == null)
         {
            g_instance = new DataSubMissionControl();
         }
         return g_instance;
      }
      
      public function getSubTask(param1:int) : NewSubTaskData
      {
         if(!m_subTaskObj)
         {
            m_subTaskObj = Global.g_ResourcesManager.getResXMLObject("propMissionCondition");
         }
         if(m_subTaskObj[param1])
         {
            return new NewSubTaskData(m_subTaskObj[param1]);
         }
         PromptControl.getInstance().debugText("任务中的Condition[" + param1 + "]没有配置",1);
         return null;
      }
      
      public function receiveSubMissionData(param1:ByteArray) : NewSubTaskData
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:NewSubTaskData = DataSubMissionControl.getInstance().getSubTask(_loc2_).clone();
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc3_.state = _loc5_;
         if(_loc5_ == 1)
         {
            _loc3_.progress = _loc3_.totalProgress;
         }
         else
         {
            _loc3_.progress = _loc4_;
         }
         return _loc3_;
      }
   }
}

