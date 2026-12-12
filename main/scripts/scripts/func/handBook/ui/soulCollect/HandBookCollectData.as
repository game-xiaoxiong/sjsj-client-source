package func.handBook.ui.soulCollect
{
   import data.soul.SoulSlotData;
   import func.specialReward.SpecialRewardControl;
   
   public class HandBookCollectData extends SoulSlotData
   {
      
      public static var CAN_GET_TASK:int = 0;
      
      public var specId:String;
      
      public var soulStage:int;
      
      public var soulStockOut:int;
      
      public var soulSecret:Array;
      
      private var m_collectInfo:Array;
      
      private var m_collectStatus:int;
      
      private var m_ownStatus:Boolean;
      
      private var m_completeCount:int;
      
      public function HandBookCollectData()
      {
         super();
         m_collectInfo = [0,0,0,0,0,0];
      }
      
      public function get ownSoul() : Boolean
      {
         return m_ownStatus;
      }
      
      public function set collectInfo(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Boolean = false;
         _loc2_ = 1;
         while(_loc2_ <= 5)
         {
            if(int(m_collectInfo[_loc2_]) != 2 && int(param1[_loc2_]) == 2)
            {
               CAN_GET_TASK = CAN_GET_TASK + 1;
               _loc3_ = true;
            }
            else if(int(m_collectInfo[_loc2_]) == 2 && int(param1[_loc2_]) != 2)
            {
               CAN_GET_TASK = CAN_GET_TASK - 1;
               _loc3_ = true;
            }
            _loc2_++;
         }
         if(_loc3_)
         {
            SpecialRewardControl.getInstance().updateCount(9,CAN_GET_TASK);
            trace("唯一ID:specId",specId,"此时任务个数:",CAN_GET_TASK);
         }
         m_collectInfo = param1;
         checkStatus();
      }
      
      public function changeTask(param1:int, param2:int) : void
      {
         var _loc3_:Boolean = false;
         if(int(m_collectInfo[param1]) != 2 && param2 == 2)
         {
            CAN_GET_TASK = CAN_GET_TASK + 1;
            _loc3_ = true;
         }
         else if(int(m_collectInfo[param1]) == 2 && param2 != 2)
         {
            CAN_GET_TASK = CAN_GET_TASK - 1;
            _loc3_ = true;
         }
         if(_loc3_)
         {
            SpecialRewardControl.getInstance().updateCount(9,CAN_GET_TASK);
         }
         m_collectInfo[param1] = param2;
         checkStatus();
      }
      
      private function checkStatus() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(m_collectInfo)
         {
            m_collectStatus = 0;
            m_ownStatus = false;
            m_completeCount = 0;
            _loc1_ = 1;
            while(_loc1_ <= 5)
            {
               _loc2_ = int(m_collectInfo[_loc1_]);
               if(_loc2_ <= 1)
               {
                  if(m_collectStatus != 1)
                  {
                     m_collectStatus = 0;
                  }
               }
               else
               {
                  m_ownStatus = true;
                  m_completeCount = m_completeCount + 1;
                  if(m_completeCount >= 2)
                  {
                     m_collectStatus = 1;
                  }
               }
               _loc1_++;
            }
         }
         else
         {
            m_collectStatus = 0;
         }
      }
      
      public function getSoulTaskByIndex(param1:int) : int
      {
         if(m_collectInfo && m_collectInfo[param1])
         {
            return m_collectInfo[param1];
         }
         return 0;
      }
      
      public function get collectStatus() : int
      {
         return m_collectStatus;
      }
      
      public function get completeCount() : int
      {
         return m_completeCount;
      }
   }
}

