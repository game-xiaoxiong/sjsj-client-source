package func.orbment
{
   public class OneOrbmentSlot
   {
      
      private var m_soulId:int;
      
      private var m_slot:int;
      
      private var m_limit:int;
      
      private var m_openLevel:int;
      
      private var m_maxLevel:int;
      
      private var m_linkOrder:int;
      
      public function OneOrbmentSlot(param1:Object)
      {
         var _loc2_:Array = null;
         super();
         var _loc3_:int = int(param1.SlotID);
         this.m_soulId = _loc3_ / 10;
         this.m_slot = _loc3_ % 10;
         if(param1.IsLimit == 1)
         {
            _loc2_ = String(param1.SlotLimit).split(",");
            m_limit = int(_loc2_[0]);
         }
         else
         {
            m_limit = 0;
         }
         this.m_openLevel = param1.OpenLevel;
         this.m_maxLevel = param1.MaxLv;
         this.m_linkOrder = param1.LinkOrder;
      }
      
      public function get soulId() : int
      {
         return this.m_soulId;
      }
      
      public function get slot() : int
      {
         return this.m_slot;
      }
      
      public function get limit() : int
      {
         return this.m_limit;
      }
      
      public function get openLevel() : int
      {
         return this.m_openLevel;
      }
      
      public function get maxLevel() : int
      {
         return this.m_maxLevel;
      }
      
      public function get linkOrder() : int
      {
         return this.m_linkOrder;
      }
   }
}

