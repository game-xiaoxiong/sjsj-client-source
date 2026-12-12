package control.room
{
   public class PK2KillCount
   {
      
      private var m_objId:int;
      
      private var m_killCount:int;
      
      private var m_killTotal:int;
      
      private var m_killMax:int;
      
      private var m_deadCount:int;
      
      private var m_totalDamage:int;
      
      private var m_undead:int = 1;
      
      private var m_isFirstBlood:Boolean;
      
      public function PK2KillCount(param1:int)
      {
         super();
         m_objId = param1;
      }
      
      public function get totalDamage() : int
      {
         return m_totalDamage;
      }
      
      public function set totalDamage(param1:int) : void
      {
         m_totalDamage = param1;
      }
      
      public function get deadCount() : int
      {
         return m_deadCount;
      }
      
      public function set deadCount(param1:int) : void
      {
         m_deadCount = param1;
      }
      
      public function get objId() : int
      {
         return m_objId;
      }
      
      public function get killCount() : int
      {
         return m_killCount;
      }
      
      public function set killCount(param1:int) : void
      {
         if(m_killCount != param1)
         {
            if(param1 >= 2)
            {
               PK2Control.getInstance().announce(1,[m_objId,param1]);
            }
         }
         m_killCount = param1;
      }
      
      public function get killTotal() : int
      {
         return m_killTotal;
      }
      
      public function set killTotal(param1:int) : void
      {
         if(param1 > 5)
         {
            param1 = 5;
         }
         m_killTotal = param1;
      }
      
      public function get killMax() : int
      {
         return m_killMax;
      }
      
      public function set killMax(param1:int) : void
      {
         if(param1 > 5)
         {
            param1 = 5;
         }
         m_killMax = param1;
      }
      
      public function get undead() : int
      {
         return m_undead;
      }
      
      public function set undead(param1:int) : void
      {
         m_undead = param1;
      }
      
      public function get isFirstBlood() : Boolean
      {
         return m_isFirstBlood;
      }
      
      public function set isFirstBlood(param1:Boolean) : void
      {
         if(m_isFirstBlood != param1 && param1)
         {
            PK2Control.getInstance().announce(0,[m_objId]);
         }
         m_isFirstBlood = param1;
      }
   }
}

