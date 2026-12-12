package utils
{
   import cfg.constCFG;
   import control.load.ResetBitmap;
   import data.AbsIconData;
   import data.medal.MedalItemData;
   import data.propData.PropBaseData;
   import data.propData.WeaponGhostData;
   import data.skill.SkillData;
   import data.skill.SkillIdData;
   import data.soul.SoulAbilityExtend;
   import flash.display.Bitmap;
   import ui.properties.TypeSetting;
   import uiComponent.tip.weaponSoulTipsData;
   
   public class DataUtils
   {
      
      public function DataUtils()
      {
         super();
      }
      
      public static function getIconTipContent(param1:AbsIconData, param2:Boolean = false) : String
      {
         var _loc4_:MedalItemData = null;
         var _loc3_:String = "";
         if(Boolean(param1))
         {
            if(param1 is PropBaseData)
            {
               _loc3_ = TypeSetting.setType(PropBaseData(param1),param2);
            }
            else if(param1 is SkillData)
            {
               _loc3_ = TypeSetting.setSkillType(SkillData(param1));
            }
            else if(param1 is MedalItemData)
            {
               _loc4_ = param1 as MedalItemData;
               if(_loc4_.type == 1)
               {
                  _loc3_ = TypeSetting.setMedalType(MedalItemData(param1));
               }
            }
            else if(param1 is WeaponGhostData)
            {
               _loc3_ = TypeSetting.setWeaponGhostType(WeaponGhostData(param1));
            }
            else if(param1 is weaponSoulTipsData)
            {
               _loc3_ = weaponSoulTipsData(param1).tipContent;
            }
         }
         return _loc3_;
      }
      
      public static function isSuitProp(param1:PropBaseData) : Boolean
      {
         if(!param1)
         {
            return false;
         }
         if(param1.ItemKind1 != constCFG.IK1_EQUIP)
         {
            return false;
         }
         switch(param1.ItemKind2)
         {
            case constCFG.IK2_CLOTHETC_HEAD:
            case constCFG.IK2_CLOTH_FACE:
            case constCFG.IK2_CLOTHETC_BODY:
            case constCFG.IK2_CLOTH_TROUSERS:
            case constCFG.IK2_CLOTHETC_BACK:
            case constCFG.IK2_CLOTHETC_WEAPON:
            case constCFG.IK2_CLOTH_SHOES:
            case constCFG.IK2_CLOTH_BACKGROUND:
               return true;
            default:
               return false;
         }
      }
      
      public static function getSoulElementType(param1:PropBaseData) : int
      {
         var _loc3_:int = 0;
         return param1.extendAbility - 1;
      }
      
      public static function getIconTipImgs(param1:AbsIconData) : Array
      {
         var _loc2_:PropBaseData = null;
         var _loc3_:Array = [];
         if(!(param1 is PropBaseData))
         {
            return _loc3_;
         }
         _loc2_ = param1 as PropBaseData;
         if(_loc2_.ItemKind1 != constCFG.IK1_EQUIP || _loc2_.ItemKind2 != constCFG.IK2_SOUL)
         {
            return _loc3_;
         }
         var _loc4_:String = constCFG.getQualityIcon(_loc2_);
         var _loc5_:Bitmap = new ResetBitmap(_loc4_);
         _loc3_.push(_loc5_);
         var _loc6_:ResetBitmap = new ResetBitmap();
         var _loc7_:int = getSoulElementType(_loc2_) + 1;
         _loc6_.getBitmapDataByStr(SoulAbilityExtend.getInstance().getDataByIndex(_loc7_).iconName);
         _loc3_.unshift(_loc6_);
         return _loc3_;
      }
      
      public static function getIconText(param1:AbsIconData) : String
      {
         var _loc2_:int = 0;
         var _loc3_:String = "";
         if(Boolean(param1))
         {
            _loc2_ = 0;
            if(param1 is PropBaseData)
            {
               _loc2_ = int(PropBaseData(param1).curHeapNum);
               _loc3_ = _loc2_ > 1 ? String(_loc2_) : "";
               _loc3_ = "<font color=\'#FFFFFF\'>" + _loc3_ + "</font>";
               _loc2_ = int(PropBaseData(param1).treasureLevel);
               _loc3_ = _loc2_ > 0 ? "<font color=\'#FFFF00\'>Lv." + _loc2_ * 10 + "</font>" : _loc3_;
            }
         }
         return _loc3_;
      }
      
      public static function parseSkillId(param1:int) : SkillIdData
      {
         var _loc2_:SkillIdData = new SkillIdData();
         _loc2_.type = param1 / 10000000;
         _loc2_.subType = param1 % 10000000 / 10000;
         _loc2_.index = param1 % 10000 / 100;
         _loc2_.level = param1 % 100;
         return _loc2_;
      }
      
      public static function ToNumberArray(param1:String, param2:String = ",") : Array
      {
         var _loc3_:Array = param1.split(param2);
         var _loc4_:Array = [];
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_.push(Number(_loc3_[_loc5_]));
            _loc5_++;
         }
         return _loc4_;
      }
   }
}

