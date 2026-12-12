package control.catchCat
{
   import data.GameData;
   import data.propData.PropBaseData;
   
   public class CatchCatMonthRewardData
   {
      
      private var m_rewardArr:Array;
      
      private var m_state:int;
      
      private var m_rewardId:int;
      
      private var m_rewardCount:int;
      
      private var m_rewardString:String;
      
      public function CatchCatMonthRewardData(param1:String)
      {
         var _loc3_:Array = null;
         var _loc2_:PropBaseData = null;
         super();
         m_rewardArr = [];
         m_rewardString = "";
         if(param1)
         {
            _loc3_ = param1.split(",");
            m_rewardArr[0] = int(_loc3_[0]);
            m_rewardArr[1] = int(_loc3_[1]);
            m_rewardArr[2] = int(_loc3_[2]);
            _loc2_ = GameData.g_propList.getProp(m_rewardArr[1]);
            m_rewardId = m_rewardArr[1];
            m_rewardCount = m_rewardArr[2];
            m_rewardString = _loc2_.name + " X " + m_rewardArr[2];
         }
      }
      
      public function get rewardArr() : Array
      {
         return this.m_rewardArr;
      }
      
      public function get rewardString() : String
      {
         return this.m_rewardString;
      }
      
      public function get rewardId() : int
      {
         return this.m_rewardId;
      }
      
      public function get rewardCount() : int
      {
         return this.m_rewardCount;
      }
      
      public function get state() : int
      {
         return this.m_state;
      }
      
      public function set state(param1:int) : void
      {
         this.m_state = param1;
      }
   }
}

