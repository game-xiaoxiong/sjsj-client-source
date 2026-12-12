package control.worldBoss
{
   import utils.DateManage;
   
   public class WorldBossData
   {
      
      private var m_isFinish:Boolean;
      
      private var m_appearTime:int;
      
      private var m_endTime:int;
      
      private var m_totalHP:int;
      
      private var m_currentHP:int;
      
      private var m_enterTime:int;
      
      public function WorldBossData()
      {
         super();
      }
      
      public function set appearTime(param1:int) : void
      {
         this.m_appearTime = param1;
      }
      
      public function set endTime(param1:int) : void
      {
         this.m_endTime = param1;
      }
      
      public function set enterTime(param1:int) : void
      {
         this.m_enterTime = param1;
      }
      
      public function get enterLastTime() : int
      {
         var _loc1_:Number = Number(DateManage.getInstance().getTime().getTime());
         return this.m_enterTime - _loc1_ / 1000 + 2;
      }
      
      public function get isAppear() : Boolean
      {
         if(this.m_isFinish)
         {
            return false;
         }
         var _loc1_:Number = Number(DateManage.getInstance().getTime().getTime());
         trace("世界boss时间：",_loc1_ / 1000,"出现时间:",this.m_appearTime,"消失时间:",this.m_endTime);
         if(_loc1_ / 1000 >= this.m_appearTime && _loc1_ / 1000 < this.m_endTime)
         {
            return true;
         }
         return false;
      }
      
      public function get nextTime() : int
      {
         return this.m_appearTime - DateManage.getInstance().getTime().getTime() / 1000;
      }
      
      public function set totalHP(param1:int) : void
      {
         this.m_totalHP = param1;
      }
      
      public function get totalHP() : int
      {
         return this.m_totalHP;
      }
      
      public function set currentHP(param1:int) : void
      {
         this.m_currentHP = param1;
      }
      
      public function get currentHP() : int
      {
         return this.m_currentHP;
      }
      
      public function set isFinish(param1:Boolean) : void
      {
         this.m_isFinish = param1;
      }
      
      public function get isFinish() : Boolean
      {
         return this.m_isFinish;
      }
   }
}

