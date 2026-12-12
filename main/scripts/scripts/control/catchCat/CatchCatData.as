package control.catchCat
{
   import utils.StringUtil;
   
   public class CatchCatData
   {
      
      private var m_id:int;
      
      private var m_type:int;
      
      private var m_info:int;
      
      private var m_reward:Array;
      
      private var m_describe:String;
      
      private var m_headPic:String;
      
      private var m_date:int;
      
      private var m_state:int;
      
      public function CatchCatData(param1:Object)
      {
         super();
         var _loc2_:Object = param1;
         this.m_id = int(param1.HideId);
         this.m_type = int(param1.Type);
         this.m_info = int(param1.ItemId);
         this.m_reward = StringUtil.extractStringToArrayArr(String(param1.DailyReward));
         this.m_describe = String(param1.Tips);
         this.m_headPic = String(param1.ItemRes);
         this.m_date = int(param1.Date);
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function get type() : int
      {
         return this.m_type;
      }
      
      public function get info() : int
      {
         return this.m_info;
      }
      
      public function get date() : int
      {
         return this.m_date;
      }
      
      public function get reward() : Array
      {
         return this.m_reward;
      }
      
      public function get describe() : String
      {
         return this.m_describe;
      }
      
      public function get headPic() : String
      {
         return this.m_headPic;
      }
      
      public function set state(param1:int) : void
      {
         this.m_state = param1;
      }
      
      public function get state() : int
      {
         return this.m_state;
      }
   }
}

