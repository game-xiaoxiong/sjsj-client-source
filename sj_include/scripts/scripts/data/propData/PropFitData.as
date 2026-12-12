package data.propData
{
   import common.common_define;
   import data.soulAttrCalculater.OperateUnit;
   import utils.ConfigUtil;
   
   public class PropFitData extends PropBaseData
   {
      
      private var m_fitID:uint;
      
      private var m_point:uint;
      
      private var m_curDurability:Number;
      
      private var m_maxDurability:uint;
      
      private var m_consolidateNum:uint;
      
      private var m_maxConsolidateNum:uint;
      
      private var m_inlay:uint;
      
      private var m_vocation:String;
      
      private var m_childSort:uint;
      
      private var m_fixPrice:uint;
      
      private var m_bloodThirst:uint;
      
      private var m_socket1:int;
      
      private var m_socket2:int;
      
      private var m_socket3:int;
      
      private var m_enhence1:int;
      
      private var m_enhence2:int;
      
      private var m_enhence3:int;
      
      private var m_weaponKind:int;
      
      private var m_strength:Number;
      
      private var m_intelligence:Number;
      
      private var m_stamina:Number;
      
      private var m_agile:Number;
      
      private var m_dexterous:Number;
      
      private var m_strictfp:int;
      
      private var m_critical:Number;
      
      private var m_ten:Number;
      
      private var m_def:Number;
      
      private var m_atk:Number;
      
      private var m_woodEff:Number;
      
      private var m_earthEff:Number;
      
      private var m_jadeSkillKind:int;
      
      private var m_jadeSkillID:int;
      
      private var m_jadeType:int;
      
      private var m_maxHPadd:Number;
      
      private var m_maxMPadd:Number;
      
      private var m_waterEff:Number;
      
      private var m_fireEff:Number;
      
      private var m_thunderEff:Number;
      
      private var m_poisonEff:Number;
      
      private var m_physicsAttack:int;
      
      private var m_physicsRecovery:int;
      
      private var m_magicAttack:int;
      
      private var m_magicRecovery:int;
      
      private var m_attackStrength:int;
      
      private var m_magicStrength:int;
      
      private var m_jouk:int;
      
      private var m_knowing:int;
      
      private var m_HPback:uint;
      
      private var m_MPback:uint;
      
      private var m_moveSpeed:int;
      
      private var m_knowingCrt:int;
      
      private var m_jumpSpeed:int;
      
      private var m_bloodlustID:String;
      
      private var m_bloodlustValue:String;
      
      private var m_suitId:int;
      
      private var m_shiftId:int;
      
      private var m_restrictedArea:String;
      
      private var m_randomable:int;
      
      private var m_descString:Array;
      
      private var m_needSoul:int;
      
      private var m_needSex:int;
      
      private var m_buyGroupLimit:int;
      
      private var m_extraAtk:int;
      
      private var m_extraHit:int;
      
      private var m_extraCrit:int;
      
      public function PropFitData()
      {
         super();
      }
      
      public function get extraCrit() : int
      {
         return this.m_extraCrit;
      }
      
      public function get extraHit() : int
      {
         return this.m_extraHit;
      }
      
      public function get extraAtk() : int
      {
         return this.m_extraAtk;
      }
      
      public function get weaponKind() : int
      {
         return this.m_weaponKind;
      }
      
      public function set weaponKind(param1:int) : void
      {
         this.m_weaponKind = param1;
      }
      
      public function get shiftId() : int
      {
         return this.m_shiftId;
      }
      
      public function set shiftId(param1:int) : void
      {
         this.m_shiftId = param1;
      }
      
      public function get suitId() : int
      {
         return this.m_suitId;
      }
      
      public function set suitId(param1:int) : void
      {
         this.m_suitId = param1;
      }
      
      public function get bloodlustID() : String
      {
         return this.m_bloodlustID;
      }
      
      public function set bloodlustID(param1:String) : void
      {
         this.m_bloodlustID = param1;
      }
      
      public function get bloodlustValue() : String
      {
         return this.m_bloodlustValue;
      }
      
      public function set bloodlustValue(param1:String) : void
      {
         this.m_bloodlustValue = param1;
      }
      
      public function get fitID() : uint
      {
         return this.m_fitID;
      }
      
      public function set fitID(param1:uint) : void
      {
         this.m_fitID = param1;
      }
      
      public function get point() : uint
      {
         return this.m_point;
      }
      
      public function set point(param1:uint) : void
      {
         this.m_point = param1;
      }
      
      public function get curDurability() : Number
      {
         return this.m_curDurability;
      }
      
      public function set curDurability(param1:Number) : void
      {
         this.m_curDurability = param1;
      }
      
      public function get maxDurability() : uint
      {
         return this.m_maxDurability;
      }
      
      public function set maxDurability(param1:uint) : void
      {
         this.m_maxDurability = param1;
      }
      
      public function get consolidateNum() : uint
      {
         return this.m_consolidateNum;
      }
      
      public function set consolidateNum(param1:uint) : void
      {
         this.m_consolidateNum = param1;
      }
      
      public function get inlay() : uint
      {
         return this.m_inlay;
      }
      
      public function set inlay(param1:uint) : void
      {
         this.m_inlay = param1;
      }
      
      public function get vocation() : String
      {
         return this.m_vocation;
      }
      
      public function set vocation(param1:String) : void
      {
         this.m_vocation = param1;
      }
      
      public function get childSort() : uint
      {
         return this.m_childSort;
      }
      
      public function set childSort(param1:uint) : void
      {
         this.m_childSort = param1;
      }
      
      public function get fixPrice() : uint
      {
         return this.m_fixPrice;
      }
      
      public function set fixPrice(param1:uint) : void
      {
         this.m_fixPrice = param1;
      }
      
      public function get strength() : Number
      {
         return this.m_strength;
      }
      
      public function set strength(param1:Number) : void
      {
         this.m_strength = param1;
      }
      
      public function get intelligence() : Number
      {
         return this.m_intelligence;
      }
      
      public function set intelligence(param1:Number) : void
      {
         this.m_intelligence = param1;
      }
      
      public function get stamina() : Number
      {
         return this.m_stamina;
      }
      
      public function set stamina(param1:Number) : void
      {
         this.m_stamina = param1;
      }
      
      public function get agile() : Number
      {
         return this.m_agile;
      }
      
      public function set agile(param1:Number) : void
      {
         this.m_agile = param1;
      }
      
      public function get strictfp() : int
      {
         return this.m_strictfp;
      }
      
      public function set strictfp(param1:int) : void
      {
         this.m_strictfp = param1;
      }
      
      public function get physicsAttack() : int
      {
         return this.m_physicsAttack;
      }
      
      public function set physicsAttack(param1:int) : void
      {
         this.m_physicsAttack = param1;
      }
      
      public function get physicsRecovery() : int
      {
         return this.m_physicsRecovery;
      }
      
      public function set physicsRecovery(param1:int) : void
      {
         this.m_physicsRecovery = param1;
      }
      
      public function get magicAttack() : int
      {
         return this.m_magicAttack;
      }
      
      public function set magicAttack(param1:int) : void
      {
         this.m_magicAttack = param1;
      }
      
      public function get magicRecovery() : int
      {
         return this.m_magicRecovery;
      }
      
      public function set magicRecovery(param1:int) : void
      {
         this.m_magicRecovery = param1;
      }
      
      public function get dexterous() : Number
      {
         return this.m_dexterous;
      }
      
      public function set dexterous(param1:Number) : void
      {
         this.m_dexterous = param1;
      }
      
      public function get jouk() : int
      {
         return this.m_jouk;
      }
      
      public function set jouk(param1:int) : void
      {
         this.m_jouk = param1;
      }
      
      public function get knowing() : int
      {
         return this.m_knowing;
      }
      
      public function set knowing(param1:int) : void
      {
         this.m_knowing = param1;
      }
      
      public function get HPback() : uint
      {
         return this.m_HPback;
      }
      
      public function set HPback(param1:uint) : void
      {
         this.m_HPback = param1;
      }
      
      public function get MPback() : uint
      {
         return this.m_MPback;
      }
      
      public function set MPback(param1:uint) : void
      {
         this.m_MPback = param1;
      }
      
      public function get waterEff() : Number
      {
         return this.m_waterEff;
      }
      
      public function set waterEff(param1:Number) : void
      {
         this.m_waterEff = param1;
      }
      
      public function get fireEff() : Number
      {
         return this.m_fireEff;
      }
      
      public function set fireEff(param1:Number) : void
      {
         this.m_fireEff = param1;
      }
      
      public function get thunderEff() : Number
      {
         return this.m_thunderEff;
      }
      
      public function set thunderEff(param1:Number) : void
      {
         this.m_thunderEff = param1;
      }
      
      public function get poisonEff() : Number
      {
         return this.m_poisonEff;
      }
      
      public function set poisonEff(param1:Number) : void
      {
         this.m_poisonEff = param1;
      }
      
      public function get maxHPadd() : Number
      {
         return this.m_maxHPadd;
      }
      
      public function set maxHPadd(param1:Number) : void
      {
         this.m_maxHPadd = param1;
      }
      
      public function get maxMPadd() : Number
      {
         return this.m_maxMPadd;
      }
      
      public function set maxMPadd(param1:Number) : void
      {
         this.m_maxMPadd = param1;
      }
      
      public function get moveSpeed() : int
      {
         return this.m_moveSpeed;
      }
      
      public function set moveSpeed(param1:int) : void
      {
         this.m_moveSpeed = param1;
      }
      
      public function get knowingCrt() : int
      {
         return this.m_knowingCrt;
      }
      
      public function set knowingCrt(param1:int) : void
      {
         this.m_knowingCrt = param1;
      }
      
      public function get jumpSpeed() : int
      {
         return this.m_jumpSpeed;
      }
      
      public function set jumpSpeed(param1:int) : void
      {
         this.m_jumpSpeed = param1;
      }
      
      public function get maxConsolidateNum() : uint
      {
         return this.m_maxConsolidateNum;
      }
      
      public function set maxConsolidateNum(param1:uint) : void
      {
         this.m_maxConsolidateNum = param1;
      }
      
      public function get attackStrength() : int
      {
         return this.m_attackStrength;
      }
      
      public function set attackStrength(param1:int) : void
      {
         this.m_attackStrength = param1;
      }
      
      public function get magicStrength() : int
      {
         return this.m_magicStrength;
      }
      
      public function set magicStrength(param1:int) : void
      {
         this.m_magicStrength = param1;
      }
      
      public function get bloodThirst() : uint
      {
         return this.m_bloodThirst;
      }
      
      public function set bloodThirst(param1:uint) : void
      {
         this.m_bloodThirst = param1;
      }
      
      public function get enhence1() : int
      {
         return this.m_enhence1;
      }
      
      public function set enhence1(param1:int) : void
      {
         this.m_enhence1 = param1;
      }
      
      public function get enhence2() : int
      {
         return this.m_enhence2;
      }
      
      public function set enhence2(param1:int) : void
      {
         this.m_enhence2 = param1;
      }
      
      public function get enhence3() : int
      {
         return this.m_enhence3;
      }
      
      public function set enhence3(param1:int) : void
      {
         this.m_enhence3 = param1;
      }
      
      public function get socket1() : int
      {
         return this.m_socket1;
      }
      
      public function set socket1(param1:int) : void
      {
         this.m_socket1 = param1;
      }
      
      public function get socket2() : int
      {
         return this.m_socket2;
      }
      
      public function set socket2(param1:int) : void
      {
         this.m_socket2 = param1;
      }
      
      public function get socket3() : int
      {
         return this.m_socket3;
      }
      
      public function set socket3(param1:int) : void
      {
         this.m_socket3 = param1;
      }
      
      public function get restrictedArea() : String
      {
         return this.m_restrictedArea;
      }
      
      public function set restrictedArea(param1:String) : void
      {
         this.m_restrictedArea = param1;
      }
      
      public function get randomable() : int
      {
         return this.m_randomable;
      }
      
      public function set randomable(param1:int) : void
      {
         this.m_randomable = param1;
      }
      
      public function get critical() : Number
      {
         return this.m_critical;
      }
      
      public function set critical(param1:Number) : void
      {
         this.m_critical = param1;
      }
      
      public function get ten() : Number
      {
         return this.m_ten;
      }
      
      public function set ten(param1:Number) : void
      {
         this.m_ten = param1;
      }
      
      public function get def() : Number
      {
         return this.m_def;
      }
      
      public function set def(param1:Number) : void
      {
         this.m_def = param1;
      }
      
      public function get atk() : Number
      {
         return this.m_atk;
      }
      
      public function set atk(param1:Number) : void
      {
         this.m_atk = param1;
      }
      
      public function get woodEff() : Number
      {
         return this.m_woodEff;
      }
      
      public function set woodEff(param1:Number) : void
      {
         this.m_woodEff = param1;
      }
      
      public function get earthEff() : Number
      {
         return this.m_earthEff;
      }
      
      public function set earthEff(param1:Number) : void
      {
         this.m_earthEff = param1;
      }
      
      public function get jadeSkillKind() : int
      {
         return this.m_jadeSkillKind;
      }
      
      public function set jadeSkillKind(param1:int) : void
      {
         this.m_jadeSkillKind = param1;
      }
      
      public function get jadeSkillID() : int
      {
         return this.m_jadeSkillID;
      }
      
      public function set jadeSkillID(param1:int) : void
      {
         this.m_jadeSkillID = param1;
      }
      
      public function get jadeType() : int
      {
         return this.m_jadeType;
      }
      
      public function set jadeType(param1:int) : void
      {
         this.m_jadeType = param1;
      }
      
      public function get descString() : Array
      {
         if(this.m_descString == null)
         {
            this.m_descString = new Array();
         }
         return this.m_descString;
      }
      
      public function set descString(param1:Array) : void
      {
         var _loc3_:OperateUnit = null;
         this.m_descString = param1;
         if(param1 == null)
         {
            return;
         }
         var _loc2_:int = 0;
         while(_loc2_ < this.m_descString.length)
         {
            _loc3_ = ConfigUtil.analyseSubAttrOperate(this.m_descString[_loc2_]);
            this.m_extraAtk += ConfigUtil.calAtk(_loc3_);
            this.m_extraHit += ConfigUtil.calHit(_loc3_);
            this.m_extraCrit += ConfigUtil.calCrit(_loc3_);
            _loc2_++;
         }
      }
      
      public function get lessGold() : int
      {
         var _loc1_:int = 0;
         var _loc2_:String = null;
         var _loc3_:Array = null;
         for each(_loc2_ in this.m_descString)
         {
            _loc3_ = _loc2_.split(",");
            if(_loc3_[0] == "LESS_GOLD")
            {
               _loc1_ += _loc3_[1];
            }
         }
         return _loc1_;
      }
      
      public function isSoulBall() : Boolean
      {
         if(itemId >= common_define.MIN_SOUL_ID && itemId <= common_define.MAX_SOUL_ID)
         {
            return true;
         }
         return false;
      }
      
      public function get needSoul() : int
      {
         return this.m_needSoul;
      }
      
      public function set needSoul(param1:int) : void
      {
         this.m_needSoul = param1;
      }
      
      public function get needSex() : int
      {
         return this.m_needSex;
      }
      
      public function set needSex(param1:int) : void
      {
         this.m_needSex = param1;
      }
      
      public function get buyGroupLimit() : int
      {
         return this.m_buyGroupLimit;
      }
      
      public function set buyGroupLimit(param1:int) : void
      {
         this.m_buyGroupLimit = param1;
      }
   }
}

