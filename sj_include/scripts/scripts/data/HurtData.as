package data
{
   public class HurtData
   {
      
      public var m_delayTime:int;
      
      public var m_skillID:int;
      
      public var m_attackerID:int;
      
      public var m_attackerDir:int;
      
      public var m_attackerAction:int;
      
      public var m_hurterID:int;
      
      public var m_hurterAction:int;
      
      public var m_hurterMP:int;
      
      public var m_hurterHP:int;
      
      private var m_m_crit:int;
      
      private var m_hurterXMove:int;
      
      public var m_hurterYMove:int;
      
      public var m_hurterHMove:int;
      
      public var m_attackerX:int;
      
      public var m_attackerY:int;
      
      public var m_attackerH:int;
      
      public var m_finalHP:int;
      
      public var m_isAllDeadID:int;
      
      public var activeType:int;
      
      public var isRestraint:int;
      
      public var moveTime1:int;
      
      public var moveTime2:int;
      
      public var checkHitBlock:Boolean;
      
      public var checkHitBlockMove:Array = [0,0,0];
      
      public var checkHitBlockTime:int = 0;
      
      public function HurtData()
      {
         super();
      }
      
      public function get m_crit() : int
      {
         return this.m_m_crit;
      }
      
      public function set m_crit(param1:int) : void
      {
         this.m_m_crit = param1;
      }
      
      public function get hurterXMove() : int
      {
         return this.m_hurterXMove;
      }
      
      public function set hurterXMove(param1:int) : void
      {
         this.m_hurterXMove = param1;
      }
   }
}

