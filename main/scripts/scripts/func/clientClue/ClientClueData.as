package func.clientClue
{
   import data.GameData;
   import flash.utils.Dictionary;
   
   public class ClientClueData
   {
      
      private var m_allClueStatus:Array = [];
      
      private var m_showClueStatus:Array;
      
      private var m_find_cnt:int;
      
      private var m_leaveFindCnt:int;
      
      private var m_curIndex:int;
      
      private var m_clueStatusDic:Dictionary;
      
      private var m_finishClueStatus:Array;
      
      public function ClientClueData()
      {
         super();
      }
      
      public function get finishClueStatus() : Array
      {
         return m_finishClueStatus;
      }
      
      public function set finishClueStatus(param1:Array) : void
      {
         m_finishClueStatus = param1;
      }
      
      public function getClueStatus(param1:int) : int
      {
         if(m_clueStatusDic[param1] == null)
         {
            return 0;
         }
         return m_clueStatusDic[param1];
      }
      
      public function get clueStatusDic() : Dictionary
      {
         return m_clueStatusDic;
      }
      
      public function set clueStatusDic(param1:Dictionary) : void
      {
         m_clueStatusDic = param1;
      }
      
      public function get curIndex() : int
      {
         return m_curIndex;
      }
      
      public function set curIndex(param1:int) : void
      {
         m_curIndex = param1;
      }
      
      public function get leaveFindCnt() : int
      {
         if(GameData.me.vipStatus == 1)
         {
            return 4 - m_find_cnt;
         }
         return 3 - m_find_cnt;
      }
      
      public function set find_cnt(param1:int) : void
      {
         m_find_cnt = param1;
      }
      
      public function get showClueStatus() : Array
      {
         return m_showClueStatus;
      }
      
      public function set showClueStatus(param1:Array) : void
      {
         m_showClueStatus = param1;
      }
      
      public function get allClueStatus() : Array
      {
         return m_allClueStatus;
      }
      
      public function set allClueStatus(param1:Array) : void
      {
         m_allClueStatus = param1;
      }
   }
}

