package utils
{
   import cfg.staticCFG;
   import control.effect.HitEffectControl;
   import control.player.RolePlayerControl;
   import data.GameData;
   import data.LogOnData;
   import data.MonsterData;
   import data.PlayerData;
   import data.ServerList;
   import data.TimeData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import func.awakeWeaponSystem.protocal.SoulAwakeInfo;
   import func.barracks.data.GodCampIconConfigData;
   import func.barracks.data.GodCampIconConfigDataItem;
   import func.barracks.data.GodCampIconOtherData;
   import func.soulSkin.SoulSkinControl;
   import newFunc.soulInstallment.SoulInstallmentControl;
   
   public class ByteArrayUtils
   {
      
      private static const PACKAGE_STR:String = "utils.ByteArrayUtils";
      
      private static var isStageShow:Boolean = true;
      
      public static const TYPE_UINT:int = 1;
      
      public static const TYPE_INT:int = 2;
      
      public static const TYPE_USHORT:int = 3;
      
      public static const TYPE_SHORT:int = 4;
      
      public function ByteArrayUtils()
      {
         super();
      }
      
      public static function writeMETHOD(param1:ByteArray, param2:int) : void
      {
         param1.writeShort(param2);
      }
      
      public static function writePos(param1:ByteArray, param2:Number, param3:Number) : void
      {
         param1.writeShort(int(param2));
         param1.writeShort(int(param3));
      }
      
      public static function writePassword(param1:ByteArray, param2:String) : void
      {
         if(param2 == null)
         {
            param2 = "";
         }
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.writeUTFBytes(param2);
         param1.writeShort(_loc3_.length);
         param1.writeUTFBytes(param2);
      }
      
      public static function writeString(param1:ByteArray, param2:String) : void
      {
         if(param2 == null)
         {
            param2 = "";
         }
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.writeUTFBytes(param2);
         param1.writeShort(_loc3_.length);
         param1.writeUTFBytes(param2);
      }
      
      public static function writeName(param1:ByteArray, param2:String) : void
      {
         if(param2 == null)
         {
            param2 = "";
         }
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.writeUTFBytes(param2);
         param1.writeShort(_loc3_.length);
         param1.writeUTFBytes(param2);
      }
      
      public static function writeAction(param1:ByteArray, param2:int) : void
      {
         param1.writeByte(param2);
      }
      
      public static function writeDir(param1:ByteArray, param2:int) : void
      {
         param1.writeByte(param2);
      }
      
      public static function writeSpeed(param1:ByteArray, param2:int, param3:int) : void
      {
         param1.writeShort(param2);
         param1.writeShort(param3);
      }
      
      public static function writeNum(param1:ByteArray, param2:int) : void
      {
         param1.writeShort(param2);
      }
      
      public static function writeID(param1:ByteArray, param2:int) : void
      {
         param1.writeInt(param2);
      }
      
      public static function writeAreaID(param1:ByteArray, param2:int) : void
      {
         param1.writeShort(param2);
      }
      
      public static function writeAreaDifficultyID(param1:ByteArray, param2:int) : void
      {
         param1.writeByte(param2);
      }
      
      public static function writeSkillID(param1:ByteArray, param2:int) : void
      {
         param1.writeShort(param2);
      }
      
      public static function writeInstance(param1:ByteArray, param2:int) : void
      {
         param1.writeShort(param2);
      }
      
      public static function writeLevel(param1:ByteArray, param2:int) : void
      {
         param1.writeShort(param2);
      }
      
      public static function writeClassID(param1:ByteArray, param2:int) : void
      {
         param1.writeInt(param2);
      }
      
      public static function writeIpAddress(param1:ByteArray, param2:String) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Array = param2.split(".");
         if(_loc3_.length != 4)
         {
            return;
         }
         while(_loc4_ < _loc3_.length)
         {
            param1.writeByte(_loc3_[_loc4_]);
            _loc4_++;
         }
      }
      
      public static function readMETHOD(param1:ByteArray) : int
      {
         return param1.readShort();
      }
      
      public static function readIpAddress(param1:ByteArray) : String
      {
         var _loc2_:String = "";
         _loc2_ += param1.readUnsignedByte().toString() + ".";
         _loc2_ += param1.readUnsignedByte().toString() + ".";
         _loc2_ += param1.readUnsignedByte().toString() + ".";
         return _loc2_ + param1.readUnsignedByte().toString();
      }
      
      public static function readPORT(param1:ByteArray) : int
      {
         return param1.readShort();
      }
      
      public static function readHandle(param1:ByteArray) : int
      {
         return param1.readInt();
      }
      
      public static function readID(param1:ByteArray) : int
      {
         return param1.readInt();
      }
      
      public static function readString(param1:ByteArray) : String
      {
         var _loc2_:uint = uint(param1.readShort());
         return param1.readUTFBytes(_loc2_);
      }
      
      public static function readNum(param1:ByteArray) : int
      {
         return param1.readShort();
      }
      
      public static function readBind(param1:ByteArray) : int
      {
         return param1.readByte();
      }
      
      public static function readPos(param1:ByteArray) : Number
      {
         return param1.readShort();
      }
      
      public static function readDir(param1:ByteArray) : int
      {
         return param1.readByte();
      }
      
      public static function readSpeed(param1:ByteArray) : int
      {
         return param1.readShort();
      }
      
      public static function readH(param1:ByteArray) : int
      {
         return param1.readShort();
      }
      
      public static function readAction(param1:ByteArray) : int
      {
         return param1.readByte();
      }
      
      public static function readBioTypeID(param1:ByteArray) : int
      {
         return param1.readByte();
      }
      
      public static function readTime(param1:ByteArray) : TimeData
      {
         var _loc2_:TimeData = new TimeData();
         _loc2_.year = param1.readShort();
         _loc2_.month = param1.readByte();
         _loc2_.day = param1.readByte();
         _loc2_.hour = param1.readByte();
         _loc2_.minute = param1.readByte();
         _loc2_.second = param1.readByte();
         return _loc2_;
      }
      
      public static function readClassID(param1:ByteArray) : int
      {
         return param1.readShort();
      }
      
      public static function readLevel(param1:ByteArray) : int
      {
         return param1.readShort();
      }
      
      public static function readSocial(param1:ByteArray) : int
      {
         return param1.readShort();
      }
      
      public static function readHpMp(param1:ByteArray) : int
      {
         return param1.readInt();
      }
      
      public static function readExp(param1:ByteArray) : int
      {
         return param1.readInt();
      }
      
      public static function readAreaID(param1:ByteArray) : int
      {
         return param1.readShort();
      }
      
      public static function readItemID(param1:ByteArray) : int
      {
         return param1.readShort();
      }
      
      public static function readPackIndex(param1:ByteArray) : int
      {
         return param1.readShort();
      }
      
      public static function readSkillID(param1:ByteArray) : int
      {
         return param1.readShort();
      }
      
      public static function readArmsID(param1:ByteArray) : int
      {
         return param1.readShort();
      }
      
      public static function readAttackResult(param1:ByteArray) : int
      {
         return param1.readByte();
      }
      
      public static function readOtherPlayerData(param1:ByteArray, param2:Boolean) : PlayerData
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc9_:int = 0;
         _loc5_ = 0;
         var _loc6_:int = 0;
         var _loc4_:Array = null;
         var _loc7_:int = 0;
         var _loc11_:int = 0;
         var _loc8_:int = 0;
         var _loc12_:int = param1.readInt();
         if(GameData.me.id == _loc12_)
         {
            return null;
         }
         var _loc10_:PlayerData = RolePlayerControl.getInstance().getPreservePlayerData(_loc12_);
         if(_loc10_ == null)
         {
            _loc10_ = new PlayerData();
            _loc10_.id = _loc12_;
         }
         _loc10_.isRemoveFromStage = false;
         _loc10_.x = param1.readUnsignedInt();
         _loc10_.y = param1.readUnsignedInt();
         _loc10_.name = ByteArrayUtils.readString(param1);
         _loc10_.modelId = param1.readByte();
         _loc11_ = int(param1.readUnsignedInt());
         _loc5_ = 0;
         while(_loc5_ < _loc11_)
         {
            _loc3_ = param1.readShort();
            _loc9_ = param1.readInt();
            _loc10_.updateAttr(_loc3_,_loc9_);
            _loc5_++;
         }
         if(_loc10_.id == GameData.g_id)
         {
            if(_loc10_.isRiding)
            {
               _loc10_.h *= -1;
            }
            else
            {
               _loc10_.h = 0;
            }
         }
         _loc10_.speedX = _loc10_.speed;
         _loc10_.speedY = 0.1;
         _loc10_.speedZ = 0;
         _loc10_.mapID = GameData.me.mapID;
         _loc10_.dir = 0;
         _loc10_.mapID = 0;
         _loc10_.nowExp = 0;
         _loc10_.maxExp = 0;
         _loc10_.h = 0;
         if(staticCFG.isPkMode == false)
         {
            _loc10_.panelDir = 1;
         }
         _loc10_.bioTypeID = 1;
         _loc10_.actID = 1;
         _loc11_ = int(param1.readUnsignedInt());
         while(_loc11_-- > 0)
         {
            readMapData(_loc10_,param1);
         }
         _loc10_.iTraveler = param1.readInt();
         if(_loc10_.iTraveler > 1)
         {
            _loc5_ = 0;
            while(_loc5_ < 3)
            {
               _loc10_.travelerBaseList[_loc5_] = [ByteArrayUtilsForRead.readUnsignedInt(param1),ByteArrayUtilsForRead.readUnsignedInt(param1)];
               _loc5_++;
            }
            _loc6_ = 0;
            while(_loc6_ < 3)
            {
               _loc10_.travelerSkillList[_loc6_] = [ByteArrayUtilsForRead.readUnsignedInt(param1),ByteArrayUtilsForRead.readUnsignedInt(param1)];
               _loc6_++;
            }
            _loc4_ = _loc10_.travelerSkillList;
            _loc7_ = 9;
         }
         var _loc13_:String = param1.readUTF();
         _loc10_.skinItem = param1.readUnsignedInt();
         var _loc14_:int = int(param1.readUnsignedInt());
         _loc11_ = param1.readInt();
         _loc8_ = 0;
         while(_loc8_ < _loc11_)
         {
            _loc10_.wheelSoulList[_loc8_] = param1.readInt();
            _loc8_++;
         }
         _loc10_.wheelWinRate = param1.readInt();
         _loc10_.rebirth = param1.readInt();
         _loc10_.beastWinRate = param1.readInt();
         _loc10_.fairWinRate = param1.readInt();
         _loc10_.advRewardCount = param1.readByte();
         return _loc10_;
      }
      
      public static function readMapData(param1:PlayerData, param2:ByteArray) : void
      {
         var _loc3_:GodCampIconOtherData = null;
         if(!param1)
         {
            return;
         }
         var _loc4_:int;
         switch((_loc4_ = int(param2.readUnsignedInt())) - 1)
         {
            case 0:
               param1.weaponGhost = readGodSelectedInfo(param2);
               break;
            case 1:
               _loc3_ = new GodCampIconOtherData(param2);
               updatePlayerGodCampIcon(param1,_loc3_);
         }
      }
      
      private static function updatePlayerGodCampIcon(param1:PlayerData, param2:GodCampIconOtherData) : void
      {
         var _loc3_:int = 0;
         var _loc4_:GodCampIconConfigDataItem = null;
         param1.godCampId = param2.godCampId;
         param1.godCampLv = param2.godCampLv;
         param1.godCampMemberType = param2.godCampMemberType;
         param1.godCampName = param2.godCampName;
         param1.currentIcon = [];
         _loc3_ = 0;
         while(_loc3_ < param2.currentIcon.length)
         {
            _loc4_ = GodCampIconConfigData.getInstance().getItem(param2.currentIcon[_loc3_]);
            if(_loc4_)
            {
               param1.currentIcon[_loc3_] = _loc4_.res;
            }
            else
            {
               param1.currentIcon[_loc3_] = "";
            }
            _loc3_++;
         }
      }
      
      public static function readPlayerSimpleData(param1:ByteArray) : PlayerData
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:int = int(param1.readUnsignedInt());
         var _loc4_:PlayerData = RolePlayerControl.getInstance().getPreservePlayerData(_loc3_);
         if(_loc4_ == null)
         {
            _loc4_ = new PlayerData();
            _loc4_.id = _loc3_;
         }
         _loc4_.isRemoveFromStage = false;
         _loc4_.name = param1.readUTF();
         _loc4_.x = param1.readShort();
         _loc4_.y = param1.readShort();
         _loc4_.h = param1.readShort();
         if(_loc4_.id == GameData.g_id)
         {
            if(_loc4_.isRiding)
            {
               _loc4_.h *= -1;
            }
            else
            {
               _loc4_.h = 0;
            }
         }
         _loc4_.speed = param1.readShort();
         _loc4_.dir = param1.readByte();
         _loc4_.panelDir = param1.readByte();
         _loc4_.bioTypeID = param1.readByte();
         _loc4_.soulID = param1.readInt();
         _loc4_.level = param1.readShort();
         _loc4_.actID = param1.readByte();
         _loc4_.HP = param1.readInt();
         _loc4_.MP = param1.readInt();
         _loc4_.maxHP = param1.readInt();
         _loc4_.maxMP = param1.readInt();
         _loc4_.mapID = param1.readInt();
         _loc4_.nowExp = param1.readInt();
         _loc4_.maxExp = param1.readInt();
         _loc4_.speedX = _loc4_.speed;
         _loc4_.speedY = 0.1;
         _loc4_.speedZ = 0;
         _loc4_.sex = param1.readByte();
         _loc4_.suitHeadId = param1.readInt();
         _loc4_.suitSoulId = param1.readInt();
         _loc4_.suitWeaponId = param1.readInt();
         _loc4_.suitBackId = param1.readInt();
         _loc4_.suiteSoulBackground = param1.readInt();
         _loc4_.suiteFace = param1.readInt();
         _loc4_.suiteTrousers = param1.readInt();
         _loc4_.suiteShoes = param1.readInt();
         _loc4_.suiteBackground = param1.readInt();
         _loc4_.isTeamleader = param1.readByte();
         _loc4_.modelId = param1.readByte();
         _loc4_.skinItem = param1.readUnsignedInt();
         _loc4_.noForceSysMove = false;
         return _loc4_;
      }
      
      public static function readEnemyData(param1:ByteArray, param2:MonsterData) : MonsterData
      {
         param2.name = ByteArrayUtils.readString(param1);
         param2.x = param1.readInt();
         param2.y = param1.readInt();
         param2.speedX = param1.readShort() / 1000;
         param2.speedY = param1.readShort() / 1000;
         param2.dir = param1.readByte();
         param2.bioTypeID = param1.readByte();
         param2.classID = param1.readInt();
         param2.level = param1.readShort();
         param2.social = param1.readShort();
         param2.startTime = DateManage.getInstance().getTime().getTime();
         trace("怪物阵营：",param2.social);
         param2.actID = param1.readByte();
         if(GameData.me)
         {
            if(param2.classID == 403101)
            {
               param2.panelDir = -1;
            }
            else
            {
               param2.panelDir = param2.x - GameData.me.x > 0 ? -1 : 1;
            }
         }
         if(param2.actID == 0)
         {
         }
         var _loc3_:Number = Number(param1.readUTF());
         param2.HP = _loc3_;
         _loc3_ = Number(param1.readUTF());
         param2.maxHP = _loc3_;
         var _loc4_:int = param1.readInt();
         if(_loc4_ != 0)
         {
            HitEffectControl.addHitEffect(_loc4_,param2);
         }
         return param2;
      }
      
      public static function convertToNumeralArray(param1:String) : Array
      {
         var _loc2_:Array = null;
         if(param1)
         {
            _loc2_ = param1.split(",");
            return _loc2_.map(stringToInt);
         }
         return [];
      }
      
      public static function stringToInt(param1:String, param2:int, param3:Array) : int
      {
         return int(param1);
      }
      
      public static function readGoodsInfoForHintText(param1:ByteArray) : PropBaseData
      {
         var _loc2_:PropBaseData = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         if(_loc3_ == 0)
         {
            _loc2_ = new PropBaseData();
            _loc2_.type = 0;
            _loc2_.itemId = 0;
         }
         else
         {
            _loc2_ = GameData.g_propList.getProp(_loc3_);
         }
         if(_loc2_ == null)
         {
            throw Error("获取道具模板失败 t_subType：" + _loc3_);
         }
         if(_loc6_ == 2)
         {
            trace("收到装备物品的信息，名称[",_loc2_.name,"]下面是详细信息：");
            _loc2_.holeCount = param1.readInt();
            trace("孔数：",_loc2_.holeCount);
            _loc5_ = 0;
            while(_loc5_ < 5)
            {
               _loc2_.holeList[_loc5_] = param1.readInt();
               trace("第[",_loc5_,"]个孔中的东西[",_loc2_.holeList[_loc5_],"]");
               if(_loc2_.holeList[_loc5_] != 0)
               {
                  ++_loc2_.fillCount;
               }
               _loc5_++;
            }
            trace("fillCount[",_loc2_.fillCount,"]");
            _loc2_.star = param1.readInt();
            trace("PropBaseDataInstance.star[",_loc2_.star,"]");
         }
         else if(_loc6_ == 4)
         {
            _loc2_.soulBallQuality = param1.readInt();
            _loc2_.soulBallLv = param1.readInt();
            _loc2_.soulBallExp = param1.readInt();
            _loc4_ = 0;
            while(_loc4_ < 6)
            {
               _loc2_.soulBallSkillArr[_loc4_] = param1.readInt();
               _loc4_++;
            }
            _loc2_.soulBallSkillPoint = param1.readInt();
            _loc4_ = 0;
            while(_loc4_ < 6)
            {
               _loc2_.soulBallActiveSkill[_loc4_] = param1.readInt();
               _loc4_++;
            }
            _loc4_ = 0;
            while(_loc4_ < 8)
            {
               _loc2_.soulBallPassiveSkill[_loc4_] = param1.readInt();
               _loc4_++;
            }
            _loc2_.extendAbility = param1.readInt();
            _loc2_.extendAbilityLevel = param1.readInt();
         }
         else if(_loc6_ != 3)
         {
            if(_loc6_ == 1)
            {
               trace("这里的type是Normal,直接用读取的属性。");
            }
            else
            {
               trace("fatal error! good type is error!!!!!!!!!!!!!!");
            }
         }
         return _loc2_;
      }
      
      public static function readGoodsInfoMail(param1:ByteArray) : PropBaseData
      {
         var _loc2_:PropBaseData = null;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:int = int(param1.readUnsignedByte());
         var _loc3_:int = param1.readInt();
         if(_loc3_ == 0)
         {
            _loc2_ = new PropBaseData();
            _loc2_.type = 0;
            _loc2_.itemId = 0;
         }
         else
         {
            _loc2_ = GameData.g_propList.getProp(_loc3_);
         }
         if(_loc2_ == null)
         {
            throw Error("获取道具模板失败 t_subType：" + _loc3_);
         }
         _loc2_.index = param1.readUnsignedShort();
         _loc2_.curHeapNum = param1.readInt();
         param1.readUnsignedByte();
         readLeaveDay(_loc2_,param1);
         if(_loc9_ == 2)
         {
            _loc2_.holeCount = param1.readUnsignedByte();
            _loc7_ = 0;
            while(_loc7_ < _loc2_.holeCount)
            {
               _loc2_.holeList[_loc7_] = param1.readInt();
               if(_loc2_.holeList[_loc7_] != 0)
               {
                  ++_loc2_.fillCount;
               }
               _loc7_++;
            }
            _loc2_.star = param1.readUnsignedByte();
         }
         else if(_loc9_ == 3)
         {
            _loc2_.wuXingType = param1.readUnsignedByte();
            _loc2_.wuXingLevel = param1.readUnsignedByte();
            _loc2_.wuXingGx = param1.readUnsignedByte();
            _loc4_ = 0;
            while(_loc4_ < 8)
            {
               _loc2_.baGuaArr[_loc4_] = param1.readUnsignedByte();
               _loc4_++;
            }
            _loc5_ = 0;
            while(_loc5_ < 8)
            {
               _loc2_.guaXiangArr[_loc5_] = param1.readUnsignedByte();
               _loc5_++;
            }
            _loc2_.dreamSoul = param1.readInt();
            _loc8_ = 0;
            while(_loc8_ < 3)
            {
               _loc2_.jadeSkillArr[_loc8_] = param1.readInt();
               _loc8_++;
            }
         }
         else if(_loc9_ == 4)
         {
            _loc2_.soulBallQuality = param1.readShort();
            _loc2_.soulBallLv = param1.readByte();
            _loc2_.soulBallExp = param1.readInt();
            _loc6_ = 0;
            while(_loc6_ < 6)
            {
               _loc2_.soulBallSkillArr[_loc6_] = param1.readInt();
               _loc6_++;
            }
            _loc2_.soulBallSkillPoint = param1.readInt();
            _loc6_ = 0;
            while(_loc6_ < 6)
            {
               _loc2_.soulBallActiveSkill[_loc6_] = param1.readInt();
               _loc6_++;
            }
            _loc6_ = 0;
            while(_loc6_ < 8)
            {
               _loc2_.soulBallPassiveSkill[_loc6_] = param1.readInt();
               _loc6_++;
            }
            _loc2_.extendAbility = param1.readInt();
            _loc2_.extendAbilityLevel = param1.readInt();
         }
         _loc2_.quality = param1.readInt();
         if(_loc2_.ItemKind2 == 188)
         {
            _loc2_.beastAbility = _loc2_.quality;
            if(_loc2_.quality == 20)
            {
               _loc2_.quality = 6;
            }
            else if(_loc2_.quality > 15)
            {
               _loc2_.quality = 5;
            }
            else if(_loc2_.quality > 10)
            {
               _loc2_.quality = 4;
            }
            else if(_loc2_.quality > 5)
            {
               _loc2_.quality = 3;
            }
            else
            {
               _loc2_.quality = 2;
            }
         }
         return _loc2_;
      }
      
      public static function readLeaveDay(param1:PropBaseData, param2:ByteArray) : void
      {
         var _loc3_:Number = param2.readInt();
         param1.limitTimeStamp = _loc3_;
      }
      
      public static function readGoodsInfo(param1:ByteArray, param2:String = "") : PropBaseData
      {
         var _loc39_:PropBaseData = null;
         var _loc46_:int = 0;
         var _loc40_:int = 0;
         var _loc43_:int = 0;
         var _loc47_:int = 0;
         var _loc44_:int = 0;
         var _loc30_:SoulSlotXmlData = null;
         var _loc25_:SoulAwakeInfo = null;
         var _loc11_:Boolean = false;
         var _loc24_:int = 0;
         var _loc37_:Array = null;
         _loc44_ = 0;
         _loc46_ = 0;
         var _loc18_:int = 0;
         var _loc35_:Array = null;
         var _loc52_:int = 0;
         var _loc7_:int = 0;
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         var _loc32_:int = 0;
         _loc44_ = 0;
         var _loc27_:int = 0;
         _loc32_ = 0;
         _loc44_ = 0;
         var _loc22_:int = 0;
         var _loc48_:int = 0;
         var _loc13_:int = 0;
         _loc44_ = 0;
         var _loc53_:int = 0;
         var _loc45_:int = 0;
         var _loc31_:Array = null;
         _loc44_ = 0;
         var _loc15_:int = 0;
         var _loc38_:int = 0;
         var _loc16_:Array = null;
         _loc46_ = 0;
         var _loc14_:int = 0;
         _loc32_ = 0;
         _loc44_ = 0;
         var _loc19_:String = null;
         var _loc34_:int = 0;
         var _loc41_:int = 0;
         var _loc29_:int = 0;
         var _loc17_:int = 0;
         var _loc55_:int = 0;
         _loc46_ = 0;
         var _loc54_:int = 0;
         var _loc36_:int = 0;
         var _loc51_:int = 0;
         var _loc26_:Array = null;
         var _loc5_:int = 0;
         var _loc33_:int = 0;
         var _loc4_:int = 0;
         var _loc23_:int = 0;
         var _loc28_:int = 0;
         var _loc20_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc12_:int = 0;
         var _loc49_:int = 0;
         var _loc56_:int = 0;
         var _loc57_:int = 0;
         var _loc50_:int = 0;
         var _loc42_:int = 0;
         var _loc8_:int = int(param1.readUnsignedByte());
         var _loc21_:int = param1.readInt();
         if(_loc21_ == 0)
         {
            _loc39_ = new PropBaseData();
            _loc39_.type = 0;
            _loc39_.itemId = 0;
         }
         else
         {
            _loc39_ = GameData.g_propList.getProp(_loc21_);
         }
         if(_loc39_ == null)
         {
            throw Error("获取道具模板失败 t_subType：" + _loc21_);
         }
         _loc39_.index = param1.readUnsignedShort();
         _loc39_.curHeapNum = param1.readUnsignedInt();
         param1.readUnsignedByte();
         readLeaveDay(_loc39_,param1);
         if(_loc8_ == 2)
         {
            _loc39_.holeCount = param1.readUnsignedByte();
            _loc46_ = 0;
            while(_loc46_ < _loc39_.holeCount)
            {
               _loc39_.holeList[_loc46_] = param1.readInt();
               if(_loc39_.holeList[_loc46_] != 0)
               {
                  ++_loc39_.fillCount;
               }
               _loc46_++;
            }
            _loc39_.star = param1.readUnsignedByte();
         }
         else if(_loc8_ == 3)
         {
            _loc39_.wuXingType = param1.readUnsignedByte();
            _loc39_.wuXingLevel = param1.readUnsignedByte();
            _loc39_.wuXingGx = param1.readUnsignedByte();
            _loc40_ = 0;
            while(_loc40_ < 8)
            {
               _loc39_.baGuaArr[_loc40_] = param1.readUnsignedByte();
               _loc40_++;
            }
            _loc43_ = 0;
            while(_loc43_ < 8)
            {
               _loc39_.guaXiangArr[_loc43_] = param1.readUnsignedByte();
               _loc43_++;
            }
            _loc39_.dreamSoul = param1.readInt();
            _loc47_ = 0;
            while(_loc47_ < 3)
            {
               _loc39_.jadeSkillArr[_loc47_] = param1.readInt();
               _loc47_++;
            }
         }
         else if(_loc8_ == 4)
         {
            _loc39_.soulBallQuality = param1.readShort();
            _loc39_.soulBallLv = param1.readByte();
            _loc39_.soulBallExp = param1.readInt();
            _loc44_ = 0;
            while(_loc44_ < 6)
            {
               _loc39_.soulBallSkillArr[_loc44_] = param1.readInt();
               _loc44_++;
            }
            _loc39_.soulBallSkillPoint = param1.readInt();
            _loc44_ = 0;
            while(_loc44_ < 6)
            {
               _loc39_.soulBallActiveSkill[_loc44_] = param1.readInt();
               _loc44_++;
            }
            _loc44_ = 0;
            while(_loc44_ < 8)
            {
               _loc39_.soulBallPassiveSkill[_loc44_] = param1.readInt();
               if(_loc44_ == 7)
               {
                  _loc30_ = SoulModel.getInstance().getAttrKeyBox().getValue(_loc21_);
                  if(_loc30_)
                  {
                     if(_loc30_.awakeSkill && _loc30_.awakeSkill > 0 && _loc39_.itemId != 10028)
                     {
                        _loc39_.soulBallPassiveSkill[_loc44_] = _loc30_.awakeSkill;
                     }
                  }
               }
               _loc44_++;
            }
            _loc39_.extendAbility = param1.readInt();
            _loc39_.extendAbilityLevel = param1.readInt();
            _loc39_.soulBallAbilityExp = param1.readInt();
            _loc39_.waterProofSpirit = param1.readInt();
            _loc39_.lockState = param1.readInt();
            _loc39_.lockState2 = param1.readInt();
            _loc39_.lockState3 = param1.readInt();
            _loc39_.superEvolutionType = param1.readInt();
            _loc39_.readWeaponSoul(param1);
            _loc39_.readInscription(param1);
            _loc39_.readSoulTreasure(param1);
            _loc25_ = readAwakeInfo(param1);
            _loc39_.awakeLevel = _loc25_.awakeLevel;
            _loc39_.awakeBallList = _loc25_.awakeBallHash;
            _loc11_ = false;
            _loc24_ = 0;
            if(_loc39_.weaponGhost == null)
            {
               _loc11_ = false;
            }
            _loc39_.weaponGhost = readGodSelectedInfo(param1);
            if(_loc39_.weaponGhost != null && _loc24_ != _loc39_.weaponGhost.length)
            {
               _loc11_ = true;
               _loc24_ = int(_loc39_.weaponGhost.length);
            }
            else
            {
               _loc11_ = false;
            }
            if(_loc11_)
            {
               _loc37_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "weaponGhost":_loc39_.weaponGhost
               });
               ReportLogUtils.send(_loc37_,"receiveWeaponGhost");
            }
            _loc39_.iTraveler = param1.readInt();
            if(_loc39_.iTraveler > 1)
            {
               _loc44_ = 0;
               while(_loc44_ < 3)
               {
                  _loc39_.travelerBaseList[_loc44_] = [ByteArrayUtilsForRead.readUnsignedInt(param1),ByteArrayUtilsForRead.readUnsignedInt(param1)];
                  _loc44_++;
               }
               _loc46_ = 0;
               while(_loc46_ < 3)
               {
                  _loc39_.travelerSkillList[_loc46_] = [ByteArrayUtilsForRead.readUnsignedInt(param1),ByteArrayUtilsForRead.readUnsignedInt(param1)];
                  _loc46_++;
               }
            }
            _loc35_ = [];
            _loc18_ = param1.readInt();
            _loc44_ = 0;
            while(_loc44_ < _loc18_)
            {
               _loc7_ = param1.readInt();
               _loc10_ = param1.readShort();
               _loc9_ = param1.readInt();
               _loc35_[int(_loc7_ % 10)] = {
                  "level":_loc10_,
                  "item":_loc9_
               };
               _loc44_++;
            }
            if(_loc18_ > 0)
            {
               _loc52_ = param1.readInt();
            }
            _loc39_.getOrbmentInfo(_loc35_,_loc52_);
            _loc39_.soulSkinUid = param1.readUTF();
            _loc39_.soulSkinItem = param1.readUnsignedInt();
            _loc39_.soulSkinTime = param1.readUnsignedInt();
            _loc39_.soulRebirth = param1.readInt();
            _loc32_ = param1.readInt();
            _loc44_ = 1;
            while(_loc44_ <= _loc32_)
            {
               _loc27_ = param1.readInt();
               _loc39_.soulSealList[_loc44_] = _loc27_;
               _loc44_++;
            }
            _loc39_.soulPoint = param1.readInt();
            _loc32_ = param1.readInt();
            _loc44_ = 0;
            while(_loc44_ < _loc32_)
            {
               _loc22_ = param1.readInt();
               _loc48_ = param1.readInt();
               _loc39_.soulAddPointList[_loc22_] = _loc48_;
               _loc44_++;
            }
            _loc13_ = param1.readInt();
            _loc39_.beastList = [];
            _loc44_ = 0;
            while(_loc44_ < _loc13_)
            {
               _loc39_.beastList[_loc44_] = [param1.readInt(),param1.readInt(),param1.readInt(),param1.readInt(),param1.readInt(),param1.readInt()];
               _loc44_++;
            }
            _loc39_.beastSlot = param1.readInt();
            _loc39_.updateBattleBeastInfo();
            _loc39_.activeDoubleShape = param1.readInt();
            _loc39_.isStagePay = param1.readShort();
            if(_loc39_.isStagePay == 1)
            {
               _loc39_.stagePayId = param1.readShort();
               _loc39_.stagePayTotalMonth = param1.readShort();
               _loc39_.stagePayMonth = param1.readShort();
               _loc39_.stagePayLastTime = param1.readInt();
               _loc39_.stagePayCost = param1.readInt();
            }
            if(_loc39_.isStagePay)
            {
               _loc53_ = int(DateManage.getInstance().checkDateDay(_loc39_.stagePayLastTime + 2592000,LogOnData.serverTimes));
               if(_loc53_ >= 0)
               {
                  _loc39_.stagePayOver = false;
                  if(_loc53_ <= 7 && isStageShow && param2 != "")
                  {
                     SoulInstallmentControl.getInstance().m_prop = _loc39_;
                     if(staticCFG.isHideScene())
                     {
                        SoulInstallmentControl.getInstance().openSubPanel();
                        isStageShow = false;
                     }
                  }
               }
               else
               {
                  _loc39_.stagePayOver = true;
               }
               SoulInstallmentControl.getInstance().updateSubPanel();
            }
            _loc39_.deityWeaponId = param1.readUTF();
            _loc39_.deityWeaponQuality = param1.readInt() / 100;
            _loc39_.deityWeaponHoleCount = param1.readInt();
            _loc45_ = param1.readInt();
            _loc31_ = [];
            _loc44_ = 0;
            while(_loc44_ < _loc45_)
            {
               _loc15_ = param1.readInt();
               _loc31_.push(_loc15_);
               _loc44_++;
            }
            _loc38_ = param1.readInt();
            _loc16_ = [];
            _loc46_ = 0;
            while(_loc46_ < _loc38_)
            {
               _loc14_ = param1.readInt();
               _loc16_.push(_loc14_);
               _loc46_++;
            }
            _loc39_.deityWeaponOrbmentList = _loc31_;
            _loc39_.wearDeityWeaponOrbmentList = _loc16_;
            _loc39_.deityWeaponPassiveSkillId = param1.readInt();
            if(_loc39_.deityWeaponPassiveSkillId > 0)
            {
               _loc39_.soulBallPassiveSkill[7] = _loc39_.deityWeaponPassiveSkillId;
            }
            _loc39_.maskId = param1.readInt();
            _loc39_.maskStatus = param1.readInt();
            _loc39_.footId = param1.readInt();
            _loc39_.haloId = param1.readInt();
            _loc39_.waterId = param1.readInt();
            _loc39_.waterTime = param1.readInt();
            _loc39_.practiceLock = param1.readInt();
            _loc39_.SpecialAct = param1.readInt();
            _loc39_.SpecialActTime = param1.readInt();
            _loc39_.SpecialAct2 = param1.readInt();
            _loc32_ = param1.readInt();
            _loc44_ = 0;
            while(_loc44_ < _loc32_)
            {
               _loc19_ = param1.readUTF();
               _loc34_ = param1.readInt();
               _loc41_ = param1.readInt();
               _loc29_ = param1.readInt();
               _loc17_ = param1.readInt();
               _loc39_.mentalMethodList[_loc44_] = _loc19_;
               _loc39_.mentalMethodLvlList[_loc44_] = _loc34_;
               _loc39_.mentalMethodBrokenLvlList[_loc44_] = _loc41_;
               _loc39_.mentalMethodRateList[_loc44_] = _loc29_;
               _loc39_.mentalMethodQualityList[_loc44_] = _loc17_;
               _loc44_++;
            }
            _loc39_.abilityBrokenLvl = param1.readInt();
            _loc39_.veteranSoulLimitTime = param1.readInt();
            _loc39_.soulLockState50 = param1.readBoolean();
            if(_loc39_.veteranSoulLimitTime > 0)
            {
               _loc39_.veteranOver = LogOnData.serverTimes > _loc39_.veteranSoulLimitTime;
            }
            _loc39_.soulCastingId = param1.readInt();
            _loc39_.soulCastingSkill = param1.readInt();
            SoulSkinControl.getInstance().refreshData(_loc39_);
            _loc39_.soulImproveQuality = param1.readShort();
            _loc39_.soulPointNum = param1.readInt();
            _loc55_ = param1.readInt();
            _loc39_.backStoneIdList = [];
            _loc39_.awakeSkillIdList = [];
            _loc46_ = 0;
            while(_loc46_ < _loc55_)
            {
               _loc54_ = param1.readInt();
               _loc36_ = param1.readInt();
               _loc39_.backStoneIdList[_loc46_] = _loc54_;
               _loc39_.awakeSkillIdList[_loc46_] = _loc36_;
               _loc46_++;
            }
            _loc39_.soulSkillEnhanceCurInfoList = [];
            _loc39_.soulSkillEnhanceInfoList = [];
            _loc51_ = 0;
            while(_loc51_ < 3)
            {
               _loc26_ = [];
               _loc5_ = param1.readShort();
               _loc33_ = param1.readShort();
               _loc4_ = param1.readInt();
               _loc23_ = param1.readShort();
               _loc28_ = param1.readShort();
               _loc20_ = param1.readShort();
               _loc3_ = 0;
               while(_loc3_ < _loc20_)
               {
                  _loc6_ = param1.readShort();
                  _loc12_ = param1.readShort();
                  _loc49_ = param1.readInt();
                  _loc56_ = param1.readShort();
                  _loc26_[_loc56_ - 1] = [_loc6_,_loc12_,_loc49_,_loc56_];
                  _loc3_++;
               }
               _loc39_.soulSkillEnhanceCurInfoList[_loc51_] = _loc26_;
               _loc39_.soulSkillEnhanceInfoList.push([_loc5_,_loc33_,_loc4_,_loc23_,_loc28_]);
               _loc51_++;
            }
            _loc57_ = param1.readShort();
            _loc50_ = param1.readShort();
            _loc42_ = param1.readShort();
            _loc39_.soulForcePos = _loc57_;
            _loc39_.extendAbilityFirst = _loc50_;
            _loc39_.extendAbilitySecond = _loc42_;
         }
         else if(_loc8_ == 5)
         {
            _loc39_.treasureLevel = param1.readInt();
            _loc39_.treasureEquip = param1.readInt();
         }
         else if(_loc8_ != 1)
         {
            trace("fatal error! good type is error!!!!!!!!!!!!!!");
         }
         return _loc39_;
      }
      
      public static function readOtherTreasureItem(param1:ByteArray) : Dictionary
      {
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:Dictionary = new Dictionary();
         var _loc4_:int = param1.readInt();
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc5_ = param1.readUTF();
            _loc6_ = param1.readInt();
            _loc2_ = param1.readInt();
            if(_loc5_ != "" && _loc6_ != 0)
            {
               _loc7_[_loc5_] = [_loc6_,_loc2_];
            }
            _loc3_++;
         }
         return _loc7_;
      }
      
      public static function readGodSelectedInfo(param1:ByteArray) : Array
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:Array = [];
         var _loc2_:int = param1.readInt();
         if(_loc2_ == 1)
         {
            _loc4_ = param1.readInt();
            while(_loc4_-- > 0)
            {
               _loc3_ = param1.readInt();
               _loc6_ = param1.readInt();
               _loc8_ = int(param1.readUnsignedInt());
               _loc5_ = param1.readInt();
               _loc7_[_loc3_] = [_loc6_,_loc8_,_loc5_];
            }
         }
         return _loc7_;
      }
      
      public static function readAwakeInfo(param1:ByteArray) : SoulAwakeInfo
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:HashMap = readHashMapEx(param1,2,2,2);
         return new SoulAwakeInfo(_loc2_,_loc3_.content);
      }
      
      public static function readGoodsBasicInfo(param1:ByteArray) : PropBaseData
      {
         var _loc2_:PropBaseData = null;
         var _loc4_:int = int(param1.readUnsignedByte());
         var _loc3_:int = param1.readInt();
         if(_loc3_ == 0)
         {
            _loc2_ = new PropBaseData();
            _loc2_.type = 0;
            _loc2_.itemId = 0;
         }
         else
         {
            _loc2_ = GameData.g_propList.getProp(_loc3_);
         }
         if(_loc2_ == null)
         {
            throw Error("获取道具模板失败 t_subType：" + _loc3_);
         }
         _loc2_.index = param1.readUnsignedByte();
         _loc2_.curHeapNum = param1.readUnsignedInt();
         param1.readUnsignedByte();
         readLeaveDay(_loc2_,param1);
         return _loc2_;
      }
      
      public static function createNewByteArrayByMethod(param1:uint) : ByteArray
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.endian = "bigEndian";
         ByteArrayUtils.writeMETHOD(_loc2_,param1);
         return _loc2_;
      }
      
      public static function readHashMap(param1:ByteArray, param2:int = 1, param3:int = 2) : HashMap
      {
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:HashMap = new HashMap();
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc4_-- > 0)
         {
            if(param2 == 1)
            {
               _loc5_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
            }
            else
            {
               _loc5_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            }
            if(param3 == 1)
            {
               _loc6_ = ByteArrayUtilsForRead.readUnsignedShort(param1);
            }
            else if(param3 == 2)
            {
               _loc6_ = ByteArrayUtilsForRead.readUnsignedInt(param1);
            }
            else
            {
               _loc6_ = ByteArrayUtilsForRead.readUTF(param1);
            }
            _loc7_.put(_loc5_,_loc6_);
         }
         return _loc7_;
      }
      
      public static function readArrayInfo(param1:ByteArray, param2:int = 1, param3:int = 2) : Array
      {
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:Array = [];
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc4_-- > 0)
         {
            if(param2 == 1)
            {
               _loc5_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
            }
            else
            {
               _loc5_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            }
            if(param3 == 1)
            {
               _loc6_ = ByteArrayUtilsForRead.readUnsignedShort(param1);
            }
            else if(param3 == 2)
            {
               _loc6_ = ByteArrayUtilsForRead.readUnsignedInt(param1);
            }
            else
            {
               _loc6_ = ByteArrayUtilsForRead.readUTF(param1);
            }
            _loc7_[_loc5_] = _loc6_;
         }
         return _loc7_;
      }
      
      public static function readArrayInfoEx(param1:ByteArray, param2:int = 2, param3:int = 2, param4:int = 2) : Array
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:Array = [];
         switch(param2 - 1)
         {
            case 0:
               _loc5_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
               break;
            case 1:
               _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
               break;
            case 2:
               _loc5_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
               break;
            case 3:
               _loc5_ = int(ByteArrayUtilsForRead.readShort(param1));
         }
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            switch(param3 - 1)
            {
               case 0:
                  _loc6_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
                  break;
               case 1:
                  _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
                  break;
               case 2:
                  _loc6_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
                  break;
               case 3:
                  _loc6_ = int(ByteArrayUtilsForRead.readShort(param1));
            }
            switch(param4 - 1)
            {
               case 0:
                  _loc8_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
                  break;
               case 1:
                  _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
                  break;
               case 2:
                  _loc8_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
                  break;
               case 3:
                  _loc8_ = int(ByteArrayUtilsForRead.readShort(param1));
            }
            _loc9_[_loc6_] = _loc8_;
            _loc7_++;
         }
         return _loc9_;
      }
      
      public static function readHashMapEx(param1:ByteArray, param2:int = 2, param3:int = 2, param4:int = 2) : HashMap
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:HashMap = new HashMap();
         switch(param2 - 1)
         {
            case 0:
               _loc5_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
               break;
            case 1:
               _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
               break;
            case 2:
               _loc5_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
               break;
            case 3:
               _loc5_ = int(ByteArrayUtilsForRead.readShort(param1));
         }
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            switch(param3 - 1)
            {
               case 0:
                  _loc6_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
                  break;
               case 1:
                  _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
                  break;
               case 2:
                  _loc6_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
                  break;
               case 3:
                  _loc6_ = int(ByteArrayUtilsForRead.readShort(param1));
            }
            switch(param4 - 1)
            {
               case 0:
                  _loc8_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
                  break;
               case 1:
                  _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
                  break;
               case 2:
                  _loc8_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
                  break;
               case 3:
                  _loc8_ = int(ByteArrayUtilsForRead.readShort(param1));
            }
            _loc9_.put(_loc6_,_loc8_);
            _loc7_++;
         }
         return _loc9_;
      }
      
      public static function readArrayTask(param1:ByteArray) : Array
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Array = [];
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.readInt();
            _loc5_ = param1.readInt();
            _loc6_ = param1.readInt();
            _loc7_.push([_loc2_,_loc5_,_loc6_]);
            _loc4_++;
         }
         return _loc7_;
      }
      
      public static function readArrayTaskInfo(param1:ByteArray) : Array
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Array = [];
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc2_-- > 0)
         {
            _index = ByteArrayUtilsForRead.readUnsignedInt(param1);
            _loc3_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc5_[_index] = [_loc3_,_loc4_];
         }
         return _loc5_;
      }
      
      public static function readArrayNormal(param1:ByteArray) : Array
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:Array = [];
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = param1.readInt();
            _loc5_.push(_loc3_);
            _loc4_++;
         }
         return _loc5_;
      }
   }
}

