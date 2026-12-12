package func.yecha.data
{
   import data.GameData;
   import data.PlayerData;
   import flash.utils.Dictionary;
   import func.kingdom.PlayerKingdomControl;
   import func.kingdom.other.OtherKingdomData;
   
   public class YechaData
   {
      
      private var m_killCount:int;
      
      private var m_rewared:Array;
      
      private var m_gpMonth:int;
      
      private var m_rewardedMonth:int;
      
      private var m_gpRewardArr:Array = [];
      
      private var m_exchangeRewardArr:Array;
      
      private var m_myDreamBagData:YechaMyDreamBagData;
      
      private var m_dreamBagDataDic:Dictionary;
      
      private var m_dreamBagPlayerDataDic:Dictionary;
      
      private var m_currentShowKingdomData:OtherKingdomData;
      
      public function YechaData()
      {
         super();
         m_rewared = [];
      }
      
      public function get currentShowKingdomData() : OtherKingdomData
      {
         if(m_currentShowKingdomData == null)
         {
            m_currentShowKingdomData = PlayerKingdomControl.getInstance().getMyData();
         }
         return m_currentShowKingdomData;
      }
      
      public function set currentShowKingdomData(param1:OtherKingdomData) : void
      {
         m_currentShowKingdomData = param1;
      }
      
      public function get myDreamBagData() : YechaMyDreamBagData
      {
         if(m_myDreamBagData == null)
         {
            m_myDreamBagData = new YechaMyDreamBagData();
         }
         return m_myDreamBagData;
      }
      
      public function getDreamPlayerDataByPid(param1:int) : PlayerData
      {
         if(m_dreamBagPlayerDataDic == null)
         {
            m_dreamBagPlayerDataDic = new Dictionary();
         }
         if(m_dreamBagPlayerDataDic[param1] == null)
         {
            if(param1 == GameData.me.id)
            {
               m_dreamBagPlayerDataDic[param1] = GameData.me;
            }
            else
            {
               m_dreamBagPlayerDataDic[param1] = new PlayerData();
               m_dreamBagPlayerDataDic[param1].id = param1;
            }
         }
         return m_dreamBagPlayerDataDic[param1];
      }
      
      public function getDreamBagDataByPid(param1:int) : YechaDreamBagData
      {
         var _loc2_:YechaDreamBagData = null;
         if(m_dreamBagDataDic == null)
         {
            m_dreamBagDataDic = new Dictionary();
         }
         if(m_dreamBagDataDic[param1] == null)
         {
            _loc2_ = new YechaDreamBagData();
            m_dreamBagDataDic[param1] = _loc2_;
         }
         return m_dreamBagDataDic[param1];
      }
      
      public function get rewardedMonth() : int
      {
         return m_gpRewardArr[1];
      }
      
      public function get gpMonth() : int
      {
         return m_gpMonth;
      }
      
      public function set gpMonth(param1:int) : void
      {
         m_gpMonth = param1;
      }
      
      public function get exchangeRewardArr() : Array
      {
         return m_exchangeRewardArr;
      }
      
      public function set exchangeRewardArr(param1:Array) : void
      {
         m_exchangeRewardArr = param1;
      }
      
      public function get gpRewardArr() : Array
      {
         return m_gpRewardArr;
      }
      
      public function set gpRewardArr(param1:Array) : void
      {
         m_gpRewardArr = param1;
      }
      
      public function get rewared() : Array
      {
         return m_rewared;
      }
      
      public function set rewared(param1:Array) : void
      {
         m_rewared = param1;
      }
      
      public function get killCount() : int
      {
         return m_killCount;
      }
      
      public function set killCount(param1:int) : void
      {
         m_killCount = param1;
      }
   }
}

