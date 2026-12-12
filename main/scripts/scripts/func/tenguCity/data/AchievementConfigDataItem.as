package func.tenguCity.data
{
   import data.propData.PropBaseData;
   
   public class AchievementConfigDataItem
   {
      
      private var m_rewardId:int;
      
      private var m_prop:PropBaseData;
      
      private var m_titleId:int;
      
      private var m_title:String;
      
      private var m_startAchieve:int;
      
      private var m_endAchieve:int;
      
      private var m_timeStamp:Number;
      
      private var m_propVec:Vector.<PropBaseData> = new Vector.<PropBaseData>();
      
      public function AchievementConfigDataItem()
      {
         super();
      }
      
      public function get propVec() : Vector.<PropBaseData>
      {
         return m_propVec;
      }
      
      public function set propVec(param1:Vector.<PropBaseData>) : void
      {
         m_propVec = param1;
      }
      
      public function get timeStamp() : Number
      {
         return m_timeStamp;
      }
      
      public function set timeStamp(param1:Number) : void
      {
         m_timeStamp = param1;
      }
      
      public function get endAchieve() : int
      {
         return m_endAchieve;
      }
      
      public function set endAchieve(param1:int) : void
      {
         m_endAchieve = param1;
      }
      
      public function get startAchieve() : int
      {
         return m_startAchieve;
      }
      
      public function set startAchieve(param1:int) : void
      {
         m_startAchieve = param1;
      }
      
      public function get title() : String
      {
         return m_title;
      }
      
      public function set title(param1:String) : void
      {
         m_title = param1;
      }
      
      public function get titleId() : int
      {
         return m_titleId;
      }
      
      public function set titleId(param1:int) : void
      {
         m_titleId = param1;
      }
      
      public function get prop() : PropBaseData
      {
         return m_prop;
      }
      
      public function set prop(param1:PropBaseData) : void
      {
         m_prop = param1;
      }
      
      public function get rewardId() : int
      {
         return m_rewardId;
      }
      
      public function set rewardId(param1:int) : void
      {
         m_rewardId = param1;
      }
   }
}

