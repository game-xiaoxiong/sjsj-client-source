package data.skill
{
   import cfg.Global;
   import data.AbsIconData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import flash.geom.Point;
   
   public class SkillData extends AbsIconData
   {
      
      public static var skillAll:SkillList = new SkillList();
      
      public var boxid:int;
      
      public var level:int;
      
      public var type:int;
      
      public var releaseTime:int;
      
      public var releaseAction:int;
      
      public var cool:int = 0;
      
      public var coolTime:int;
      
      private var m_group:int;
      
      public var prevSkill:Array;
      
      public var prevAction:Array;
      
      public var forbidenAction:Array;
      
      public var nextSkill:Array;
      
      public var stiffKeyCode:Array;
      
      public var frontKeyCode:Array;
      
      public var onKeyCode:Array;
      
      public var groupSkill:int;
      
      public var useKeyCode:int;
      
      public var completeAutoSkill:int;
      
      public var completeTime:Number = 0;
      
      public var comboPrevSkill:Array;
      
      public var nextComboSkill:Array;
      
      public var nextSkillCtrl:Array;
      
      public var curSkillCtrlAct:Array;
      
      public var nextSkillCtrlShoot:Array;
      
      public var nextSkillCtrlBuff:Array;
      
      public var nextSkillCtrlBuffSelf:Array;
      
      public var nextSkillCtrlType:int;
      
      public var nextSkillCtrlTime:int;
      
      public var lockTimeNew:int = 0;
      
      public var orFirstSkillId:int = 0;
      
      public var lockCDTime:int;
      
      public var lockTime:Array;
      
      public var beforeCombo:Array;
      
      public var keyStopCombo:Array;
      
      public var stopComBo:Boolean;
      
      public var comboShowEffect:Array;
      
      public var repeatAction:Array;
      
      public var buffCheck:Array;
      
      public var buffChangeSkill:Array;
      
      public var flyItemCheck:Array;
      
      public var extraConsume:Array;
      
      public var buffStateUse:Array;
      
      public var clearTargetBuff:Array;
      
      public var buffStopMove:Array;
      
      public var comboEndShowCD:Boolean;
      
      public var buffSkill:int;
      
      public var quiverID:int;
      
      public var quiverTime:int;
      
      public var attackActions:Array;
      
      public var attackMoveLens:Array;
      
      public var attackMoveTimes:Array;
      
      public var attackMoveTypes:Array;
      
      public var attackMoveDown:int;
      
      public var hurtAction:Number;
      
      public var hurtMoveLens:Array;
      
      public var hurtMoveTimes:Array;
      
      public var hurtMoveTypes:Array;
      
      public var hurtEffect:Number;
      
      public var hitDelay:Number;
      
      public var hitStop:int;
      
      public var damageDelay:Array;
      
      public var x:Number;
      
      public var y:Number;
      
      public var z:Number;
      
      public var hitTestMethod:int;
      
      public var rangeX:Number;
      
      public var rangeY:Number;
      
      public var rangeZ:Number;
      
      public var rangeR:Number;
      
      public var consumeHP:Number = 0;
      
      public var consumeMP:Number = 0;
      
      public var visible:Boolean = true;
      
      public var learnItem:SkillLearnData;
      
      public var isEffectByGravity:int;
      
      public var skillEndSpeedX:Number;
      
      private var m_tips:String = "";
      
      public var prepareAction:int;
      
      public var prepareTime:int;
      
      public var isReleaseWhenHurt:int;
      
      public var prevEffect:int;
      
      public var targetType:int;
      
      public var actSound:String;
      
      public var autoCast:int;
      
      public var skillItemid:Array;
      
      public var castByServer:Boolean;
      
      public var completeAction:int;
      
      public var releaseHeight:Array;
      
      public var attackType:int;
      
      public var canHitGround:Boolean = false;
      
      public var canUseInGround:Boolean = false;
      
      public var onlyUseInNormal:Boolean = false;
      
      public var onlyUseInShapeChanged:Boolean = false;
      
      public var isCommonCoolDown:Boolean = false;
      
      public var hasFollowFlyItem:Boolean = false;
      
      private var m_orbmentDescribe:String;
      
      private var m_isShowAct:Boolean = true;
      
      public var sendCastSkillId:int;
      
      public var addHurtTime:int;
      
      public var isMoveTween:Boolean;
      
      public var isKeepDelayBuff:Boolean;
      
      public var canNotReduceCd:Boolean;
      
      public var shootPostion:Boolean;
      
      public var newPos:Point;
      
      public var castByKey:Boolean = true;
      
      public var cooldownUseNext:Boolean = false;
      
      public var limitByMonster:Boolean = false;
      
      public var spawnMonsters:Array;
      
      public var coolType:int;
      
      public var hasBuffId:int;
      
      public var checkAnswer:String;
      
      public var checkKey:String;
      
      public var myIcon:String;
      
      public var consumeType:int;
      
      public var maxLevel:int;
      
      public var switchPositionBuffId:Array;
      
      private var m_hurtActionTime:int;
      
      public var markToMSStiff:int;
      
      public var attackSyncPos:Boolean;
      
      public var cdAddBuff:Array;
      
      public var hitDelaySupper:Boolean;
      
      public var accumulateSkillAuto:Boolean;
      
      public var skinHurtEffectSkill:Array;
      
      public var buffCheckCd:Boolean;
      
      private var skillCfgList:Object;
      
      public function SkillData()
      {
         super();
      }
      
      public static function getNextSkillData(param1:int) : SkillData
      {
         var _loc2_:int = param1 + 1;
         return skillAll.getSkill(_loc2_);
      }
      
      public function getSkinHurtEffect(param1:int) : int
      {
         var _loc2_:int = 0;
         if(Boolean(this.skinHurtEffectSkill) && this.skinHurtEffectSkill.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < this.skinHurtEffectSkill.length)
            {
               if(this.skinHurtEffectSkill[_loc2_][0] == param1)
               {
                  return this.skinHurtEffectSkill[_loc2_][1];
               }
               _loc2_++;
            }
         }
         return 0;
      }
      
      public function get hurtActionTime() : int
      {
         return this.m_hurtActionTime;
      }
      
      public function set hurtActionTime(param1:int) : void
      {
         this.m_hurtActionTime = param1;
      }
      
      public function get actionID() : int
      {
         return int(this.attackActions[0]);
      }
      
      public function set orbmentDescribe(param1:String) : void
      {
         this.m_orbmentDescribe = param1;
         this.m_tips = "";
      }
      
      public function get orbmentDescribe() : String
      {
         return this.m_orbmentDescribe;
      }
      
      private function initSkillCFG() : void
      {
         this.skillCfgList = Global.g_ResourcesManager.getResXMLObject("propOrbmentSkill");
      }
      
      private function getNextSkillIdCanAwake(param1:int) : Boolean
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         for each(_loc2_ in this.skillCfgList)
         {
            if(Boolean(_loc2_) && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["SkillID"]);
               _loc4_ = int(_loc2_["AwakeSkillId"]);
               _loc5_ = int(_loc2_["CanAwake"]);
               if(param1 == _loc3_ && _loc5_ == 2)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      private function getIfAwakeSkillById(param1:int) : Boolean
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         for each(_loc2_ in this.skillCfgList)
         {
            if(Boolean(_loc2_) && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["SkillID"]);
               _loc4_ = int(_loc2_["AwakeSkillId"]);
               if(param1 == _loc3_ && param1 == _loc4_)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      private function ifNextShowAwake() : Boolean
      {
         var _loc3_:int = 0;
         var _loc1_:PropBaseData = SoulModel.getInstance().m_propData;
         var _loc2_:Array = _loc1_.awakeSkillIdList;
         if(this.getNextSkillIdCanAwake(id))
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               if(id == 25300203 || id == 25600202)
               {
                  if(int(id + 3) == _loc2_[_loc3_])
                  {
                     return true;
                  }
               }
               else if(int(id + 2) == _loc2_[_loc3_])
               {
                  return true;
               }
               _loc3_++;
            }
            return false;
         }
         return false;
      }
      
      public function get tips() : String
      {
         var _loc1_:SkillData = null;
         var _loc2_:Number = NaN;
         this.initSkillCFG();
         if(this.ifNextShowAwake())
         {
            if(id == 25300203 || id == 25600202)
            {
               _loc1_ = getNextSkillData(int(id + 2));
            }
            else
            {
               _loc1_ = getNextSkillData(int(id + 1));
            }
         }
         else if(id == 25300204 || id == 25600203)
         {
            _loc1_ = getNextSkillData(int(id + 1));
         }
         else
         {
            _loc1_ = getNextSkillData(id);
         }
         if(this.m_tips.length != 0)
         {
            this.m_tips = "";
         }
         if(this.m_tips.length == 0)
         {
            this.m_tips += "<p><font color=\'#FFFFFF\' size=\'12\'>";
            if(this.getIfAwakeSkillById(id))
            {
               this.m_tips = this.m_tips + "<font color=\'#ffb400\' size=\'14\'><b>" + name + "</b></font>&nbsp;&nbsp;<font color=\'#ffffff\' size=\'14\'></font></p>";
            }
            else
            {
               this.m_tips = this.m_tips + "<font color=\'#ffb400\' size=\'14\'><b>" + name + "</b></font>&nbsp;&nbsp;<font color=\'#ffffff\' size=\'14\'><b>LV" + this.level + "</b></font></p>";
            }
            this.m_tips += "<br/>";
            this.m_tips = this.m_tips + "<font color=\'#ffffff\' size=\'12\'>施放时间：" + this.prepareTime / 1000 + " 秒</font><br/>";
            this.m_tips = this.m_tips + "<font color=\'#ffffff\' size=\'12\'>冷却时间：" + (this.cool - 50) / 1000 + " 秒</font><br/>";
            if(this.consumeType == 2)
            {
               this.m_tips = this.m_tips + "<font color=\'#ffffff\' size=\'12\'>消耗怒气：" + this.consumeMP + "</font><br/>";
            }
            else if(this.consumeType == 7)
            {
               _loc2_ = this.consumeMP / 100;
               this.m_tips = this.m_tips + "<font color=\'#ffffff\' size=\'12\'>消耗血量：" + _loc2_ + "%</font><br/>";
            }
            else if(this.consumeType == 8)
            {
               this.m_tips = this.m_tips + "<font color=\'#ffffff\' size=\'12\'>消耗豪气：" + this.consumeMP + "</font><br/>";
            }
            else if(this.consumeType == 9)
            {
               this.m_tips = this.m_tips + "<font color=\'#ffffff\' size=\'12\'>消耗无双值：" + this.consumeMP + "</font><br/>";
            }
            else
            {
               this.m_tips = this.m_tips + "<font color=\'#ffffff\' size=\'12\'>消耗内力：" + this.consumeMP + "</font><br/>";
            }
            if(Boolean(this.orbmentDescribe))
            {
               this.m_tips = this.m_tips + "<p><textfromat leading=\'0\'><font size=\'12\'>" + "本级需要星点:" + this.orbmentDescribe + "</font></textformat></p>";
            }
            this.m_tips += "<br/>";
            if(Boolean(this.learnItem))
            {
               if(this.learnItem.skillDesc.length > 0)
               {
                  this.m_tips = this.m_tips + "<p><textfromat leading=\'0\'><font size=\'12\'>" + this.learnItem.skillDesc + "</font></textformat></p><br/>";
               }
               if(this.learnItem.currSkillDesc.length > 0)
               {
                  this.m_tips = this.m_tips + "<p><textfromat leading=\'0\'><font size=\'12\'>" + this.learnItem.currSkillDesc + "</font></textformat></p><br/>";
               }
               if(Boolean(id != 0 && _loc1_) && Boolean(_loc1_.learnItem) && this.learnItem.canLevelUp)
               {
                  this.m_tips = this.m_tips + "<font color=\'#ff0000\' size=\'12\'>下一等级：" + "</font><br/>";
                  this.m_tips = this.m_tips + "<p><textfromat leading=\'0\'><font color=\'#ff0000\' size=\'12\'>" + "消耗内力：" + _loc1_.consumeMP + "</font></textformat></p>";
                  this.m_tips = this.m_tips + "<p><textfromat leading=\'0\'><font color=\'#ff0000\' size=\'12\'>" + _loc1_.learnItem.currSkillDesc + "</font></textformat></p>";
                  if(Boolean(_loc1_.orbmentDescribe))
                  {
                     this.m_tips = this.m_tips + "<p><textfromat leading=\'0\'><font color=\'#ff0000\' size=\'12\'>" + "需要星点:" + _loc1_.orbmentDescribe + "</font></textformat></p>";
                  }
                  this.m_tips += "</br>";
               }
               else
               {
                  this.m_tips += "<font color=\'#ff0000\' size=\'12\'>已经满级</font><br/>";
               }
            }
            this.m_tips += "</font></p>";
         }
         return this.m_tips;
      }
      
      public function set group(param1:int) : void
      {
         this.m_group = param1;
      }
      
      public function get group() : int
      {
         return this.m_group;
      }
      
      public function clone() : SkillData
      {
         var _loc1_:SkillData = new SkillData();
         _loc1_.quality = quality;
         _loc1_.id = id;
         _loc1_.name = name;
         _loc1_.icon = icon;
         _loc1_.level = this.level;
         _loc1_.type = this.type;
         _loc1_.cool = this.cool;
         _loc1_.group = this.m_group;
         _loc1_.boxid = this.boxid;
         _loc1_.autoCast = this.autoCast;
         _loc1_.completeAction = this.completeAction;
         _loc1_.prevSkill = this.prevSkill;
         _loc1_.prevAction = this.prevAction;
         _loc1_.forbidenAction = this.forbidenAction;
         _loc1_.nextSkill = this.nextSkill;
         _loc1_.stiffKeyCode = this.stiffKeyCode;
         _loc1_.quiverID = this.quiverID;
         _loc1_.quiverTime = this.quiverTime;
         _loc1_.attackActions = this.attackActions;
         _loc1_.attackMoveLens = this.attackMoveLens;
         _loc1_.attackMoveTimes = this.attackMoveTimes;
         _loc1_.attackMoveTypes = this.attackMoveTypes;
         _loc1_.attackMoveDown = this.attackMoveDown;
         _loc1_.hurtAction = this.hurtAction;
         _loc1_.hurtMoveLens = this.hurtMoveLens;
         _loc1_.hurtMoveTimes = this.hurtMoveTimes;
         _loc1_.hurtMoveTypes = this.hurtMoveTypes;
         _loc1_.hurtEffect = this.hurtEffect;
         _loc1_.hitDelay = this.hitDelay;
         _loc1_.hitStop = this.hitStop;
         _loc1_.damageDelay = this.damageDelay;
         _loc1_.x = this.x;
         _loc1_.y = this.y;
         _loc1_.z = this.z;
         _loc1_.hitTestMethod = this.hitTestMethod;
         _loc1_.rangeX = this.rangeX;
         _loc1_.rangeY = this.rangeY;
         _loc1_.rangeZ = this.rangeZ;
         _loc1_.rangeR = this.rangeR;
         _loc1_.consumeHP = this.consumeHP;
         _loc1_.consumeMP = this.consumeMP;
         _loc1_.visible = this.visible;
         _loc1_.learnItem = this.learnItem;
         _loc1_.isEffectByGravity = this.isEffectByGravity;
         _loc1_.prepareAction = this.prepareAction;
         _loc1_.prepareTime = this.prepareTime;
         _loc1_.releaseAction = this.releaseAction;
         _loc1_.releaseTime = this.releaseTime;
         _loc1_.isReleaseWhenHurt = this.isReleaseWhenHurt;
         _loc1_.actSound = this.actSound;
         _loc1_.targetType = this.targetType;
         _loc1_.attackType = this.attackType;
         _loc1_.orbmentDescribe = this.m_orbmentDescribe;
         _loc1_.skillItemid = this.skillItemid;
         _loc1_.isShowAct = this.isShowAct;
         _loc1_.canHitGround = this.canHitGround;
         _loc1_.canUseInGround = this.canUseInGround;
         _loc1_.onlyUseInNormal = this.onlyUseInNormal;
         _loc1_.onlyUseInShapeChanged = this.onlyUseInShapeChanged;
         _loc1_.isCommonCoolDown = this.isCommonCoolDown;
         _loc1_.hasFollowFlyItem = this.hasFollowFlyItem;
         _loc1_.addHurtTime = this.addHurtTime;
         _loc1_.isMoveTween = this.isMoveTween;
         _loc1_.isKeepDelayBuff = this.isKeepDelayBuff;
         _loc1_.canNotReduceCd = this.canNotReduceCd;
         _loc1_.shootPostion = this.shootPostion;
         _loc1_.castByKey = this.castByKey;
         _loc1_.consumeType = this.consumeType;
         _loc1_.cooldownUseNext = this.cooldownUseNext;
         _loc1_.limitByMonster = this.limitByMonster;
         _loc1_.spawnMonsters = this.spawnMonsters;
         _loc1_.checkKey = this.checkKey;
         _loc1_.checkAnswer = this.checkAnswer;
         _loc1_.maxLevel = this.maxLevel;
         _loc1_.myIcon = this.myIcon;
         _loc1_.buffSkill = this.buffSkill;
         _loc1_.frontKeyCode = this.frontKeyCode;
         _loc1_.onKeyCode = this.onKeyCode;
         _loc1_.groupSkill = this.groupSkill;
         _loc1_.comboPrevSkill = this.comboPrevSkill;
         _loc1_.lockTime = this.lockTime;
         _loc1_.beforeCombo = this.beforeCombo;
         _loc1_.keyStopCombo = this.keyStopCombo;
         _loc1_.comboShowEffect = this.comboShowEffect;
         _loc1_.repeatAction = this.repeatAction;
         _loc1_.completeAutoSkill = this.completeAutoSkill;
         _loc1_.buffCheck = this.buffCheck;
         _loc1_.buffChangeSkill = this.buffChangeSkill;
         _loc1_.extraConsume = this.extraConsume;
         _loc1_.buffStateUse = this.buffStateUse;
         _loc1_.clearTargetBuff = this.clearTargetBuff;
         _loc1_.flyItemCheck = this.flyItemCheck;
         _loc1_.buffStopMove = this.buffStopMove;
         _loc1_.hasBuffId = this.hasBuffId;
         _loc1_.switchPositionBuffId = this.switchPositionBuffId;
         _loc1_.nextComboSkill = this.nextComboSkill;
         _loc1_.nextSkillCtrl = this.nextSkillCtrl;
         _loc1_.nextSkillCtrlType = this.nextSkillCtrlType;
         _loc1_.nextSkillCtrlTime = this.nextSkillCtrlTime;
         _loc1_.curSkillCtrlAct = this.curSkillCtrlAct;
         _loc1_.nextSkillCtrlShoot = this.nextSkillCtrlShoot;
         _loc1_.nextSkillCtrlBuff = this.nextSkillCtrlBuff;
         _loc1_.nextSkillCtrlBuffSelf = this.nextSkillCtrlBuffSelf;
         _loc1_.orFirstSkillId = this.orFirstSkillId;
         _loc1_.markToMSStiff = this.markToMSStiff;
         _loc1_.attackSyncPos = this.attackSyncPos;
         _loc1_.cdAddBuff = this.cdAddBuff;
         _loc1_.hitDelaySupper = this.hitDelaySupper;
         _loc1_.accumulateSkillAuto = this.accumulateSkillAuto;
         _loc1_.skinHurtEffectSkill = this.skinHurtEffectSkill;
         _loc1_.buffCheckCd = this.buffCheckCd;
         _loc1_.lockCDTime = this.lockCDTime;
         _loc1_.releaseHeight = this.releaseHeight;
         return _loc1_;
      }
      
      public function getType() : int
      {
         if(this.onlyUseInShapeChanged)
         {
            return 100;
         }
         var _loc1_:int = int(id / 10000000);
         if(_loc1_ == 5)
         {
            return 2;
         }
         var _loc2_:int = int(id / 1000000);
         if(_loc2_ == 66)
         {
            return 2;
         }
         return _loc1_;
      }
      
      public function get isSatellite() : Boolean
      {
         if(id > 10000000 || this.onlyUseInShapeChanged)
         {
            return true;
         }
         return false;
      }
      
      public function get firstSkill() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(this.onlyUseInShapeChanged)
         {
            if(id > 100000000)
            {
               _loc1_ = id / 10;
            }
            else
            {
               _loc1_ = id;
            }
            _loc2_ = _loc1_ % 10000;
            if(int(_loc2_ / 1000) == 1)
            {
               _loc1_ -= 1000;
            }
            if(this.type == 4 && id > 100000000)
            {
               _loc1_ = id / 10;
            }
            return _loc1_;
         }
         if(id > 100000000)
         {
            _loc1_ = id / 10;
         }
         else
         {
            _loc1_ = id;
         }
         return _loc1_;
      }
      
      public function get isShowAct() : Boolean
      {
         return this.m_isShowAct;
      }
      
      public function set isShowAct(param1:Boolean) : void
      {
         this.m_isShowAct = param1;
      }
      
      public function getPoint(param1:Point, param2:int, param3:Number = 1) : Point
      {
         if(param3 > 1)
         {
            param3 = 1;
         }
         else if(param3 < 0)
         {
            param3 = 0;
         }
         var _loc4_:Point = new Point(0,0);
         _loc4_.x = param1.x + int(this.attackMoveLens[0][0] * param3 * param2);
         _loc4_.y = param1.y + int(this.attackMoveLens[0][1] * param3 * param2);
         return _loc4_;
      }
   }
}

