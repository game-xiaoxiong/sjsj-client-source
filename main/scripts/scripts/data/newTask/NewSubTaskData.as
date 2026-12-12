package data.newTask
{
   public class NewSubTaskData
   {
      
      public static const CMD_DAILY_ONLINE_TIME:String = "DAILY_ONLINE_TIME";
      
      public static const STATE_COMPLETE:int = 1;
      
      public static const STATE_NOT_COMPLETE:int = 0;
      
      private var m_id:int;
      
      private var m_type:int;
      
      private var m_content:int;
      
      private var m_totalProgress:int;
      
      private var m_describe:String;
      
      private var m_progress:int;
      
      private var m_state:int;
      
      private var m_iconPic:String;
      
      private var m_cmd:String;
      
      private var m_arg1:int;
      
      private var m_obj:Object;
      
      private var m_name:String;
      
      public function NewSubTaskData(param1:Object)
      {
         super();
         this.m_obj = param1;
         this.m_id = param1.SN;
         this.m_type = param1.Type;
         this.m_describe = param1.Desc;
         this.m_content = int(String(param1.Arg1).split(/,/)[0]);
         this.m_totalProgress = param1.Progress;
         this.m_iconPic = param1.IconPic;
         this.m_cmd = param1.Cmd;
         this.m_name = param1.Name;
      }
      
      public function get arg1() : *
      {
         return m_obj["Arg1"];
      }
      
      public function get describe() : String
      {
         if(this.m_describe)
         {
            return this.m_describe;
         }
         return "";
      }
      
      public function get name() : String
      {
         if(this.m_name)
         {
            return this.m_name;
         }
         return "";
      }
      
      public function get progress() : int
      {
         return this.m_progress;
      }
      
      public function set progress(param1:int) : void
      {
         this.m_progress = param1;
      }
      
      public function get content() : int
      {
         return this.m_content;
      }
      
      public function get totalProgress() : int
      {
         return this.m_totalProgress;
      }
      
      public function set state(param1:int) : void
      {
         if(m_cmd == "OPEN_PANEL" && m_content > 7000 && m_content <= 7999)
         {
         }
         this.m_state = param1;
      }
      
      public function get state() : int
      {
         return this.m_state;
      }
      
      public function get type() : int
      {
         return this.m_type;
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function get iconPic() : String
      {
         return this.m_iconPic;
      }
      
      public function clone() : NewSubTaskData
      {
         var _loc1_:NewSubTaskData = new NewSubTaskData(m_obj);
         _loc1_.state = m_state;
         _loc1_.progress = m_progress;
         return _loc1_;
      }
      
      public function get cmd() : String
      {
         return m_cmd;
      }
   }
}

