package func.PKRace.recordRank
{
   import flash.display.MovieClip;
   
   public class PKRaceRecordPage2
   {
      
      private static const RANK_NUM:int = 10;
      
      private var m_content:MovieClip;
      
      private var m_rankListVec:Vector.<PKRaceRecordRankList>;
      
      public function PKRaceRecordPage2(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         var _loc2_:PKRaceRecordRankList = null;
         m_rankListVec = new Vector.<PKRaceRecordRankList>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            _loc2_ = new PKRaceRecordRankList(m_content["fla_mcRankList" + _loc1_]);
            m_rankListVec.push(_loc2_);
            _loc1_++;
         }
      }
      
      public function refresh(param1:Array, param2:int) : void
      {
         var _loc3_:* = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < m_rankListVec.length)
         {
            _loc4_ = 2 + _loc5_ + (param2 - 2) * 3;
            m_rankListVec[_loc5_].refresh(param1[_loc4_]);
            _loc5_++;
         }
      }
      
      public function showVisible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

