package func.sportGameThird.data
{
   import data.propData.PropBaseData;
   import utils.StringUtil;
   
   public class SportAttendData
   {
      
      private static const RES_STR:String = "1,100;1,1000;1,10000;3,20";
      
      private var m_hasGot:Boolean;
      
      private var m_changeCnt:int;
      
      private var m_resPropVec:Vector.<PropBaseData>;
      
      public function SportAttendData()
      {
         super();
      }
      
      public function get changeCnt() : int
      {
         return m_changeCnt;
      }
      
      public function set changeCnt(param1:int) : void
      {
         m_changeCnt = param1;
      }
      
      public function get hasGot() : Boolean
      {
         return m_hasGot;
      }
      
      public function set hasGot(param1:Boolean) : void
      {
         m_hasGot = param1;
      }
      
      public function getResProp() : PropBaseData
      {
         if(m_resPropVec == null)
         {
            m_resPropVec = StringUtil.readRewardVecFromXML("1,100;1,1000;1,10000;3,20");
         }
         if(m_changeCnt >= m_resPropVec.length)
         {
            return m_resPropVec[m_resPropVec.length - 1];
         }
         return m_resPropVec[m_changeCnt];
      }
   }
}

