package data.newTask
{
   public class NewTaskOneReward
   {
      
      private var m_id:int;
      
      private var m_num:int;
      
      public function NewTaskOneReward(param1:Array)
      {
         super();
         m_id = int(param1[0]);
         m_num = int(param1[1]);
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function get num() : int
      {
         return this.m_num;
      }
   }
}

