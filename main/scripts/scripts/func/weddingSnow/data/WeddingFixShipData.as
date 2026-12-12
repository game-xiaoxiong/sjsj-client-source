package func.weddingSnow.data
{
   import data.GameData;
   import data.PlayerData;
   import flash.utils.Dictionary;
   
   public class WeddingFixShipData
   {
      
      private var m_playerCutArr:Array;
      
      private var m_fixShipPlayerDataDic:Dictionary;
      
      private var m_otherTreeAxe:int;
      
      private var m_myTreeAxe:int;
      
      private var m_woodCnt:int;
      
      private var m_progress:int;
      
      private var m_showPlayerVec:Vector.<PlayerData>;
      
      private var m_rewardStatus:int;
      
      public function WeddingFixShipData()
      {
         super();
      }
      
      public function get rewardStatus() : int
      {
         return m_rewardStatus;
      }
      
      public function set rewardStatus(param1:int) : void
      {
         m_rewardStatus = param1;
      }
      
      public function getTotalPlayerDataByPid(param1:int) : PlayerData
      {
         if(m_fixShipPlayerDataDic == null)
         {
            m_fixShipPlayerDataDic = new Dictionary();
         }
         if(m_fixShipPlayerDataDic[param1] == null)
         {
            if(param1 == GameData.me.id)
            {
               m_fixShipPlayerDataDic[param1] = GameData.me;
            }
            else
            {
               m_fixShipPlayerDataDic[param1] = new PlayerData();
               m_fixShipPlayerDataDic[param1].id = param1;
            }
         }
         return m_fixShipPlayerDataDic[param1];
      }
      
      public function get showPlayerVec() : Vector.<PlayerData>
      {
         return m_showPlayerVec;
      }
      
      public function set showPlayerVec(param1:Vector.<PlayerData>) : void
      {
         m_showPlayerVec = param1;
      }
      
      public function get progress() : int
      {
         return m_progress;
      }
      
      public function set progress(param1:int) : void
      {
         m_progress = param1;
      }
      
      public function set playerCutArr(param1:Array) : void
      {
         m_playerCutArr = param1;
      }
      
      public function get woodCnt() : int
      {
         return m_woodCnt;
      }
      
      public function set woodCnt(param1:int) : void
      {
         m_woodCnt = param1;
      }
      
      public function get myTreeAxe() : int
      {
         return m_myTreeAxe;
      }
      
      public function set myTreeAxe(param1:int) : void
      {
         m_myTreeAxe = param1;
      }
      
      public function get otherTreeAxe() : int
      {
         return m_otherTreeAxe;
      }
      
      public function set otherTreeAxe(param1:int) : void
      {
         m_otherTreeAxe = param1;
      }
      
      public function checkPlayerHaveCut(param1:int) : Boolean
      {
         if(m_playerCutArr.indexOf(param1) == -1)
         {
            return false;
         }
         return true;
      }
      
      public function checkCanCutPlayerStatus(param1:int) : int
      {
         if(param1 == GameData.me.id)
         {
            if(m_myTreeAxe > 0)
            {
               return 0;
            }
            return 2;
         }
         if(checkPlayerHaveCut(param1))
         {
            return 1;
         }
         if(m_otherTreeAxe > 0)
         {
            return 0;
         }
         return 2;
      }
   }
}

