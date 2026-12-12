package func.anniversary.blessingWall
{
   public class AnniversaryVoteData
   {
      
      public var month:int;
      
      private var m_voteArr:Array = [];
      
      private var m_maxCount:int;
      
      public function AnniversaryVoteData()
      {
         super();
      }
      
      public function set voteArr(param1:Array) : void
      {
         var _loc2_:int = 0;
         this.m_voteArr = param1;
         m_maxCount = 0;
         for each(_loc2_ in this.m_voteArr)
         {
            if(_loc2_ > m_maxCount)
            {
               m_maxCount = _loc2_;
            }
         }
      }
      
      public function get voteArr() : Array
      {
         return this.m_voteArr;
      }
      
      public function get maxCount() : int
      {
         return this.m_maxCount;
      }
   }
}

