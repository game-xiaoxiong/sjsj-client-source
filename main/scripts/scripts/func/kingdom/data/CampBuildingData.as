package func.kingdom.data
{
   import data.GameData;
   import data.propData.PropBaseData;
   import func.kingdom.KingdomModule;
   import utils.DateManage;
   
   public class CampBuildingData extends AbsBuildingData
   {
      
      private var m_trainStatus:int;
      
      private var m_soulUId:String = "";
      
      private var m_finishTime:Number;
      
      private var m_rewardExp:int;
      
      private var m_prop:PropBaseData;
      
      private var m_lock:int;
      
      public function CampBuildingData(param1:int = -1)
      {
         super();
         this.m_buildingId = KingdomModule.getInstance().getBuildingId(5,param1);
         this.m_plantContainer = new PlantContainer(m_buildingId,this);
      }
      
      public function get lock() : int
      {
         return m_lock;
      }
      
      public function set lock(param1:int) : void
      {
         m_lock = param1;
      }
      
      public function get prop() : PropBaseData
      {
         m_prop = GameData.g_goodsList.getItem(m_soulUId);
         return m_prop;
      }
      
      public function get soulUId() : String
      {
         return m_soulUId;
      }
      
      public function get finishTime() : Number
      {
         return m_finishTime;
      }
      
      public function get rewardExp() : int
      {
         return m_rewardExp;
      }
      
      public function set rewardExp(param1:int) : void
      {
         m_rewardExp = param1;
      }
      
      public function set finishTime(param1:Number) : void
      {
         m_finishTime = param1;
      }
      
      public function set soulUId(param1:String) : void
      {
         m_soulUId = param1;
      }
      
      public function get trainStatus() : int
      {
         if(m_soulUId == "")
         {
            return 1;
         }
         if(finishTime - DateManage.getInstance().getTime().time / 1000 <= 0)
         {
            return 3;
         }
         return 2;
      }
   }
}

