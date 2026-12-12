package func.barracks.godCamp
{
   public class GodCampRecommendItem
   {
      
      private var m_barrackId:int;
      
      private var m_barrackName:String;
      
      private var m_barrackLv:int;
      
      private var m_soliderCount:int;
      
      private var m_generalName:String;
      
      private var m_externalNotice:String;
      
      public function GodCampRecommendItem()
      {
         super();
      }
      
      public function get externalNotice() : String
      {
         return m_externalNotice;
      }
      
      public function set externalNotice(param1:String) : void
      {
         m_externalNotice = param1;
      }
      
      public function get generalName() : String
      {
         return m_generalName;
      }
      
      public function set generalName(param1:String) : void
      {
         m_generalName = param1;
      }
      
      public function get soliderCount() : int
      {
         return m_soliderCount;
      }
      
      public function set soliderCount(param1:int) : void
      {
         m_soliderCount = param1;
      }
      
      public function get barrackLv() : int
      {
         return m_barrackLv;
      }
      
      public function set barrackLv(param1:int) : void
      {
         m_barrackLv = param1;
      }
      
      public function get barrackName() : String
      {
         return m_barrackName;
      }
      
      public function set barrackName(param1:String) : void
      {
         m_barrackName = param1;
      }
      
      public function get barrackId() : int
      {
         return m_barrackId;
      }
      
      public function set barrackId(param1:int) : void
      {
         m_barrackId = param1;
      }
   }
}

