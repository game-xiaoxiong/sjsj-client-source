package func.godWeapon
{
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   
   public class GodWeaponControl
   {
      
      private static var g_instance:GodWeaponControl;
      
      public function GodWeaponControl()
      {
         super();
      }
      
      public static function getInstance() : GodWeaponControl
      {
         if(!g_instance)
         {
            g_instance = new GodWeaponControl();
         }
         return g_instance;
      }
      
      public function getWeaponSoulTips(param1:PropBaseData, param2:int, param3:int = 0) : String
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:String = "";
         var _loc12_:int = int(param3 == 0 ? param1.weaponSoulLevel : param3);
         var _loc13_:int = int(param1.weaponSoulLevel);
         if(_loc12_ <= 0)
         {
            return _loc4_;
         }
         var _loc5_:String = "当前";
         if(param2 == 1)
         {
            _loc5_ = "满阶";
         }
         _loc4_ = "<font color=\'#ff9900\'>" + _loc12_ + "阶." + getWeaponSoulName(param1.weaponSoulType) + "</font>";
         _loc4_ = _loc4_ + ("<font color=\'#00cc00\'>(" + _loc5_ + ")</font>\n\n");
         var _loc10_:Array = [];
         var _loc9_:Array = [];
         _loc7_ = 0;
         while(_loc7_ <= 7)
         {
            _loc10_[_loc7_] = 0;
            _loc9_[_loc7_] = 0;
            _loc7_++;
         }
         SoulAttrCalculater.getInstance().getWeaponSoulAttr(param1.soulBallLv,_loc12_,_loc10_);
         var _loc8_:int = getCombatPoint(_loc10_);
         var _loc11_:int = 0;
         if(param2 == 1)
         {
            SoulAttrCalculater.getInstance().getWeaponSoulAttr(param1.soulBallLv,_loc13_,_loc9_);
            _loc11_ = getCombatPoint(_loc9_);
         }
         _loc4_ += "<font color=\'#cc0000\'>战斗力:" + _loc8_ + "</font>";
         if(_loc11_ != 0)
         {
            _loc4_ += "<font color=\'#00cc00\'>↑" + (_loc8_ - _loc11_) + "</font>";
         }
         _loc4_ += "\n\n";
         _loc4_ = _loc4_ + "附加属性:\n";
         _loc6_ = 0;
         while(_loc6_ <= 7)
         {
            if(_loc6_ >= _loc10_.length)
            {
               break;
            }
            if(_loc10_[_loc6_] != 0)
            {
               _loc4_ += SoulAttrCalculater.ATTR_NAME[_loc6_] + ": " + _loc10_[_loc6_];
               if(_loc9_[_loc6_] != 0)
               {
                  _loc4_ += "<font color=\'#00cc00\'>↑" + (_loc10_[_loc6_] - _loc9_[_loc6_]) + "</font>";
               }
               _loc4_ += "\n";
            }
            _loc6_++;
         }
         return _loc4_;
      }
      
      private function getWeaponSoulName(param1:int) : String
      {
         var _loc2_:String = "";
         switch(param1 - 1)
         {
            case 0:
               _loc2_ = "雷宝宝";
               break;
            case 1:
               _loc2_ = "茅草妖";
               break;
            case 2:
               _loc2_ = "红太阳";
               break;
            case 3:
               _loc2_ = "艾新";
               break;
            case 4:
               _loc2_ = "可比";
         }
         return _loc2_;
      }
      
      public function getInscriptionTips(param1:PropBaseData, param2:Array = null) : String
      {
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Array = param2;
         var _loc6_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(param1.itemId);
         if(_loc9_ == null)
         {
            _loc4_ = int(param1.inscriptionNum);
            _loc9_ = [];
            _loc7_ = 0;
            while(_loc7_ < _loc4_)
            {
               if(param1.getInscriptionHole(_loc7_ + 1) == _loc6_.country)
               {
                  _loc9_.push(_loc7_ + 1);
               }
               _loc7_++;
            }
         }
         var _loc3_:String = "";
         if(_loc9_.length <= 0)
         {
            return _loc3_;
         }
         var _loc5_:Array = [];
         _loc8_ = 0;
         while(_loc8_ <= 7)
         {
            _loc5_[_loc8_] = 0;
            _loc8_++;
         }
         SoulAttrCalculater.getInstance().getInscription(param2,_loc5_);
         _loc3_ = "铭文加成属性:\n";
         _loc7_ = 0;
         while(_loc7_ <= 7)
         {
            if(_loc7_ >= _loc5_.length)
            {
               break;
            }
            if(_loc5_[_loc7_] != 0)
            {
               _loc3_ += SoulAttrCalculater.ATTR_NAME[_loc7_] + ": " + _loc5_[_loc7_] + "\n";
            }
            _loc7_++;
         }
         return _loc3_;
      }
      
      public function getCombatPoint(param1:Array) : int
      {
         return (param1[0] + param1[2] * 40 + param1[3] * 8 + (param1[7] + param1[5] + param1[4] + param1[6]) * 6) / 15;
      }
   }
}

