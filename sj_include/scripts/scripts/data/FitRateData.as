package data
{
   import cfg.*;
   import data.player.PlayerModel;
   
   public class FitRateData
   {
      
      public static var m_Str_AttackStrengthRate:int;
      
      public static var m_AttackStrength_AttackPhyRate:Number;
      
      public static var m_Int_MagicStrengthRate:int;
      
      public static var m_MagicStrength_AttackMpRate:Number;
      
      public static var m_Agi_NicetyRate:int;
      
      public static var m_Agi_JoukRate:int;
      
      public static var m_Dex_CriticalRate:int;
      
      public static var m_DefUseRate:Number;
      
      public static var m_Cri_CriticalRate:int;
      
      public static var m_NicetyRate:int;
      
      public static var m_Sta_Hp:Number;
      
      public static var m_Lv_jouk:Number;
      
      public static var m_lv_maxHP:Number;
      
      public static var m_lv_maxMP:Number;
      
      public static var m_Know_attack:Number;
      
      public static const m_str:int = 18;
      
      public static const m_int:int = 19;
      
      public static const m_Sta:int = 20;
      
      public static const m_Dex:int = 21;
      
      public static const m_Agi:int = 22;
      
      public static const m_waterProp:int = 23;
      
      public static const m_fireProp:int = 24;
      
      public static const m_thunderProp:int = 25;
      
      public static const m_poisonProp:int = 26;
      
      public static const m_allProp:int = 27;
      
      public static const m_defPhy:int = 8;
      
      public static const m_defMp:int = 9;
      
      public static const m_attackStrength:int = 37;
      
      public static const m_magicStrength:int = 38;
      
      public static const m_nicety:int = 10;
      
      public static const m_crit:int = 12;
      
      public static const m_jouk:int = 11;
      
      public static const m_phyPenetration:int = 28;
      
      public static const m_magicPenetration:int = 29;
      
      public static const m_critDamageLevel:int = 30;
      
      public static const m_tenacityLevel:int = 31;
      
      public static const m_attackAff:int = 32;
      
      public static const m_MaxHp:int = 2;
      
      public static const m_MaxMp:int = 3;
      
      public static const m_phyImmunity:int = 33;
      
      public static const m_magicImmunity:int = 34;
      
      public static const m_HpRecover:int = 4;
      
      public static const m_MpRecover:int = 5;
      
      public static const m_moveSpeed:int = 13;
      
      public static const m_jumpLevel:int = 36;
      
      public static const m_AttackPhy:int = 7;
      
      public static const m_AttackMp:int = 6;
      
      public static const m_fendRate:int = 35;
      
      public static const PROP_MAX:int = 40;
      
      public static const m_canShift:int = 0;
      
      public static const m_NoShift:int = 1;
      
      private static var isInit:Boolean = false;
      
      public function FitRateData()
      {
         super();
      }
      
      private static function initAllRate() : void
      {
         var _loc1_:XML = Global.g_ResourcesManager.getResXML("fitRate");
         var _loc2_:XML = Global.g_ResourcesManager.getResXML("PlayerGrowData");
         m_Agi_JoukRate = int(_loc1_.element.@Agi_JoukRate);
         m_Agi_NicetyRate = int(_loc1_.element.@Agi_NicetyRate);
         m_AttackStrength_AttackPhyRate = Number(_loc1_.element.@AttackStrength_AttackPhyRate);
         m_Cri_CriticalRate = int(_loc1_.element.@Cri_CriticalRate);
         m_DefUseRate = Number(_loc1_.element.@DefUseRate);
         m_Dex_CriticalRate = int(_loc1_.element.@Dex_CriticalRate);
         m_Int_MagicStrengthRate = int(_loc1_.element.@Int_MagicStrengthRate);
         m_MagicStrength_AttackMpRate = Number(_loc1_.element.@MagicStrength_AttackMpRate);
         m_NicetyRate = int(_loc1_.element.@NicetyRate);
         m_Str_AttackStrengthRate = int(_loc1_.element.@Str_AttackStrengthRate);
         m_Sta_Hp = int(_loc1_.element.@Str_hpRate);
         m_Lv_jouk = int(_loc1_.element.@LV_JoukRate);
         m_lv_maxHP = int(_loc1_.element.@Level_MaxHpRa);
         m_lv_maxMP = int(_loc1_.element.@Level_MaxMpRa);
         isInit = true;
      }
      
      public static function changePlayerData(param1:int, param2:Array) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Number = NaN;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Number = NaN;
         if(!PlayerModel.me)
         {
            return;
         }
         if(!isInit)
         {
            initAllRate();
         }
         if(param1 >= 1)
         {
            PlayerModel.me.strength += param2[m_str];
            PlayerModel.me.intelligence += param2[m_int];
            PlayerModel.me.stamina += param2[m_Sta];
            PlayerModel.me.dexterous += param2[m_Dex];
            PlayerModel.me.agile += param2[m_Agi];
            PlayerModel.me.waterEff += param2[m_waterProp] + param2[m_allProp];
            PlayerModel.me.fireEff += param2[m_fireProp] + param2[m_allProp];
            PlayerModel.me.thunderEff += param2[m_thunderProp] + param2[m_allProp];
            PlayerModel.me.poisonEff += param2[m_poisonProp] + param2[m_allProp];
            PlayerModel.me.physicsRecovery += param2[m_defPhy];
            PlayerModel.me.magicRecovery += param2[m_defMp];
            _loc3_ = getStr_AttackStrengthRate(param2[m_str]);
            _loc4_ = getInt_MagicStrengthRate(param2[m_int]);
            PlayerModel.me.physicsAttack += getAttackStrength_AttackPhyRate(_loc3_ + param2[m_attackStrength]) + param2[m_AttackPhy];
            PlayerModel.me.magicAttack += getMagicStrength_AttackMpRate(_loc4_ + param2[m_magicStrength]) + param2[m_AttackMp];
            PlayerModel.me.strictfp += getAgi_NicetyRate(param2[m_Agi]) + param2[m_nicety];
            PlayerModel.me.jouk += param2[m_jouk];
            PlayerModel.me.knowing += getDex_CriticalRate(param2[m_Dex]) + param2[m_crit];
            _loc5_ = getDex_CriticalRate(param2[m_Dex]);
            PlayerModel.me.knowingCrt += getKnowing_attack(_loc5_);
            PlayerModel.me.maxHP += getSta_HP(param2[m_Sta]) + param2[m_MaxHp];
            PlayerModel.me.maxMP += param2[m_MaxMp];
         }
         else
         {
            PlayerModel.me.strength -= param2[m_str];
            PlayerModel.me.intelligence -= param2[m_int];
            PlayerModel.me.stamina -= param2[m_Sta];
            PlayerModel.me.dexterous -= param2[m_Dex];
            PlayerModel.me.agile -= param2[m_Agi];
            PlayerModel.me.waterEff -= param2[m_waterProp] + param2[m_allProp];
            PlayerModel.me.fireEff -= param2[m_fireProp] + param2[m_allProp];
            PlayerModel.me.thunderEff -= param2[m_thunderProp] + param2[m_allProp];
            PlayerModel.me.poisonEff -= param2[m_poisonProp] + param2[m_allProp];
            PlayerModel.me.physicsRecovery -= param2[m_defPhy];
            PlayerModel.me.magicRecovery -= param2[m_defMp];
            _loc6_ = getStr_AttackStrengthRate(param2[m_str]);
            _loc7_ = getInt_MagicStrengthRate(param2[m_int]);
            PlayerModel.me.physicsAttack -= getAttackStrength_AttackPhyRate(_loc6_ + param2[m_attackStrength]) + param2[m_AttackPhy];
            PlayerModel.me.magicAttack -= getMagicStrength_AttackMpRate(_loc7_ + param2[m_magicStrength]) + param2[m_AttackMp];
            PlayerModel.me.strictfp -= getAgi_NicetyRate(param2[m_Agi]) + param2[m_nicety];
            PlayerModel.me.jouk -= param2[m_jouk];
            PlayerModel.me.knowing -= getDex_CriticalRate(param2[m_Dex]) + param2[m_crit];
            _loc8_ = getDex_CriticalRate(param2[m_Dex]);
            PlayerModel.me.knowingCrt -= getKnowing_attack(_loc8_);
            PlayerModel.me.maxHP -= getSta_HP(param2[m_Sta]) + param2[m_MaxHp];
            PlayerModel.me.maxMP -= param2[m_MaxMp];
         }
      }
      
      public static function getPlayerBaseData(param1:int, param2:int) : PlayerData
      {
         var _arg1:int = param1;
         var _arg2:int = param2;
         var t_data:* = null;
         var t_dataBegin:* = null;
         var t_listBegin:* = null;
         var t_listGrow:* = null;
         var t_playerData:* = null;
         var base_Sta:* = NaN;
         var base_Str:* = NaN;
         var base_Dex:* = NaN;
         var base_Agi:* = NaN;
         var base_Int:* = NaN;
         var base_HP:* = NaN;
         var base_MP:* = NaN;
         var _classID:* = _arg1;
         var _lev:* = _arg2;
         if(!isInit)
         {
            initAllRate();
         }
         t_data = Global.g_ResourcesManager.getResXML("PlayerGrowData");
         t_dataBegin = Global.g_ResourcesManager.getResXML("CareerParameterData");
         t_listBegin = t_dataBegin.element.(@CareerId == _classID);
         t_listGrow = t_data.element.(@CareerId == _classID).(@Level == _lev);
         t_playerData = new PlayerData();
         base_Sta = Number(t_listGrow.attribute("Sta"));
         base_Str = Number(t_listGrow.attribute("Str"));
         base_Dex = Number(t_listGrow.attribute("Dex"));
         base_Agi = Number(t_listGrow.attribute("Agi"));
         base_Int = Number(t_listGrow.attribute("Int"));
         base_HP = Number(t_listBegin.attribute("Hp"));
         base_MP = Number(t_listBegin.attribute("Mp"));
         t_playerData.stamina = base_Sta;
         t_playerData.strength = base_Str;
         t_playerData.intelligence = base_Int;
         t_playerData.dexterous = base_Dex;
         t_playerData.agile = base_Agi;
         t_playerData.maxHP = base_HP + getSta_HP(t_playerData.stamina) + getLv_maxHP(_lev);
         t_playerData.maxMP = base_MP + getLv_maxMP(_lev);
         t_playerData.physicsAttack = int(t_listBegin.attribute("AttackPhy")) + getAttackStrength_AttackPhyRate(getStr_AttackStrengthRate(t_playerData.strength));
         t_playerData.magicAttack = int(t_listBegin.attribute("AttackMp")) + getMagicStrength_AttackMpRate(getInt_MagicStrengthRate(t_playerData.intelligence));
         t_playerData.strictfp = int(t_listBegin.attribute("Nicety") + getAgi_NicetyRate(t_playerData.agile));
         t_playerData.jouk = int(t_listBegin.attribute("Jouk") + getLv_jouk(_lev));
         t_playerData.knowing = int(t_listBegin.attribute("Cri") + getDex_CriticalRate(t_playerData.dexterous));
         t_playerData.knowingCrt = int(t_listBegin.attribute("CriticalRate")) + getKnowing_attack(t_playerData.knowing) / (t_playerData.knowing + int(t_listBegin.attribute("CriticalFix")));
         t_playerData.speed = int(t_listBegin.attribute("MoveSpeed"));
         t_playerData.physicsRecovery = 0;
         t_playerData.magicRecovery = 0;
         t_playerData.waterEff = int(t_listBegin.attribute("Water"));
         t_playerData.fireEff = int(t_listBegin.attribute("Fire"));
         t_playerData.thunderEff = int(t_listBegin.attribute("Thunder"));
         t_playerData.poisonEff = int(t_listBegin.attribute("Poison"));
         return t_playerData;
      }
      
      private static function getStr_AttackStrengthRate(param1:Number) : int
      {
         return param1 * m_Str_AttackStrengthRate;
      }
      
      private static function getAttackStrength_AttackPhyRate(param1:Number) : int
      {
         return param1 * m_AttackStrength_AttackPhyRate;
      }
      
      public static function getStr_PhyAttack(param1:Number) : int
      {
         return getAttackStrength_AttackPhyRate(getStr_AttackStrengthRate(param1));
      }
      
      private static function getInt_MagicStrengthRate(param1:Number) : int
      {
         return param1 * m_Int_MagicStrengthRate;
      }
      
      private static function getMagicStrength_AttackMpRate(param1:Number) : int
      {
         return param1 * m_MagicStrength_AttackMpRate;
      }
      
      public static function getInt_MpAttack(param1:Number) : int
      {
         return getMagicStrength_AttackMpRate(getInt_MagicStrengthRate(param1));
      }
      
      public static function getDex_CriticalRate(param1:Number) : int
      {
         return param1 * m_Dex_CriticalRate;
      }
      
      public static function getAgi_NicetyRate(param1:Number) : int
      {
         return param1 * m_Agi_NicetyRate;
      }
      
      public static function getSta_HP(param1:Number) : int
      {
         return param1 * m_Sta_Hp;
      }
      
      public static function getLv_jouk(param1:int) : int
      {
         return param1 * m_Lv_jouk;
      }
      
      public static function getLv_maxHP(param1:int) : int
      {
         return param1 * m_lv_maxHP;
      }
      
      public static function getLv_maxMP(param1:int) : int
      {
         return param1 * m_lv_maxMP;
      }
      
      public static function getKnowing_attack(param1:int) : int
      {
         return param1 * m_Know_attack;
      }
   }
}

