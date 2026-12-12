package ui.newGuide.panel
{
   public class GuideSkillItem
   {
      
      private var m_type:int;
      
      private var m_skillId:int;
      
      private var m_time:int;
      
      private var m_dir:int;
      
      private var m_desX:int;
      
      private var m_desY:int;
      
      private var m_moveSpeed:int;
      
      private var m_bulletVec:Vector.<GuideFlyItem>;
      
      private var m_startCallBack:Function;
      
      private var m_endCallBack:Function;
      
      public function GuideSkillItem(param1:int = 0, param2:int = 0, param3:int = 0, param4:int = 0, param5:int = 0, param6:int = 0, param7:int = 0)
      {
         super();
         this.m_type = param1;
         this.m_skillId = param2;
         this.m_time = param3;
         this.m_dir = param4;
         this.m_desX = param5;
         this.m_desY = param6;
         this.m_moveSpeed = param7;
      }
      
      public function setSkillData(param1:int, param2:int, param3:int = 0) : void
      {
         this.m_type = 1;
         this.m_skillId = param1;
         this.m_dir = param2;
         this.m_moveSpeed = param3;
      }
      
      public function setNormalAttackData(param1:int, param2:int, param3:int, param4:int = 0) : void
      {
         this.m_type = 4;
         this.m_skillId = param1;
         this.m_dir = param2;
         this.m_time = param3;
         this.m_moveSpeed = param4;
      }
      
      public function setStandData(param1:int, param2:int, param3:int) : void
      {
         this.m_type = 2;
         this.m_skillId = param1;
         this.m_dir = param2;
         this.m_time = param3;
      }
      
      public function setRunningData(param1:int, param2:int, param3:int, param4:int) : void
      {
         this.m_type = 3;
         this.m_time = param2;
         this.m_desX = param3;
         this.m_desY = param4;
      }
      
      public function setFlyItemVec(param1:Vector.<GuideFlyItem>) : void
      {
         m_bulletVec = param1;
      }
      
      public function start() : void
      {
         if(this.m_startCallBack != null)
         {
            this.m_startCallBack();
         }
      }
      
      public function setStartCallBack(param1:Function) : void
      {
         m_startCallBack = param1;
      }
      
      public function get type() : int
      {
         return this.m_type;
      }
      
      public function get skillId() : int
      {
         return this.m_skillId;
      }
      
      public function get time() : int
      {
         return this.m_time;
      }
      
      public function get dir() : int
      {
         return this.m_dir;
      }
      
      public function get desX() : int
      {
         return this.m_desX;
      }
      
      public function get desY() : int
      {
         return this.m_desY;
      }
      
      public function get moveSpeed() : int
      {
         return this.m_moveSpeed;
      }
      
      public function get bulletVec() : Vector.<GuideFlyItem>
      {
         return m_bulletVec;
      }
   }
}

