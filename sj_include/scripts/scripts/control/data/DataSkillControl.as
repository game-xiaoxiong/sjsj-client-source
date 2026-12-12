package control.data
{
   import cfg.Global;
   import cfg.constCFG;
   import common.common_define;
   import data.BuffData;
   import data.GameData;
   import data.IroleData;
   import data.ShootData;
   import data.skill.SkillData;
   import data.skill.SkillLearnData;
   import data.skill.SkillList;
   import flash.utils.Dictionary;
   import utils.StringUtil;
   
   public class DataSkillControl
   {
      
      private static var g_instance:DataSkillControl;
      
      private var m_allShootDic:Dictionary;
      
      private var m_debugShootDic:Dictionary;
      
      private var m_buffArr:Object;
      
      private var m_objAwakeSkillMovie:Object;
      
      private var m_awakeSkillMovieDic:Dictionary;
      
      public function DataSkillControl()
      {
         super();
         if(Boolean(g_instance))
         {
            throw Error("单列");
         }
         this.init();
      }
      
      public static function getInstance() : DataSkillControl
      {
         if(g_instance == null)
         {
            g_instance = new DataSkillControl();
         }
         return g_instance;
      }
      
      private static function compare(param1:int, param2:int) : int
      {
         return param1 - param2;
      }
      
      public static function getSkillLearnCoolDown(param1:SkillLearnData, param2:int = 1) : SkillData
      {
         var _loc3_:SkillList = null;
         var _loc4_:int = 0;
         var _loc5_:SkillData = null;
         if(param2 == 1)
         {
            _loc3_ = GameData.g_skillList;
         }
         else
         {
            _loc3_ = GameData.g_skillAll;
         }
         for each(_loc4_ in param1.skills)
         {
            _loc5_ = _loc3_.getSkill(_loc4_);
            if(Boolean(_loc5_) && _loc5_.coolTime > 0)
            {
               return _loc5_;
            }
         }
         return null;
      }
      
      public static function changeSkillCoolDown(param1:IroleData, param2:SkillData, param3:Boolean, param4:int = 0, param5:int = 0) : void
      {
         var _loc10_:Array = null;
         var _loc11_:SkillData = null;
         var _loc12_:Date = null;
         var _loc13_:int = 0;
         var _loc14_:Array = null;
         var _loc15_:int = 0;
         var _loc16_:SkillData = null;
         var _loc17_:Array = null;
         if(param2.sendCastSkillId > 0)
         {
            DataSkillControl.changeSkillCoolDown(param1,GameData.g_skillList.getSkill(param2.sendCastSkillId),param3,param4,param5);
            return;
         }
         if(!param1 || param1.id != GameData.g_id)
         {
            return;
         }
         var _loc6_:Number = 1;
         if(Boolean(param1.buffContainer) && (param2.boxid == 2 || param2.boxid == 3))
         {
            _loc10_ = param1.buffContainer.skillLessCost;
            if(_loc10_[1] != null)
            {
               _loc6_ = Number(_loc10_[1]);
            }
            else if(_loc10_[3] != null)
            {
               _loc6_ = Number(_loc10_[3]);
            }
         }
         if(param2.canNotReduceCd)
         {
            _loc6_ = 1;
         }
         var _loc7_:Number = param2.cool;
         if(param5 > 0)
         {
            _loc7_ = param5;
         }
         if(param2.type == constCFG.SKILL_COPY && param4 > 0)
         {
            _loc11_ = GameData.g_skillAll.getSkill(param4);
            _loc12_ = new Date();
            if(_loc11_ != null && _loc11_.isReleaseWhenHurt == 1)
            {
               _loc7_ = _loc11_.cool;
               GameData.g_CopyCd1[1] = _loc12_.getTime() + Math.ceil(_loc7_ * _loc6_);
            }
            else
            {
               GameData.g_CopyCd1[0] = _loc12_.getTime() + Math.ceil(_loc7_ * _loc6_);
            }
            GameData.g_CopyCd1[2] = param2.id;
         }
         var _loc8_:int = Math.ceil(_loc7_ * _loc6_);
         var _loc9_:SkillData = GameData.g_skillAll.getSkill(param2.id);
         if(_loc9_.coolType == 1)
         {
            _loc8_ = 0;
         }
         if(!param3)
         {
            _loc8_ += param2.releaseTime;
         }
         if(param2.isCommonCoolDown)
         {
            _loc11_ = GameData.g_skillList.getSkill(param2.id);
            _loc13_ = param2.group;
            if(Boolean(_loc11_))
            {
               _loc13_ = _loc11_.group;
            }
            _loc14_ = GameData.g_skillKeyBox.getValue(_loc13_);
            for each(_loc15_ in _loc14_)
            {
               _loc16_ = GameData.g_skillList.getSkill(_loc15_);
               _loc17_ = [10181,10183,10041,10209,10213,10304,10309,10048,10404,10405,10212];
               if(!_loc16_.canNotReduceCd)
               {
                  if(_loc17_.indexOf(GameData.me.soulID) < 0 && GameData.me.soulID < 10212 && param2.id != 26600104 && param2.id != 266001042)
                  {
                     if(param2.groupSkill > 0)
                     {
                        if(param2.groupSkill == _loc16_.groupSkill)
                        {
                           _loc16_.coolTime = _loc8_;
                        }
                     }
                     else
                     {
                        _loc16_.coolTime = _loc8_;
                     }
                  }
                  else if(_loc16_.isCommonCoolDown)
                  {
                     if(param2.groupSkill > 0)
                     {
                        if(param2.groupSkill == _loc16_.groupSkill)
                        {
                           _loc16_.coolTime = _loc8_;
                        }
                     }
                     else
                     {
                        _loc16_.coolTime = _loc8_;
                     }
                  }
               }
            }
         }
         else
         {
            param2.coolTime = _loc8_;
         }
      }
      
      public static function getNormalSkillOfLearn(param1:SkillLearnData, param2:int = 1) : SkillData
      {
         var _loc3_:SkillList = null;
         var _loc4_:int = 0;
         var _loc5_:SkillData = null;
         var _loc6_:int = 0;
         var _loc7_:SkillData = null;
         if(param2 == 1)
         {
            _loc3_ = GameData.g_skillList;
         }
         else
         {
            _loc3_ = GameData.g_skillAll;
         }
         if(Boolean(param1))
         {
            for each(_loc4_ in param1.skills)
            {
               _loc5_ = _loc3_.getSkill(_loc4_);
               if(Boolean(_loc5_) && _loc5_.onlyUseInNormal)
               {
                  return _loc5_;
               }
            }
            if(Boolean(param1.extraSkills) && param1.extraSkills.length > 0)
            {
               for each(_loc6_ in param1.extraSkills)
               {
                  _loc7_ = _loc3_.getSkill(_loc6_);
                  if(Boolean(_loc7_) && _loc7_.onlyUseInNormal)
                  {
                     if(_loc6_ != param1.id)
                     {
                        return _loc7_;
                     }
                  }
               }
            }
         }
         return null;
      }
      
      public static function getShapeChangedSkillOfLearn(param1:SkillLearnData, param2:int = 0) : SkillData
      {
         var _loc3_:SkillList = null;
         var _loc4_:int = 0;
         var _loc5_:SkillData = null;
         var _loc6_:int = 0;
         var _loc7_:SkillData = null;
         if(param2 == 1)
         {
            _loc3_ = GameData.g_skillList;
         }
         else
         {
            _loc3_ = GameData.g_skillAll;
         }
         for each(_loc4_ in param1.skills)
         {
            _loc5_ = _loc3_.getSkill(_loc4_);
            if(Boolean(_loc5_) && _loc5_.onlyUseInShapeChanged)
            {
               return _loc5_;
            }
         }
         if(Boolean(param1.extraSkills) && param1.extraSkills.length > 0)
         {
            for each(_loc6_ in param1.extraSkills)
            {
               _loc7_ = _loc3_.getSkill(_loc6_);
               if(Boolean(_loc7_) && _loc7_.onlyUseInShapeChanged)
               {
                  if(_loc6_ != param1.id)
                  {
                     return _loc7_;
                  }
               }
            }
         }
         return null;
      }
      
      private function init() : void
      {
         this.m_allShootDic = new Dictionary();
         this.m_buffArr = {};
         this.initSkillCFG();
         this.initSkillLearnCFG();
         this.initAwakeSkillMovie();
      }
      
      private function initSkillCFG() : void
      {
         var _loc2_:SkillData = null;
         var _loc3_:Object = null;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propSkill");
         for each(_loc3_ in _loc1_)
         {
            if(Boolean(_loc3_) && !(_loc3_ is String))
            {
               _loc2_ = this.parseObjToSkillData(_loc3_);
               GameData.g_skillAll.addSkill(_loc2_.id,_loc2_);
            }
         }
      }
      
      private function initSkillLearnCFG() : void
      {
         var _loc1_:SkillLearnData = null;
         var _loc3_:Object = null;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propSkillLearn");
         for each(_loc3_ in _loc2_)
         {
            if(Boolean(_loc3_) && !(_loc3_ is String))
            {
               _loc1_ = this.parseObjToSkillLearnData(_loc3_);
            }
         }
      }
      
      private function parseToSkillData(param1:XML) : SkillData
      {
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Array = null;
         var _loc11_:SkillData = null;
         var _loc2_:SkillData = new SkillData();
         _loc2_.id = int(param1.@id);
         _loc2_.checkKey = String(param1.@checkKey);
         _loc2_.checkAnswer = String(param1.@checkAnswer);
         _loc2_.name = String(param1.@name);
         _loc2_.icon = String(param1.@icon);
         _loc2_.level = int(param1.@level);
         if(_loc2_.level > 5)
         {
            _loc2_.quality = 4;
         }
         _loc2_.type = int(String(param1.@type).split(/,/)[0]);
         _loc2_.cool = int(param1.@cool) + 50;
         _loc2_.consumeMP = int(param1.@consumeMP);
         _loc2_.visible = String(param1.@visible) == "1";
         _loc2_.group = int(param1.@boxid);
         _loc2_.boxid = int(param1.@boxid);
         _loc2_.autoCast = int(param1.@autoCast);
         _loc2_.prevSkill = this.ToNumberArray(param1.@prevSkill);
         _loc2_.prevAction = this.ToNumberArray(param1.@prevAction);
         _loc2_.forbidenAction = this.ToNumberArray(param1.@ForbidenAction);
         _loc2_.nextSkill = this.ToNumberArray(param1.@nextSkill);
         _loc2_.stiffKeyCode = this.ToNumberArray(param1.@StiffKeyCode);
         _loc2_.frontKeyCode = this.ToFrontKeyCodeTable(param1.@FrontKeyCode);
         _loc2_.onKeyCode = this.ToNumberArray(param1.@OnKeyCode);
         _loc2_.groupSkill = int(param1.@groupSkill);
         _loc2_.comboPrevSkill = this.ToNumberArray(param1.@ComboPrevSkill);
         _loc2_.lockTime = this.ToNumberArray(param1.@ComboLockTime);
         _loc2_.beforeCombo = this.ToNumberArray(param1.@IsBeforeCombo);
         _loc2_.keyStopCombo = this.ToNumberArray(param1.@KeyStopCombo);
         _loc2_.comboShowEffect = this.ToNumberArray(param1.@ComboShowEffect);
         _loc2_.repeatAction = this.ToNumberArray(param1.@repeatAction);
         _loc2_.completeAutoSkill = int(param1.@completeAutoSkill);
         _loc2_.buffCheck = this.ToNumberArray(param1.@BuffCheck);
         _loc2_.flyItemCheck = this.ToNumberArray(param1.@FlyItemCheck);
         _loc2_.extraConsume = this.ToNumberArray(param1.@ExtraConsume);
         _loc2_.buffStateUse = this.ToNumberArray(param1.@BuffStateUse);
         _loc2_.clearTargetBuff = this.ToNumberArray(param1.@ClearTargetBuff);
         _loc2_.buffStopMove = this.ToNumberArray(param1.@BuffStopMove);
         _loc2_.orFirstSkillId = int(param1.@FirstSkillId);
         var _loc3_:Array = String(param1.@NextSkillCtrl).split(/;/);
         if(_loc3_ != null && _loc3_.length > 0)
         {
            _loc2_.nextSkillCtrl = [];
            _loc9_ = 0;
            while(_loc9_ < _loc3_.length)
            {
               if(_loc9_ == 0)
               {
                  _loc10_ = _loc3_[_loc9_].split(/,/);
                  _loc2_.nextSkillCtrlTime = int(_loc10_[1]);
                  _loc2_.nextSkillCtrlType = int(_loc10_[0]);
               }
               else
               {
                  _loc2_.nextSkillCtrl.push(this.ToNumberArray(_loc3_[_loc9_]));
               }
               _loc9_++;
            }
         }
         if(Boolean(_loc2_.comboPrevSkill) && _loc2_.comboPrevSkill.length > 0)
         {
            _loc11_ = GameData.g_skillAll.getSkill(_loc2_.comboPrevSkill[0]);
            if(Boolean(_loc11_))
            {
               _loc11_.nextComboSkill = [_loc2_.id,_loc2_.comboPrevSkill[1]];
            }
         }
         if(Boolean(param1.@BuffChangeSkill))
         {
            _loc2_.buffChangeSkill = this.ToNumberArray(param1.@BuffChangeSkill);
         }
         var _loc4_:Array = this.ToNumberArray(param1.@quiver);
         _loc2_.quiverID = int(_loc4_[0]);
         _loc2_.quiverTime = int(_loc4_[1]);
         _loc2_.attackActions = this.ToNumberArray(param1.@attackActions);
         if(_loc2_.attackActions[0] == -1)
         {
            _loc2_.isShowAct = false;
         }
         _loc2_.attackMoveLens = this.ToNumberTable(param1.@attackMoveLens);
         _loc2_.attackMoveTimes = this.ToNumberTable(param1.@attackMoveTime);
         _loc2_.attackMoveTypes = this.ToNumberTable(param1.@attackMoveType);
         _loc2_.attackMoveDown = int(param1.@attackMoveDown);
         _loc2_.hurtAction = int(param1.@hurtAction);
         _loc2_.hurtActionTime = int(param1.@hurtActionTime);
         _loc2_.hurtEffect = int(param1.@hurtEffect);
         _loc2_.hurtMoveLens = this.ToNumberArray(param1.@hurtMoveLen);
         _loc2_.hurtMoveTimes = this.ToNumberArray(param1.@hurtMoveTime);
         _loc2_.hurtMoveTypes = this.ToNumberArray(param1.@hurtMoveType);
         _loc2_.hitDelay = int(param1.@hitDelay);
         _loc2_.hitStop = int(param1.@hitStop);
         _loc2_.damageDelay = this.ToNumberArray(param1.@damageDelay);
         _loc2_.hitTestMethod = int(param1.@hitTestMode);
         var _loc5_:Array = this.ToNumberArray(param1.@hitTestOffset);
         _loc2_.x = _loc5_[0];
         _loc2_.y = _loc5_[1];
         _loc2_.z = _loc5_[2];
         var _loc6_:Array = this.ToNumberArray(param1.@hitTestRange);
         _loc2_.rangeX = _loc6_[0];
         _loc2_.rangeY = _loc6_[1];
         _loc2_.rangeZ = _loc6_[2];
         _loc2_.rangeR = _loc6_[3];
         _loc2_.isEffectByGravity = int(param1.@isEffectByGravity);
         _loc2_.skillEndSpeedX = Number(param1.@skillEndSpeedX);
         _loc2_.prepareTime = int(param1.@prepareActionsTime);
         _loc2_.prepareAction = int(param1.@prepareActions);
         _loc2_.releaseTime = int(param1.@releaseTime);
         _loc2_.releaseAction = int(param1.@releaseActions);
         _loc2_.isReleaseWhenHurt = int(param1.@isReleaseWhenHurt);
         _loc2_.actSound = String(param1.@actSound);
         _loc2_.prevEffect = int(param1.@prevEffect);
         _loc2_.targetType = this.getTargetType(param1.@targetType);
         _loc2_.attackType = int(param1.@attackType);
         _loc2_.skillItemid = this.ToNumberArray(param1.@skillItemid);
         _loc2_.consumeType = int(param1.@consumeType);
         _loc2_.spawnMonsters = this.ToNumberArray(param1.@spawnMonsters);
         _loc2_.switchPositionBuffId = this.ToNumberArray(param1.@SwitchPosition);
         _loc2_.releaseHeight = this.ToNumberArray(param1.@ReleaseHeight);
         var _loc7_:Array = this.ToNumberArray(param1.@specialEffect);
         for each(_loc8_ in _loc7_)
         {
            switch(_loc8_)
            {
               case 1:
                  _loc2_.canUseInGround = true;
                  break;
               case 2:
                  _loc2_.canHitGround = true;
                  break;
               case 3:
                  _loc2_.onlyUseInNormal = true;
                  break;
               case 4:
                  _loc2_.onlyUseInShapeChanged = true;
                  break;
               case 5:
                  _loc2_.isCommonCoolDown = true;
                  break;
               case 6:
                  _loc2_.addHurtTime = 0;
                  break;
               case 7:
                  _loc2_.castByKey = false;
                  break;
               case 8:
                  _loc2_.hasFollowFlyItem = true;
                  break;
               case 9:
                  _loc2_.cooldownUseNext = true;
                  break;
               case 10:
                  _loc2_.limitByMonster = true;
                  break;
               case 11:
                  _loc2_.addHurtTime = _loc2_.hurtActionTime;
                  break;
               case 12:
                  _loc2_.isMoveTween = true;
                  break;
               case 13:
                  _loc2_.isKeepDelayBuff = true;
                  break;
               case 14:
                  _loc2_.canNotReduceCd = true;
            }
         }
         _loc2_.maxLevel = int(param1.@maxLevel);
         return _loc2_;
      }
      
      private function getTargetType(param1:String) : int
      {
         switch(param1)
         {
            case "SO_SELF":
               return common_define.SO_SELF;
            case "SO_TEAM":
               return common_define.SO_TEAM;
            case "SO_ENEMY":
               return common_define.SO_ENEMY;
            case "SO_PLAYER":
               return common_define.SO_PLAYER;
            case "SO_ALL":
               return common_define.SO_ALL;
            default:
               return common_define.SO_ENEMY;
         }
      }
      
      private function parseToSkillLearnData(param1:XML) : SkillLearnData
      {
         var _loc2_:SkillData = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:SkillLearnData = new SkillLearnData();
         _loc3_.id = int(param1.@id);
         _loc3_.name = String(param1.@name);
         _loc3_.careerID = int(param1.@careerID);
         _loc3_.skillLevel = int(param1.@skillLevel);
         _loc3_.skills = this.ToNumberArray(param1.@skills);
         _loc3_.extraSkills = this.ToNumberArray(param1.@extraSkills);
         _loc3_.levelLimit = int(param1.@levelLimit);
         _loc3_.needExp = this.ToNumberArray(param1.@needExp);
         _loc3_.price = int(param1.@price);
         _loc3_.currSkillDesc = String(param1.@currSkillDesc);
         _loc3_.skillDesc = String(param1.@skillDesc);
         _loc3_.canLevelUp = _loc3_.needExp[0] != 3;
         while(_loc4_ < _loc3_.skills.length)
         {
            _loc5_ = int(_loc3_.skills[_loc4_++]);
            _loc2_ = GameData.g_skillAll.getSkill(_loc5_);
            if(_loc2_)
            {
               if(_loc5_ == _loc3_.id)
               {
                  _loc2_.learnItem = _loc3_;
               }
               if(!_loc2_.learnItem)
               {
                  _loc2_.learnItem = _loc3_;
               }
            }
         }
         return _loc3_;
      }
      
      public function readSimpleSkill(param1:int) : SkillData
      {
         return GameData.g_skillAll.getSkill(param1);
      }
      
      public function _getShootSkillData2(param1:int) : ShootData
      {
         var _loc5_:Object = null;
         var _loc6_:Array = null;
         var _loc7_:Array = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:Array = null;
         var _loc12_:Array = null;
         var _loc13_:int = 0;
         var _loc2_:ShootData = null;
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         if(!this.m_debugShootDic)
         {
            this.m_debugShootDic = new Dictionary();
         }
         if(!this.m_debugShootDic[param1])
         {
            this.getShootSkillDataFromListOrXML(param1);
            this.m_debugShootDic[param1] = this.m_allShootDic[param1];
         }
         _loc2_ = this.m_debugShootDic[param1];
         if(Boolean(_loc2_))
         {
            _loc2_ = _loc2_;
         }
         else
         {
            _loc2_ = new ShootData();
            _loc3_ = Global.g_ResourcesManager.getResXMLObject("propShootSkill");
            _loc5_ = _loc3_[param1];
            if(!_loc5_)
            {
               return null;
            }
            _loc2_.lifecycle = int(_loc5_.lifecycle);
            _loc6_ = this.ToNumberArray(_loc5_.hitTestRange);
            _loc2_.rangeX = _loc6_[0];
            _loc2_.rangeY = _loc6_[1];
            _loc2_.rangeZ = _loc6_[2];
            _loc2_.rangeR = _loc6_[3];
            if(_loc6_[4] != null)
            {
               _loc2_.rangeExpand = [];
               _loc2_.rangeExpand[0] = _loc6_[4];
               _loc2_.rangeExpand[1] = _loc6_[5];
            }
            _loc2_.shootMovieID = int(_loc5_.movieId);
            _loc2_.disappearMoed = int(_loc5_.disappearMode);
            _loc2_.speedX = Number(String(_loc5_.speedXYZ).split(/,/)[0]);
            _loc2_.speedY = Number(String(_loc5_.speedXYZ).split(/,/)[1]);
            _loc2_.speedZ = Number(String(_loc5_.speedXYZ).split(/,/)[2]);
            _loc2_.placeX = Number(String(_loc5_.placeOffset).split(/,/)[0]);
            _loc2_.placeY = Number(String(_loc5_.placeOffset).split(/,/)[1]);
            _loc2_.placeZ = Number(String(_loc5_.placeOffset).split(/,/)[2]);
            _loc2_.hitTestMode = int(_loc5_.hitTestMode);
            _loc4_ = this.ToNumberArray(_loc5_.quiver);
            _loc2_.quiverID = int(_loc4_[0]);
            _loc2_.quiverTime = int(_loc4_[1]);
            _loc2_.hitSpace = Number(_loc5_.hitSpace);
            _loc2_.hurtEffect = Number(_loc5_.hurtEffect);
            _loc2_.attackOne = int(_loc5_.isAttackOne);
            _loc2_.shootid = param1;
            _loc2_.trajectory = _loc5_.trajectory;
            _loc2_.duration = this.ToNumberArray(_loc5_.duration);
            _loc2_.status = 0;
            _loc2_.attacked = false;
            _loc2_.hitStop = int(_loc5_.hitStop);
            _loc2_.hitCompleteSkillId = int(_loc5_.HitCompleteSkillId);
            _loc2_.isBack = int(_loc5_.isBack);
            _loc2_.damageDelay = this.ToNumberArray(_loc5_.damageDelay);
            _loc2_.skinMovie = StringUtil.extractStringToArrayArr(_loc5_.skinMovieId);
            _loc2_.isHung = int(_loc5_.isHang);
            _loc2_.destoryFlyItem = int(_loc5_.DestoryFlyItem);
            _loc2_.destoryFilyItemType = int(_loc5_.DestoryFlyItemType);
            _loc2_.throwSubItem = int(_loc5_.throwSubItem);
            if(Boolean(_loc5_.specialEffect))
            {
               _loc8_ = this.ToNumberArray(_loc5_.specialEffect);
               for each(_loc9_ in _loc8_)
               {
                  switch(_loc9_)
                  {
                     case 1:
                        _loc2_.canHurtGround = true;
                        break;
                     case 2:
                        _loc2_.hasHeight = true;
                        break;
                     case 7:
                        _loc2_.hitActNext = true;
                        break;
                     case 8:
                        _loc2_.roleHeight = true;
                        break;
                     case 9:
                        _loc2_.floorLayer = true;
                        break;
                     case 10:
                        _loc2_.blockAction = true;
                        break;
                     case 11:
                        _loc2_.blockAttackAction = true;
                        break;
                     case 12:
                        _loc2_.noHeight = true;
                        break;
                     case 13:
                        _loc2_.addHurtTime = _loc2_.hurtActionTime;
                        break;
                     case 14:
                        _loc2_.cacheInitPoint = true;
                        break;
                     case 17:
                        _loc2_.hitTurnDir = true;
                        break;
                     case 18:
                        _loc2_.notMeColor = true;
                        break;
                     case 19:
                        _loc2_.shootFlip = true;
                        break;
                     case 20:
                        _loc2_.floorUp = true;
                        break;
                     case 21:
                        _loc2_.canAtkUpBuff = true;
                        break;
                     case 22:
                        _loc2_.attackDown = true;
                  }
               }
            }
            _loc2_.showDelayTime = _loc5_.showDelayTime;
            _loc2_.startHitDelay = int(_loc5_.startHitDelayTime);
            _loc2_.hurtMoveLens = this.ToNumberArray(_loc5_.hurtMoveLen);
            _loc2_.disappearDropId = this.ToNumberArray(_loc5_.DisappearDropId);
            _loc2_.hitAutoCastSkillId = int(_loc5_.HitAutoCastSkillId);
            _loc2_.movieScale = Number(_loc5_.MovieScale);
            _loc2_.pauseCalculateLifeCycle = this.ToNumberArray(_loc5_.PauseCalculateLifeCycle);
            _loc2_.destoryEvent = this.ToNumberArray(_loc5_.DestoryEvent);
            _loc7_ = String(_loc5_.ClientEvent).split(/;/);
            if(_loc7_ != null && _loc7_.length > 0)
            {
               _loc10_ = 0;
               while(_loc10_ < _loc7_.length)
               {
                  _loc11_ = _loc7_[_loc10_].split(/,/);
                  switch(int(_loc11_[0]))
                  {
                     case 1:
                        _loc12_ = [];
                        _loc13_ = 1;
                        while(_loc13_ < _loc11_.length)
                        {
                           _loc12_.push(int(_loc11_[_loc13_]));
                           _loc13_++;
                        }
                        _loc2_.checkAction = _loc12_;
                        break;
                     case 2:
                        _loc12_ = [];
                        _loc13_ = 1;
                        while(_loc13_ < _loc11_.length)
                        {
                           _loc12_.push(int(_loc11_[_loc13_]));
                           _loc13_++;
                        }
                        _loc2_.checkActionAppear = _loc12_;
                        break;
                     case 3:
                        _loc12_ = [];
                        _loc13_ = 1;
                        while(_loc13_ < _loc11_.length)
                        {
                           _loc12_.push(int(_loc11_[_loc13_]));
                           _loc13_++;
                        }
                        _loc2_.buffPos = _loc12_;
                        break;
                     case 4:
                        _loc12_ = [];
                        _loc13_ = 1;
                        while(_loc13_ < _loc11_.length)
                        {
                           _loc12_.push(int(_loc11_[_loc13_]));
                           _loc13_++;
                        }
                        _loc2_.hitNextBuff = _loc12_;
                        break;
                     case 5:
                        _loc2_.isPosMap = true;
                        break;
                     case 6:
                        _loc12_ = [];
                        _loc13_ = 1;
                        while(_loc13_ < _loc11_.length)
                        {
                           _loc12_.push([int(_loc11_[_loc13_]),int(_loc11_[_loc13_ + 1])]);
                           _loc13_ += 2;
                        }
                        _loc2_.skinHurtEffect = _loc12_;
                  }
                  _loc10_++;
               }
            }
            if(_loc5_.DestoryMixAndCreate != "")
            {
               _loc2_.destoryMixAndCreate = this.ToNumberTable(_loc5_.DestoryMixAndCreate);
            }
            _loc2_.flyItemHitGatherEnemy = this.ToNumberArray(_loc5_.FlyItemHitGatherEnemy);
            this.m_debugShootDic[param1] = _loc2_;
            _loc2_ = _loc2_;
         }
         return _loc2_;
      }
      
      public function getCheckShootList() : Array
      {
         var _loc3_:Object = null;
         var _loc4_:ShootData = null;
         var _loc1_:Array = [];
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propShootSkill");
         for each(_loc3_ in _loc2_)
         {
            if(!(_loc3_ is String))
            {
               _loc4_ = this.getShootSkillDataFromListOrXML(_loc3_.id);
               if(Boolean(_loc4_))
               {
                  _loc1_.push(_loc4_);
               }
            }
         }
         return _loc1_;
      }
      
      public function getShootSkillDataFromListOrXML(param1:int) : ShootData
      {
         var _loc4_:Object = null;
         var _loc6_:Array = null;
         var _loc7_:Array = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:Array = null;
         var _loc12_:Array = null;
         var _loc13_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc5_:ShootData = this.m_allShootDic[param1];
         if(!_loc5_)
         {
            _loc2_ = Global.g_ResourcesManager.getResXMLObject("propShootSkill");
            _loc4_ = _loc2_[param1];
            if(!_loc4_)
            {
               return null;
            }
            _loc5_ = new ShootData();
            _loc5_.lifecycle = int(_loc4_.lifecycle);
            _loc6_ = this.ToNumberArray(_loc4_.hitTestRange);
            _loc5_.rangeX = _loc6_[0];
            _loc5_.rangeY = _loc6_[1];
            _loc5_.rangeZ = _loc6_[2];
            _loc5_.rangeR = _loc6_[3];
            if(_loc6_[4] != null)
            {
               _loc5_.rangeExpand = [];
               _loc5_.rangeExpand[0] = _loc6_[4];
               _loc5_.rangeExpand[1] = _loc6_[5];
               _loc5_.rangeExpand[2] = 0;
            }
            _loc5_.shootMovieID = int(_loc4_.movieId);
            _loc5_.disappearMoed = int(_loc4_.disappearMode);
            _loc5_.speedX = Number(String(_loc4_.speedXYZ).split(/,/)[0]);
            _loc5_.speedY = Number(String(_loc4_.speedXYZ).split(/,/)[1]);
            _loc5_.speedZ = Number(String(_loc4_.speedXYZ).split(/,/)[2]);
            _loc5_.placeX = Number(String(_loc4_.placeOffset).split(/,/)[0]);
            _loc5_.placeY = Number(String(_loc4_.placeOffset).split(/,/)[1]);
            _loc5_.placeZ = Number(String(_loc4_.placeOffset).split(/,/)[2]);
            _loc5_.hitTestMode = int(_loc4_.hitTestMode);
            _loc3_ = this.ToNumberArray(_loc4_.quiver);
            _loc5_.quiverID = int(_loc3_[0]);
            _loc5_.quiverTime = int(_loc3_[1]);
            _loc5_.hitSpace = Number(_loc4_.hitSpace);
            _loc5_.hurtEffect = Number(_loc4_.hurtEffect);
            _loc5_.hurtAction = int(_loc4_.hurtAction);
            _loc5_.attackOne = int(_loc4_.isAttackOne);
            _loc5_.shootid = param1;
            _loc5_.trajectory = _loc4_.trajectory;
            _loc5_.duration = this.ToNumberArray(_loc4_.duration);
            _loc5_.status = 0;
            _loc5_.attacked = false;
            _loc5_.checkAnswer = String(_loc4_.checkAnswer);
            _loc5_.checkKey = String(_loc4_.checkKey);
            _loc5_.hitStop = int(_loc4_.hitStop);
            _loc5_.hitCompleteSkillId = int(_loc4_.HitCompleteSkillId);
            _loc5_.isBack = int(_loc4_.isBack);
            _loc5_.damageDelay = this.ToNumberArray(_loc4_.damageDelay);
            _loc5_.hurtActionTime = int(_loc4_.hurtActionTime);
            _loc5_.isHung = _loc4_.isHang;
            _loc5_.destoryFlyItem = _loc4_.DestoryFlyItem;
            _loc5_.destoryFilyItemType = _loc4_.DestoryFlyItemType;
            _loc5_.throwSubItem = _loc4_.throwSubItem;
            _loc5_.subFlyItem = this.ToNumberArray(_loc4_.subFlyItem);
            _loc5_.disappearGroup = this.ToNumberArray(_loc4_.disappearGroup);
            _loc5_.disappearHitGroup = this.ToNumberArray(_loc4_.disappearHitGroup);
            _loc5_.disappearDebuff = this.ToNumberArray(_loc4_.DisappearDebuff);
            _loc5_.changeRoleHeight = this.ToNumberArray(_loc4_.ChangeRoleHeight);
            _loc5_.blockArea = this.ToNumberArray(_loc4_.BlockArea);
            _loc5_.showTime = _loc4_.ShowTime;
            _loc5_.removeShoot = _loc4_.RemoveShoot;
            _loc5_.skinMovie = StringUtil.extractStringToArrayArr(_loc4_.skinMovieId);
            _loc5_.callFlyItemPath = this.ToNumberArray(_loc4_.CallFlyItemPath);
            if(Boolean(_loc4_.specialEffect))
            {
               _loc8_ = this.ToNumberArray(_loc4_.specialEffect);
               for each(_loc9_ in _loc8_)
               {
                  switch(_loc9_)
                  {
                     case 1:
                        _loc5_.canHurtGround = true;
                        break;
                     case 2:
                        _loc5_.hasHeight = true;
                        break;
                     case 7:
                        _loc5_.hitActNext = true;
                        break;
                     case 8:
                        _loc5_.roleHeight = true;
                        break;
                     case 9:
                        _loc5_.floorLayer = true;
                        break;
                     case 10:
                        _loc5_.blockAction = true;
                        break;
                     case 11:
                        _loc5_.blockAttackAction = true;
                        break;
                     case 12:
                        _loc5_.noHeight = true;
                        break;
                     case 13:
                        _loc5_.addHurtTime = _loc5_.hurtActionTime;
                        break;
                     case 14:
                        _loc5_.cacheInitPoint = true;
                        break;
                     case 15:
                        _loc5_.isBlockMove = true;
                        break;
                     case 16:
                        _loc5_.disappearHitBlock = true;
                        break;
                     case 17:
                        _loc5_.hitTurnDir = true;
                        break;
                     case 18:
                        _loc5_.notMeColor = true;
                        break;
                     case 19:
                        _loc5_.shootFlip = true;
                        break;
                     case 20:
                        _loc5_.floorUp = true;
                        break;
                     case 21:
                        _loc5_.canAtkUpBuff = true;
                        break;
                     case 22:
                        _loc5_.attackDown = true;
                  }
               }
            }
            _loc5_.showDelayTime = _loc4_.showDelayTime;
            _loc5_.startHitDelay = int(_loc4_.startHitDelayTime);
            _loc5_.hurtMoveLens = this.ToNumberArray(_loc4_.hurtMoveLen);
            _loc5_.disappearDropId = this.ToNumberArray(_loc4_.DisappearDropId);
            _loc5_.hitAutoCastSkillId = int(_loc4_.HitAutoCastSkillId);
            _loc5_.pauseCalculateLifeCycle = this.ToNumberArray(_loc4_.PauseCalculateLifeCycle);
            _loc5_.destoryEvent = this.ToNumberArray(_loc4_.DestoryEvent);
            _loc7_ = String(_loc4_.ClientEvent).split(/;/);
            if(_loc7_ != null && _loc7_.length > 0)
            {
               _loc10_ = 0;
               while(_loc10_ < _loc7_.length)
               {
                  _loc11_ = _loc7_[_loc10_].split(/,/);
                  switch(int(_loc11_[0]))
                  {
                     case 1:
                        _loc12_ = [];
                        _loc13_ = 1;
                        while(_loc13_ < _loc11_.length)
                        {
                           _loc12_.push(int(_loc11_[_loc13_]));
                           _loc13_++;
                        }
                        _loc5_.checkAction = _loc12_;
                        break;
                     case 2:
                        _loc12_ = [];
                        _loc13_ = 1;
                        while(_loc13_ < _loc11_.length)
                        {
                           _loc12_.push(int(_loc11_[_loc13_]));
                           _loc13_++;
                        }
                        _loc5_.checkActionAppear = _loc12_;
                        break;
                     case 3:
                        _loc12_ = [];
                        _loc13_ = 1;
                        while(_loc13_ < _loc11_.length)
                        {
                           _loc12_.push(int(_loc11_[_loc13_]));
                           _loc13_++;
                        }
                        _loc5_.buffPos = _loc12_;
                        break;
                     case 4:
                        _loc12_ = [];
                        _loc13_ = 1;
                        while(_loc13_ < _loc11_.length)
                        {
                           _loc12_.push(int(_loc11_[_loc13_]));
                           _loc13_++;
                        }
                        _loc5_.hitNextBuff = _loc12_;
                        break;
                     case 5:
                        _loc5_.isPosMap = true;
                        break;
                     case 6:
                        _loc12_ = [];
                        _loc13_ = 1;
                        while(_loc13_ < _loc11_.length)
                        {
                           _loc12_.push([int(_loc11_[_loc13_]),int(_loc11_[_loc13_ + 1])]);
                           _loc13_ += 2;
                        }
                        _loc5_.skinHurtEffect = _loc12_;
                  }
                  _loc10_++;
               }
            }
            if(_loc4_.DestoryMixAndCreate != "")
            {
               _loc5_.destoryMixAndCreate = this.ToNumberTable(_loc4_.DestoryMixAndCreate);
            }
            _loc5_.flyItemHitGatherEnemy = this.ToNumberArray(_loc4_.FlyItemHitGatherEnemy);
            _loc5_.movieScale = Number(_loc4_.MovieScale);
            this.m_allShootDic[param1] = _loc5_;
         }
         return _loc5_.clone();
      }
      
      public function getShootSkillData(param1:int, param2:int, param3:int, param4:Object, param5:int, param6:int) : ShootData
      {
         var _loc7_:ShootData = null;
         var _loc8_:IroleData = null;
         if(this.m_debugShootDic != null)
         {
            _loc7_ = this.m_debugShootDic[param2];
            if(!_loc7_)
            {
               _loc7_ = this.m_allShootDic[param2];
            }
         }
         else
         {
            _loc7_ = this.m_allShootDic[param2];
         }
         if(Boolean(_loc7_))
         {
            _loc7_ = _loc7_.clone();
         }
         else
         {
            _loc7_ = this.getShootSkillDataFromListOrXML(param2);
         }
         if(!_loc7_)
         {
            return null;
         }
         if(_loc7_.isBack == 1)
         {
            _loc7_.dir = -param5;
         }
         else
         {
            _loc7_.dir = param5;
         }
         _loc7_.sendPlayerID = param3;
         _loc7_.x = param4.x;
         _loc7_.y = param4.y;
         if(_loc7_.noHeight)
         {
            _loc7_.h = 0;
         }
         else
         {
            _loc7_.h = param4.h;
         }
         _loc7_.id = param1;
         _loc7_.hitType = param6;
         if(param3 > 0)
         {
            _loc7_.shootType = 1;
            _loc8_ = GameData.g_playerList.getPlayer(param3);
         }
         else
         {
            _loc7_.shootType = 2;
            _loc8_ = GameData.g_monsterList.getMonster(param3);
         }
         if(Boolean(_loc8_))
         {
            _loc7_.social = _loc8_.social;
         }
         return _loc7_;
      }
      
      private function ToFrontKeyCodeTable(param1:String) : Array
      {
         if(param1.indexOf(";") == -1)
         {
            return this.ToNumberArray(param1);
         }
         var _loc2_:Array = this.ToNumberTable(param1);
         var _loc3_:* = int(_loc2_[_loc2_.length - 1]);
         _loc2_[_loc2_.length - 1] = _loc3_;
         return _loc2_;
      }
      
      private function ToNumberTable(param1:String) : Array
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:Array = param1.split(";");
         var _loc6_:Array = [];
         while(_loc7_ < _loc5_.length)
         {
            _loc2_ = _loc5_[_loc7_].toString().split(",");
            _loc3_ = [];
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc3_.push(Number(_loc2_[_loc4_]));
               _loc4_++;
            }
            _loc6_.push(_loc3_);
            _loc7_++;
         }
         return _loc6_;
      }
      
      private function ToNumberArray(param1:String, param2:String = ",") : Array
      {
         var _loc5_:int = 0;
         if(param1.length <= 0)
         {
            return [];
         }
         var _loc3_:Array = param1.split(param2);
         var _loc4_:Array = [];
         while(_loc5_ < _loc3_.length)
         {
            _loc4_.push(Number(_loc3_[_loc5_]));
            _loc5_++;
         }
         return _loc4_;
      }
      
      private function ToNumber(param1:Array) : void
      {
         var _loc2_:uint = 0;
         while(_loc2_ < param1.length)
         {
            param1[_loc2_] = Number(param1[_loc2_]);
            _loc2_++;
         }
      }
      
      public function clearSkill() : void
      {
         GameData.g_skillList.clearSkill();
      }
      
      public function addSkill(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:SkillData = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         GameData.g_skillKeyBox.clear();
         GameData.g_skillSortList.clear();
         GameData.g_ActKey = [];
         GameData.g_nextSkillShoot = [];
         GameData.g_nextSkillBuff = [];
         GameData.g_KeyNextSkill = [[0,0],[0,0],[0,0],[0,0],[0,0]];
         GameData.g_ActKeyList2 = [];
         GameData.g_checkSkillCdAddBuff = [0,0];
         _loc5_ = 0;
         var _loc6_:int = 3;
         var _loc7_:int = 9;
         var _loc8_:Boolean = true;
         while(_loc5_ < param1.length)
         {
            _loc2_ = int(param1[_loc5_]);
            _loc3_ = GameData.g_skillAll.getSkill(_loc2_);
            _loc3_ = _loc3_.clone();
            GameData.g_skillList.addSkill(_loc3_.id,_loc3_);
            if(Boolean(_loc3_.frontKeyCode) && _loc3_.frontKeyCode[_loc3_.frontKeyCode.length - 1] == 10)
            {
               GameData.g_ActKeyList2.push(_loc3_.frontKeyCode[2]);
            }
            if(Boolean(_loc3_.cdAddBuff) && Boolean(_loc3_.cdAddBuff.length > 0) && _loc3_.id == _loc3_.orFirstSkillId)
            {
               GameData.g_checkSkillCdAddBuff[0] = _loc3_.id;
               GameData.g_checkSkillCdAddBuff[1] = _loc3_.cdAddBuff[0];
            }
            _loc8_ = true;
            if(_loc3_.getType() == common_define.SKILL_TYPE_ACTIVE)
            {
               _loc3_.group = _loc6_;
               _loc6_++;
            }
            else if(_loc3_.getType() == common_define.SKILL_TYPE_PASSIVE)
            {
               _loc3_.group = _loc7_;
               _loc7_++;
               _loc8_ = false;
            }
            else if(_loc3_.getType() != common_define.SKILL_TYPE_TALENT)
            {
               _loc8_ = false;
            }
            if(_loc3_.group == 2 || _loc3_.getType() == common_define.SKILL_TYPE_ACTIVE)
            {
            }
            if(_loc3_.boxid == 9)
            {
               _loc3_.group = 100 + 9;
               _loc8_ = true;
            }
            if(_loc8_ == true)
            {
               _loc4_ = GameData.g_skillKeyBox.getValue(_loc3_.group) as Array;
               if(!_loc4_)
               {
                  _loc4_ = [];
               }
               _loc4_.push(_loc3_.id);
               GameData.g_skillKeyBox.put(_loc3_.group,_loc4_);
            }
            _loc5_++;
         }
         this.refreshSkillGroup();
      }
      
      internal function sortAllSkill(param1:Array) : Array
      {
         var _loc3_:SkillData = null;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         var _loc6_:Boolean = false;
         var _loc7_:int = 0;
         var _loc2_:Array = [];
         if(GameData.me.soulID > 10200)
         {
            _loc4_ = [];
            _loc5_ = [130801055,130801056];
            _loc6_ = false;
            _loc7_ = 0;
            while(_loc7_ < param1.length)
            {
               if(_loc5_.indexOf(param1[_loc7_]) >= 0)
               {
                  _loc6_ = true;
               }
               else
               {
                  _loc3_ = GameData.g_skillList.getSkill(param1[_loc7_]);
                  if(Boolean(_loc3_.frontKeyCode) && (_loc3_.frontKeyCode[1] == 1 || _loc3_.frontKeyCode[1] == 3 || _loc3_.frontKeyCode[1] == 5 || _loc3_.frontKeyCode[0] == 7))
                  {
                     _loc4_.unshift(param1[_loc7_]);
                  }
                  else
                  {
                     _loc4_.push(param1[_loc7_]);
                  }
               }
               _loc7_++;
            }
            if(_loc6_)
            {
               _loc7_ = 0;
               while(_loc7_ < _loc5_.length)
               {
                  _loc4_.unshift(_loc5_[_loc7_]);
                  _loc7_++;
               }
            }
            _loc2_ = _loc4_;
         }
         if(GameData.me.soulID == 10207)
         {
            _loc2_.sort(compare);
         }
         return _loc2_;
      }
      
      public function refreshSkillGroup() : void
      {
         var _loc1_:Array = null;
         var _loc2_:SkillData = null;
         var _loc4_:int = 0;
         var _loc5_:SkillData = null;
         var _loc3_:Array = GameData.g_skillList.getValues();
         for each(_loc2_ in _loc3_)
         {
            if(_loc2_.isSatellite)
            {
               _loc4_ = _loc2_.firstSkill;
               if(_loc2_.orFirstSkillId > 0 && _loc2_.id < 100000000 && !_loc2_.onlyUseInShapeChanged)
               {
                  _loc4_ = _loc2_.orFirstSkillId;
               }
               _loc5_ = GameData.g_skillList.getSkill(_loc4_);
               if(!_loc5_)
               {
                  _loc5_ = _loc2_;
               }
               _loc2_.group = _loc5_.group;
               if(_loc2_.boxid == 11)
               {
                  _loc2_.group = 1;
               }
               _loc1_ = GameData.g_skillKeyBox.getValue(_loc2_.group) as Array;
               if(!_loc1_)
               {
                  _loc1_ = [];
               }
               _loc1_.push(_loc2_.id);
               GameData.g_skillKeyBox.put(_loc2_.group,_loc1_);
            }
         }
      }
      
      public function readBuffCFG(param1:uint) : BuffData
      {
         var _loc8_:Array = null;
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc11_:Array = null;
         var _loc12_:Array = null;
         var _loc13_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:BuffData = null;
         if(Boolean(this.m_buffArr[param1]))
         {
            return (this.m_buffArr[param1] as BuffData).clone();
         }
         _loc2_ = Global.g_ResourcesManager.getResXMLObject(constCFG.BUFF);
         _loc3_ = _loc2_[param1];
         if(!_loc3_)
         {
            return null;
         }
         _loc4_ = new BuffData();
         _loc4_.id = uint(_loc3_.id);
         _loc4_.name = _loc3_.name;
         _loc4_.icon = _loc3_.icon;
         _loc4_.desc = _loc3_.Desc;
         _loc4_.bigIcon = _loc3_.BigIcon;
         _loc4_.buffTitle = _loc3_.BuffTitle;
         _loc4_.buffLvl = int(_loc3_.BuffLvl);
         _loc4_.changeJumpToSkill = StringUtil.extractStringToIntArray2(_loc3_.changeJumpToSkill);
         _loc4_.totalTimeMonster = int(Number(_loc3_.time) * 1000);
         if(Boolean(_loc3_.timePlayer))
         {
            _loc4_.totalTimePlayer = int(Number(_loc3_.time) * 1000);
         }
         else
         {
            _loc4_.totalTimePlayer = _loc4_.totalTimeMonster;
         }
         _loc4_.interval = int(Number(_loc3_.interval) * 1000);
         _loc4_.type = int(_loc3_.buffType);
         _loc4_.valuesForMonster = this.parseToValues(_loc3_.values,_loc4_.type);
         if(Boolean(_loc3_.valuesPlayer))
         {
            _loc4_.valuesForPlayer = this.parseToValues(_loc3_.valuesPlayer,_loc4_.type);
         }
         else
         {
            _loc4_.valuesForPlayer = _loc4_.valuesForMonster;
         }
         _loc4_.color = int(String(_loc3_.color));
         _loc4_.stroke = int(_loc3_.stroke);
         _loc4_.effectact = int(_loc3_.effectId);
         _loc4_.hurtEffectAct = int(_loc3_.hurtEffectId);
         _loc4_.objNameTop = int(_loc3_.ObjNameTop);
         _loc4_.actId = int(_loc3_.actId);
         _loc4_.layout = int(_loc3_.layout);
         _loc4_.scope = int(_loc3_.scope);
         _loc4_.skinEffectId = StringUtil.extractStringToArrayArr(_loc3_.skinEffectId);
         _loc4_.delayEvent = StringUtil.extractStringToIntArray(_loc3_.DelayEvent);
         var _loc5_:String = String(_loc3_.check);
         if(_loc5_ != "")
         {
            _loc8_ = _loc5_.split(",");
            _loc9_ = String(_loc8_[0]).split("_");
            _loc4_.check = [];
            if(_loc9_[0] == "lt")
            {
               _loc4_.check[0] = -1;
            }
            else if(_loc9_[0] == "eq")
            {
               _loc4_.check[0] = 0;
            }
            else
            {
               if(_loc9_[0] != "gt")
               {
                  throw new Error("BUFF中check的填写有错误");
               }
               _loc4_.check[0] = 1;
            }
            if(_loc9_[1] == "hp")
            {
               _loc4_.check[2] = common_define.MAX_HP;
            }
            else if(_loc9_[1] == "mp")
            {
               _loc4_.check[2] = common_define.MAX_MP;
            }
            _loc4_.check[1] = common_define[_loc8_[1]];
            _loc4_.check[3] = Number(_loc8_[2]);
         }
         else
         {
            _loc4_.check = null;
         }
         var _loc6_:Array = StringUtil.extractStringToIntArray(String(_loc3_.groupId));
         if(_loc6_.length == 0 || _loc6_[0] == 0)
         {
            _loc4_.groupArr = [_loc4_.id];
            _loc4_.group = _loc4_.id;
         }
         else
         {
            _loc4_.groupArr = _loc6_;
            _loc4_.group = _loc6_[0];
         }
         this.m_buffArr[param1] = _loc4_;
         var _loc7_:Array = String(_loc3_.CEvent).split(/;/);
         if(_loc7_ != null && _loc7_.length > 0)
         {
            _loc10_ = 0;
            while(_loc10_ < _loc7_.length)
            {
               _loc11_ = _loc7_[_loc10_].split(/,/);
               switch(int(_loc11_[0]))
               {
                  case 1:
                     _loc12_ = [];
                     _loc13_ = 1;
                     while(_loc13_ < _loc11_.length)
                     {
                        _loc12_.push(int(_loc11_[_loc13_]));
                        _loc13_++;
                     }
                     _loc4_.buff27Color = _loc12_;
               }
               _loc10_++;
            }
         }
         return _loc4_.clone();
      }
      
      private function parseToValues(param1:String, param2:int) : Array
      {
         if(!param1 || param1.length == 0)
         {
            return [];
         }
         switch(param2)
         {
            case constCFG.BUFF_PROPERTY_NOW:
            case constCFG.BUFF_SWITCH_KEYCODE:
            case constCFG.BUFF_COMMON_TEST:
            case constCFG.BUFF_SKILL_LESSCOST:
               return this.parseBuffAttr(param1);
            case constCFG.BUFF_SKILL_LESSCOST_2:
               return this.parseBuffAttr(param1);
            case constCFG.BUFF_LOCK_HP:
               return this.parseLockHPBuff(param1);
            case constCFG.BUFF_CHANGE_ACT:
               return StringUtil.extractStringToArrayArr(param1);
            default:
               return this.parseToIntArray(param1);
         }
      }
      
      private function parseLockHPBuff(param1:String) : Array
      {
         if(param1.indexOf(",") == -1)
         {
            return [param1];
         }
         return StringUtil.extractStringToArray(param1,",");
      }
      
      private function parseBuffAttr(param1:String) : Array
      {
         if(param1.indexOf(";") == -1)
         {
            return [param1];
         }
         return StringUtil.extractStringToArray(param1,";");
      }
      
      private function parseToIntArray(param1:String) : Array
      {
         var _loc4_:int = 0;
         var _loc2_:Array = [];
         var _loc3_:Array = param1.split(",");
         while(_loc4_ < _loc3_.length)
         {
            _loc2_.push(Number(_loc3_[_loc4_]) || 0);
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function setAllSkillInCoolDown(param1:int = 5000) : void
      {
         var _loc2_:SkillData = null;
         for each(_loc2_ in GameData.g_skillList.getValues())
         {
            if(_loc2_.boxid != 1)
            {
               if(_loc2_.coolTime < param1)
               {
                  _loc2_.coolTime = param1;
               }
            }
         }
      }
      
      private function initAwakeSkillMovie() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Object = null;
         this.m_awakeSkillMovieDic = new Dictionary();
         this.m_objAwakeSkillMovie = Global.g_ResourcesManager.getResXMLObject("propAwakeSkillMovie");
         for each(_loc2_ in this.m_objAwakeSkillMovie)
         {
            if(Boolean(_loc2_) && !(_loc2_ is String))
            {
               _loc1_ = int(_loc2_.SkillId);
               this.m_awakeSkillMovieDic[_loc1_] = _loc2_;
            }
         }
      }
      
      public function getAwakeSkillObjBySkillId(param1:int) : Object
      {
         return this.m_awakeSkillMovieDic[param1];
      }
      
      private function parseObjToSkillData(param1:Object) : SkillData
      {
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:Array = null;
         var _loc12_:SkillData = null;
         var _loc13_:Array = null;
         var _loc14_:int = 0;
         var _loc2_:SkillData = new SkillData();
         _loc2_.id = int(param1.id);
         _loc2_.checkKey = String(param1.checkKey);
         _loc2_.checkAnswer = String(param1.checkAnswer);
         _loc2_.name = String(param1.name);
         _loc2_.icon = String(param1.icon);
         _loc2_.myIcon = _loc2_.icon;
         _loc2_.level = int(param1.level);
         if(_loc2_.level > 5)
         {
            _loc2_.quality = 4;
         }
         _loc2_.type = int(String(param1.type).split(/,/)[0]);
         _loc2_.cool = int(param1.cool) + 50;
         _loc2_.consumeMP = int(param1.consumeMP);
         _loc2_.visible = String(param1.visible) == "1";
         _loc2_.group = int(param1.boxid);
         _loc2_.boxid = int(param1.boxid);
         _loc2_.autoCast = int(param1.autoCast);
         _loc2_.completeAction = int(param1.completeAction);
         _loc2_.prevSkill = this.ToNumberArray(param1.prevSkill);
         _loc2_.prevAction = this.ToNumberArray(param1.prevAction);
         _loc2_.forbidenAction = this.ToNumberArray(param1.ForbidenAction);
         _loc2_.nextSkill = this.ToNumberArray(param1.nextSkill);
         _loc2_.stiffKeyCode = this.ToNumberArray(param1.StiffKeyCode);
         _loc2_.buffSkill = int(param1.buffSkill);
         _loc2_.frontKeyCode = this.ToFrontKeyCodeTable(param1.FrontKeyCode);
         _loc2_.onKeyCode = this.ToNumberArray(param1.OnKeyCode);
         _loc2_.groupSkill = int(param1.groupSkill);
         _loc2_.comboPrevSkill = this.ToNumberArray(param1.ComboPrevSkill);
         _loc2_.lockTime = this.ToNumberArray(param1.ComboLockTime);
         _loc2_.beforeCombo = this.ToNumberArray(param1.IsBeforeCombo);
         _loc2_.keyStopCombo = this.ToNumberArray(param1.KeyStopCombo);
         _loc2_.comboShowEffect = this.ToNumberArray(param1.ComboShowEffect);
         _loc2_.repeatAction = this.ToNumberArray(param1.repeatAction);
         _loc2_.completeAutoSkill = int(param1.completeAutoSkill);
         _loc2_.buffCheck = this.ToNumberArray(param1.BuffCheck);
         _loc2_.flyItemCheck = this.ToNumberArray(param1.FlyItemCheck);
         _loc2_.extraConsume = this.ToNumberArray(param1.ExtraConsume);
         _loc2_.buffStateUse = this.ToNumberArray(param1.BuffStateUse);
         _loc2_.clearTargetBuff = this.ToNumberArray(param1.ClearTargetBuff);
         _loc2_.buffStopMove = this.ToNumberArray(param1.BuffStopMove);
         _loc2_.orFirstSkillId = int(param1.FirstSkillId);
         var _loc3_:Array = String(param1.NextSkillCtrl).split(/;/);
         if(_loc3_ != null && _loc3_.length > 0)
         {
            _loc2_.nextSkillCtrl = [];
            _loc2_.curSkillCtrlAct = [];
            _loc2_.nextSkillCtrlShoot = [];
            _loc2_.nextSkillCtrlBuff = [];
            _loc2_.nextSkillCtrlBuffSelf = [];
            _loc10_ = 0;
            while(_loc10_ < _loc3_.length)
            {
               if(_loc10_ == 0)
               {
                  _loc11_ = _loc3_[_loc10_].split(/,/);
                  _loc2_.nextSkillCtrlTime = int(_loc11_[1]);
                  _loc2_.nextSkillCtrlType = int(_loc11_[0]);
               }
               else if(_loc2_.nextSkillCtrlType == 1)
               {
                  if(_loc10_ == _loc3_.length - 1)
                  {
                     _loc2_.nextSkillCtrl.push(this.ToNumberArray(_loc3_[_loc10_]));
                  }
                  else
                  {
                     _loc2_.curSkillCtrlAct.push(this.ToNumberArray(_loc3_[_loc10_]));
                  }
               }
               else if(_loc2_.nextSkillCtrlType == 2)
               {
                  _loc2_.nextSkillCtrl.push(this.ToNumberArray(_loc3_[_loc10_]));
               }
               else if(_loc2_.nextSkillCtrlType == 3)
               {
                  if(_loc10_ == 1)
                  {
                     _loc2_.nextSkillCtrl.push(this.ToNumberArray(_loc3_[_loc10_]));
                  }
                  else
                  {
                     _loc2_.nextSkillCtrlShoot.push(this.ToNumberArray(_loc3_[_loc10_]));
                  }
               }
               else if(_loc2_.nextSkillCtrlType == 4)
               {
                  if(_loc10_ == 1)
                  {
                     _loc2_.nextSkillCtrl.push(this.ToNumberArray(_loc3_[_loc10_]));
                  }
                  else
                  {
                     _loc2_.nextSkillCtrlBuff.push(this.ToNumberArray(_loc3_[_loc10_]));
                  }
               }
               else if(_loc2_.nextSkillCtrlType == 5)
               {
                  if(_loc10_ == 1)
                  {
                     _loc2_.nextSkillCtrl.push(this.ToNumberArray(_loc3_[_loc10_]));
                  }
                  else
                  {
                     _loc2_.nextSkillCtrlBuffSelf.push(this.ToNumberArray(_loc3_[_loc10_]));
                  }
               }
               _loc10_++;
            }
         }
         if(Boolean(_loc2_.comboPrevSkill) && _loc2_.comboPrevSkill.length > 0)
         {
            _loc12_ = GameData.g_skillAll.getSkill(_loc2_.comboPrevSkill[0]);
            if(Boolean(_loc12_))
            {
               _loc12_.nextComboSkill = [_loc2_.id,_loc2_.comboPrevSkill[1]];
            }
         }
         if(Boolean(param1.BuffChangeSkill))
         {
            _loc2_.buffChangeSkill = this.ToNumberArray(param1.BuffChangeSkill);
         }
         var _loc4_:Array = this.ToNumberArray(param1.quiver);
         _loc2_.quiverID = int(_loc4_[0]);
         _loc2_.quiverTime = int(_loc4_[1]);
         _loc2_.attackActions = this.ToNumberArray(param1.attackActions);
         if(_loc2_.attackActions[0] == -1)
         {
            _loc2_.isShowAct = false;
         }
         _loc2_.attackMoveLens = this.ToNumberTable(param1.attackMoveLens);
         _loc2_.attackMoveTimes = this.ToNumberTable(param1.attackMoveTime);
         _loc2_.attackMoveTypes = this.ToNumberTable(param1.attackMoveType);
         _loc2_.attackMoveDown = int(param1.attackMoveDown);
         _loc2_.hurtAction = int(param1.hurtAction);
         _loc2_.hurtActionTime = int(param1.hurtActionTime);
         _loc2_.hurtEffect = int(param1.hurtEffect);
         _loc2_.hurtMoveLens = this.ToNumberArray(param1.hurtMoveLen);
         _loc2_.hurtMoveTimes = this.ToNumberArray(param1.hurtMoveTime);
         _loc2_.hitDelay = int(param1.hitDelay);
         _loc2_.hitStop = int(param1.hitStop);
         _loc2_.damageDelay = this.ToNumberArray(param1.damageDelay);
         _loc2_.hitTestMethod = int(param1.hitTestMode);
         _loc2_.switchPositionBuffId = this.ToNumberArray(param1.SwitchPosition);
         var _loc5_:Array = this.ToNumberArray(param1.hitTestOffset);
         _loc2_.x = _loc5_[0];
         _loc2_.y = _loc5_[1];
         _loc2_.z = _loc5_[2];
         var _loc6_:Array = this.ToNumberArray(param1.hitTestRange);
         _loc2_.rangeX = _loc6_[0];
         _loc2_.rangeY = _loc6_[1];
         _loc2_.rangeZ = _loc6_[2];
         _loc2_.rangeR = _loc6_[3];
         _loc2_.isEffectByGravity = int(param1.isEffectByGravity);
         _loc2_.skillEndSpeedX = Number(param1.skillEndSpeedX);
         _loc2_.prepareTime = int(param1.prepareActionsTime);
         _loc2_.prepareAction = int(param1.prepareActions);
         _loc2_.releaseTime = int(param1.releaseTime);
         _loc2_.releaseAction = int(param1.releaseActions);
         _loc2_.isReleaseWhenHurt = int(param1.isReleaseWhenHurt);
         _loc2_.actSound = String(param1.actSound);
         _loc2_.prevEffect = int(param1.prevEffect);
         _loc2_.targetType = this.getTargetType(param1.targetType);
         _loc2_.attackType = int(param1.attackType);
         _loc2_.skillItemid = this.ToNumberArray(param1.skillItemid);
         _loc2_.consumeType = int(param1.consumeType);
         _loc2_.spawnMonsters = this.ToNumberArray(param1.spawnMonsters);
         _loc2_.coolType = int(param1.coolType);
         _loc2_.hasBuffId = int(param1.hasBuffId);
         _loc2_.releaseHeight = this.ToNumberArray(param1.ReleaseHeight);
         var _loc7_:Array = String(param1.ClientEvent).split(/;/);
         if(_loc7_ != null && _loc7_.length > 0)
         {
            _loc10_ = 0;
            while(_loc10_ < _loc7_.length)
            {
               _loc13_ = _loc7_[_loc10_].split(/,/);
               switch(int(_loc13_[0]))
               {
                  case 1:
                     _loc2_.markToMSStiff = int(_loc13_[1]);
                     break;
                  case 2:
                     _loc2_.attackSyncPos = true;
                     break;
                  case 3:
                     _loc2_.cdAddBuff = [int(_loc13_[1])];
                     break;
                  case 4:
                     _loc2_.hitDelaySupper = true;
                     break;
                  case 5:
                     _loc2_.accumulateSkillAuto = true;
                     break;
                  case 6:
                     _loc11_ = [];
                     _loc14_ = 1;
                     while(_loc14_ < _loc13_.length)
                     {
                        _loc11_.push([int(_loc13_[_loc14_]),int(_loc13_[_loc14_ + 1])]);
                        _loc14_ += 2;
                     }
                     _loc2_.skinHurtEffectSkill = _loc11_;
                     break;
                  case 7:
                     _loc2_.buffCheckCd = true;
               }
               _loc10_++;
            }
         }
         var _loc8_:Array = this.ToNumberArray(param1.specialEffect);
         for each(_loc9_ in _loc8_)
         {
            switch(_loc9_)
            {
               case 1:
                  _loc2_.canUseInGround = true;
                  break;
               case 2:
                  _loc2_.canHitGround = true;
                  break;
               case 3:
                  _loc2_.onlyUseInNormal = true;
                  break;
               case 4:
                  _loc2_.onlyUseInShapeChanged = true;
                  break;
               case 5:
                  _loc2_.isCommonCoolDown = true;
                  break;
               case 6:
                  _loc2_.addHurtTime = 0;
                  break;
               case 7:
                  _loc2_.castByKey = false;
                  break;
               case 8:
                  _loc2_.hasFollowFlyItem = true;
                  break;
               case 9:
                  _loc2_.cooldownUseNext = true;
                  break;
               case 10:
                  _loc2_.limitByMonster = true;
                  break;
               case 11:
                  _loc2_.addHurtTime = _loc2_.hurtActionTime;
                  break;
               case 12:
                  _loc2_.isMoveTween = true;
                  break;
               case 13:
                  _loc2_.isKeepDelayBuff = true;
                  break;
               case 14:
                  _loc2_.canNotReduceCd = true;
                  break;
               case 15:
                  _loc2_.shootPostion = true;
            }
         }
         _loc2_.maxLevel = int(param1.maxLevel);
         return _loc2_;
      }
      
      private function parseObjToSkillLearnData(param1:Object) : SkillLearnData
      {
         var _loc2_:SkillData = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:SkillLearnData = new SkillLearnData();
         _loc3_.id = int(param1.id);
         _loc3_.name = String(param1.name);
         _loc3_.careerID = int(param1.careerID);
         _loc3_.skillLevel = int(param1.skillLevel);
         _loc3_.skills = this.ToNumberArray(param1.skills);
         _loc3_.extraSkills = this.ToNumberArray(param1.extraSkills);
         _loc3_.levelLimit = int(param1.levelLimit);
         _loc3_.needExp = this.ToNumberArray(param1.needExp);
         _loc3_.price = int(param1.price);
         _loc3_.currSkillDesc = String(param1.currSkillDesc);
         _loc3_.skillDesc = String(param1.skillDesc);
         _loc3_.canLevelUp = _loc3_.needExp[0] != 3;
         while(_loc4_ < _loc3_.skills.length)
         {
            _loc5_ = int(_loc3_.skills[_loc4_++]);
            _loc2_ = GameData.g_skillAll.getSkill(_loc5_);
            if(_loc2_)
            {
               if(_loc5_ == _loc3_.id)
               {
                  _loc2_.learnItem = _loc3_;
               }
               if(!_loc2_.learnItem)
               {
                  _loc2_.learnItem = _loc3_;
               }
            }
         }
         _loc4_ = 0;
         if(Boolean(_loc3_.extraSkills) && _loc3_.extraSkills.length > 0)
         {
            while(_loc4_ < _loc3_.extraSkills.length)
            {
               _loc5_ = int(_loc3_.extraSkills[_loc4_++]);
               _loc2_ = GameData.g_skillAll.getSkill(_loc5_);
               if(_loc2_)
               {
                  if(_loc5_ == _loc3_.id)
                  {
                     _loc2_.learnItem = _loc3_;
                  }
                  if(!_loc2_.learnItem)
                  {
                     _loc2_.learnItem = _loc3_;
                  }
               }
            }
         }
         return _loc3_;
      }
   }
}

