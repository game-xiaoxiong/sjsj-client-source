package ui.evaluate
{
   public class EvaluateData
   {
      
      public static const HURT_COUNT:int = 0;
      
      public static const PASS_TIME:int = 1;
      
      public static const MAX_HIT:int = 2;
      
      public static const DEATH_COUNT:int = 3;
      
      public static const KILLING_ENEMY:int = 4;
      
      public static const typeArr:Array = ["Fla_HurtCount_Png","Fla_PassTime_Png","Fla_MaxHit_Png","Fla_DeathCount_Png","Fla_KillingEnemy_Png"];
      
      public static const speedArr:Array = [500,100,100,3000,8000,8000];
      
      private var m_showArr:Array;
      
      private var m_showItem:Boolean;
      
      private var m_showNew:Boolean;
      
      private var m_showTeam:Boolean;
      
      private var m_valueArr:Array;
      
      private var m_evaluateArr:Array;
      
      private var m_totalEvaluate:int;
      
      private var m_modeDescribe:String;
      
      private var m_energyArr:Array;
      
      private var m_itemNum:int;
      
      private var m_itemId:int;
      
      public function EvaluateData(param1:Array, param2:Boolean, param3:Boolean, param4:Boolean)
      {
         super();
         this.m_showArr = param1;
         this.m_showItem = param2;
         this.m_showNew = param3;
         this.m_showTeam = param4;
         m_valueArr = [];
         m_evaluateArr = [];
         m_energyArr = [];
      }
      
      public function get showItem() : Boolean
      {
         return this.m_showItem;
      }
      
      public function get showNew() : Boolean
      {
         return this.m_showNew;
      }
      
      public function setItem(param1:int, param2:int, param3:int) : void
      {
         this.m_valueArr[param1] = param2;
         this.m_evaluateArr[param1] = param3;
      }
      
      public function getItemValue(param1:int) : int
      {
         return this.m_valueArr[param1] as int;
      }
      
      public function getItemEvaluate(param1:int) : int
      {
         return this.m_evaluateArr[param1] as int;
      }
      
      public function set totalEvaluate(param1:int) : void
      {
         this.m_totalEvaluate = param1;
      }
      
      public function get totalEvaluate() : int
      {
         return this.m_totalEvaluate;
      }
      
      public function setEnergy(param1:int, param2:int, param3:int) : void
      {
         m_energyArr[0] = param1;
         m_energyArr[1] = param2;
         m_energyArr[2] = param3;
      }
      
      public function get passEnergy() : int
      {
         return this.m_energyArr[0];
      }
      
      public function get evaluateEnergy() : int
      {
         return this.m_energyArr[1];
      }
      
      public function get teamEnergy() : int
      {
         return this.m_energyArr[2];
      }
      
      public function get showArray() : Array
      {
         return this.m_showArr;
      }
      
      public function set modeDescribe(param1:String) : void
      {
         this.m_modeDescribe = param1;
      }
      
      public function get modeDescribe() : String
      {
         return this.m_modeDescribe;
      }
      
      public function get itemNum() : int
      {
         return this.m_itemNum;
      }
      
      public function set itemNum(param1:int) : void
      {
         this.m_itemNum = param1;
      }
      
      public function get itemId() : int
      {
         return this.m_itemId;
      }
      
      public function set itemId(param1:int) : void
      {
         this.m_itemId = param1;
      }
      
      public function get showTeam() : Boolean
      {
         return this.m_showTeam;
      }
      
      public function set showItem(param1:Boolean) : void
      {
         this.m_showItem = param1;
      }
   }
}

