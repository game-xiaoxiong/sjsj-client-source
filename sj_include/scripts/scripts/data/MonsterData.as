package data
{
   import data.map.MonsterAI;
   
   public class MonsterData extends RoleData
   {
      
      private var m_waterEff:Number;
      
      private var m_fireEff:Number;
      
      private var m_thunderEff:Number;
      
      private var m_poisonEff:Number;
      
      private var m_aiID:int;
      
      private var m_desPlayerID:int;
      
      private var m_bodyID:int;
      
      private var m_curArmsID:int;
      
      private var m_jumpPower:int;
      
      private var m_protect:Boolean;
      
      public var isDeath:Boolean = false;
      
      public var delayRemove:Boolean = false;
      
      public var m_isMove:Boolean = false;
      
      public var masterId:int;
      
      public var checkWidth:int;
      
      public var checkHeight:int;
      
      public var clientAI:Boolean = false;
      
      public var stopWalkAI:Boolean = false;
      
      public var bahaviacTreeName:String;
      
      public var beClientAI:Boolean = false;
      
      public var beClientAITarget:int = 0;
      
      public var monsetAIData:MonsterAI;
      
      public function MonsterData()
      {
         super();
         super.h = 0;
         super.speedZ = 0;
      }
      
      public function get protect() : Boolean
      {
         return this.m_protect;
      }
      
      public function set protect(param1:Boolean) : void
      {
         this.m_protect = param1;
      }
      
      public function get jumpPower() : int
      {
         return this.m_jumpPower;
      }
      
      public function set jumpPower(param1:int) : void
      {
         this.m_jumpPower = param1;
      }
      
      public function get curArmsID() : int
      {
         return this.m_curArmsID;
      }
      
      public function set curArmsID(param1:int) : void
      {
         this.m_curArmsID = param1;
      }
      
      public function get bodyID() : int
      {
         return this.m_bodyID;
      }
      
      public function set bodyID(param1:int) : void
      {
         this.m_bodyID = param1;
      }
      
      public function get poisonEff() : Number
      {
         return this.m_poisonEff;
      }
      
      public function set poisonEff(param1:Number) : void
      {
         this.m_poisonEff = param1;
      }
      
      public function get thunderEff() : Number
      {
         return this.m_thunderEff;
      }
      
      public function set thunderEff(param1:Number) : void
      {
         this.m_thunderEff = param1;
      }
      
      public function get fireEff() : Number
      {
         return this.m_fireEff;
      }
      
      public function set fireEff(param1:Number) : void
      {
         this.m_fireEff = param1;
      }
      
      public function get waterEff() : Number
      {
         return this.m_waterEff;
      }
      
      public function set waterEff(param1:Number) : void
      {
         this.m_waterEff = param1;
      }
      
      public function get aiID() : int
      {
         return this.m_aiID;
      }
      
      public function set aiID(param1:int) : void
      {
         this.m_aiID = param1;
      }
      
      public function get desPlayerID() : int
      {
         return this.m_desPlayerID;
      }
      
      public function set desPlayerID(param1:int) : void
      {
         this.m_desPlayerID = param1;
      }
   }
}

