package data.taskData
{
   public class TaskDataUtil
   {
      
      private static const PACKAGE_STR:String = "data.taskData.TaskDataUtil";
      
      private static var replacer:TaskTextReplacer = new TaskTextReplacer();
      
      public function TaskDataUtil()
      {
         super();
      }
      
      public static function convertTextColor(param1:String) : String
      {
         return replacer.replaceFormat(param1);
      }
   }
}

