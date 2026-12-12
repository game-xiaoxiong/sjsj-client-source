package control.buff.container
{
   import control.TweenControl;
   import control.buff.BuffControl;
   import control.buff.BuffDirection;
   import control.buff.IBuff;
   import control.buff.IBuffContainer;
   import control.buff.IBuffHide;
   import control.buff.IBuffSkillLessCost;
   import control.buff.IClientBuff;
   import control.buff.server.BuffChangeHPMPConstant;
   import control.buff.server.BuffLockHPMP;
   import control.player.RoleControl;
   import data.BuffData;
   import data.GameData;
   import data.HurtData;
   import data.IroleData;
   import data.RoleData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import debug.DebugTime;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import ui.profile.RoleInfoManager;
   
   public class BuffContainer extends EventDispatcher implements IBuffContainer, IBuffHide
   {
      
      private var m_buffs:Dictionary;
      
      private var m_roleData:IroleData;
      
      private var m_addTimeIndex:int = 0;
      
      private var m_currentLockHPAdd:Point = new Point(1,0);
      
      private var m_currentLockHPMinus:Point = new Point(1,0);
      
      private var m_currentLockMPAdd:Point = new Point(1,0);
      
      private var m_currentLockMPMinus:Point = new Point(1,0);
      
      private var m_hurtEffectAct:int;
      
      public function BuffContainer(param1:IroleData)
      {
         super();
         m_roleData = param1;
         m_buffs = new Dictionary(true);
      }
      
      public function resetRoleData(param1:IroleData) : void
      {
         m_roleData = param1;
      }
      
      public function addBuff(param1:IBuff) : void
      {
         var _loc2_:IBuff = null;
         trace("增加buff:",param1.id);
         m_addTimeIndex = m_addTimeIndex + 1;
         var _loc4_:Array = param1.clearBuffArr;
         if(_loc4_)
         {
            for each(var _loc3_:Object in _loc4_)
            {
               _loc2_ = m_buffs[_loc3_];
               if(_loc2_)
               {
                  _loc2_.disperse();
                  removeBuff(_loc2_.id);
               }
            }
         }
         m_buffs[param1.id] = param1;
         param1.resetBuffEffects();
         param1.addTimeIndex = m_addTimeIndex;
         param1.addEventListener("complete",onBuffComplete);
         RoleInfoManager.updateRole(m_roleData as RoleData);
         if(param1 is BuffLockHPMP)
         {
            this.recheckLockHP();
         }
         if(param1.hurtEffectAct > 0)
         {
            this.checkHurtEffect();
         }
      }
      
      private function onBuffComplete(param1:Event) : void
      {
         var _loc2_:IBuff = null;
         _loc2_ = param1.target as IBuff;
         removeBuff(_loc2_.id);
      }
      
      public function removeBuff(param1:Object, param2:Array = null) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:IBuff = m_buffs[param1];
         if(_loc5_)
         {
            _loc3_ = int(_loc5_.hurtEffectAct);
            _loc5_.removeEventListener("complete",onBuffComplete);
            if(param2 && param2.length > 0)
            {
               if(_loc5_ is BuffChangeHPMPConstant)
               {
                  (_loc5_ as BuffChangeHPMPConstant).checkLeftTimes(param2[0]);
               }
            }
            if(_loc5_ is IClientBuff)
            {
               delete m_buffs[param1];
               _loc5_.destroy();
            }
            else
            {
               _loc4_ = int(_loc5_.data.effectRoleID);
               delete m_buffs[param1];
               _loc5_.destroy();
               RoleInfoManager.updateRole(m_roleData as RoleData);
            }
            if(_loc5_ is BuffLockHPMP)
            {
               this.recheckLockHP();
            }
            if(_loc3_ > 0)
            {
               this.checkHurtEffect();
            }
         }
      }
      
      public function disperseBuff(param1:Object) : void
      {
         var _loc3_:IBuff = null;
         var _loc2_:int = 0;
         _loc3_ = this.m_buffs[param1];
         if(_loc3_)
         {
            _loc2_ = int(_loc3_.data.effectRoleID);
            _loc3_.disperse();
            _loc3_.destroy();
            delete this.m_buffs[param1];
            RoleControl.getInstance().updateMeUI(_loc2_);
         }
      }
      
      public function get id() : Object
      {
         return 0;
      }
      
      public function get clearBuffArr() : Array
      {
         return null;
      }
      
      public function checkExitChangeJumpToSkillBuff() : Array
      {
         var _loc2_:IBuff = null;
         var _loc1_:BuffData = null;
         for each(_loc2_ in m_buffs)
         {
            _loc1_ = _loc2_.data;
            if(_loc1_.changeJumpToSkill && _loc1_.changeJumpToSkill.length > 0)
            {
               return _loc1_.changeJumpToSkill;
            }
         }
         return [];
      }
      
      public function onCastSkill(param1:int) : void
      {
         var _loc2_:IBuff = null;
         for each(_loc2_ in m_buffs)
         {
            _loc2_.onCastSkill(param1);
         }
      }
      
      public function blockHurtAct(param1:HurtData) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:IBuff = null;
         if(m_roleData.HP <= 0)
         {
            return false;
         }
         for each(_loc3_ in m_buffs)
         {
            if(_loc3_.blockHurtAct(param1))
            {
               _loc2_ = true;
            }
         }
         return _loc2_;
      }
      
      public function blockCastSkill(param1:int) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:IBuff = null;
         for each(_loc3_ in m_buffs)
         {
            if(_loc3_.blockCastSkill(param1))
            {
               _loc2_ = true;
            }
         }
         return _loc2_;
      }
      
      public function blockAction(param1:int) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:IBuff = null;
         for each(_loc3_ in this.m_buffs)
         {
            if(_loc3_.blockAction(param1))
            {
               _loc2_ = true;
            }
         }
         return _loc2_;
      }
      
      public function empFmpChange() : Array
      {
         for each(_buff in this.m_buffs)
         {
            if(_buff.data && _buff.data.type == 61)
            {
               return _buff.data.values;
            }
         }
         return [0,0];
      }
      
      public function blockKeyMove(param1:int) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:IBuff = null;
         for each(_loc3_ in m_buffs)
         {
            if(_loc3_.blockKeyMove(param1))
            {
               _loc2_ = true;
            }
         }
         return _loc2_;
      }
      
      public function blockJump() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:IBuff = null;
         for each(_loc2_ in m_buffs)
         {
            if(_loc2_.blockJump())
            {
               _loc1_ = true;
            }
         }
         return _loc1_;
      }
      
      public function blockKeyDown(param1:int) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:IBuff = null;
         for each(_loc3_ in m_buffs)
         {
            if(_loc3_.blockKeyDown(param1))
            {
               _loc2_ = true;
            }
         }
         return _loc2_;
      }
      
      public function blockKeyUp(param1:int) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:IBuff = null;
         for each(_loc3_ in m_buffs)
         {
            if(_loc3_.blockKeyUp(param1))
            {
               _loc2_ = true;
            }
         }
         return _loc2_;
      }
      
      public function blockClickAutoWalk() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:IBuff = null;
         for each(_loc2_ in m_buffs)
         {
            if(_loc2_.blockClickAutoWalk())
            {
               _loc1_ = true;
            }
         }
         return _loc1_;
      }
      
      public function damageDelay() : Boolean
      {
         var _loc1_:IBuff = null;
         for each(_loc1_ in m_buffs)
         {
            if(_loc1_.damageDelay())
            {
               return true;
            }
         }
         return false;
      }
      
      public function pauseSkill() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc1_:IBuff = null;
         for each(_loc1_ in m_buffs)
         {
            if(_loc1_.pauseSkill())
            {
               _loc2_ = true;
            }
         }
         return _loc2_;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function disperse() : void
      {
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:IBuff = null;
         var _loc3_:int = 0;
         for each(_loc2_ in m_buffs)
         {
            DebugTime.getInstance().startTest("m_singleBuff");
            _loc2_.refresh(param1);
            _loc3_ = int(DebugTime.getInstance().showTime("m_singleBuff",true,5));
            if(_loc3_ > 5)
            {
               trace("超时的buff:",_loc2_);
            }
         }
      }
      
      private function checkRole() : void
      {
         if(m_roleData.HP == 0)
         {
            BuffControl.getInstance().removeRoleBuffContainer(m_roleData);
         }
      }
      
      public function get data() : BuffData
      {
         return null;
      }
      
      public function getAllBuff() : Dictionary
      {
         return m_buffs;
      }
      
      public function getBuffById(param1:uint) : IBuff
      {
         return m_buffs[param1];
      }
      
      public function getBuffByType(param1:int) : Array
      {
         var _loc3_:IBuff = null;
         var _loc2_:Array = [];
         for each(_loc3_ in m_buffs)
         {
            if(_loc3_ && _loc3_.data && _loc3_.data.type == param1)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      public function clear() : void
      {
         var _loc1_:IBuff = null;
         for each(_loc1_ in m_buffs)
         {
            _loc1_.removeEventListener("complete",onBuffComplete);
            _loc1_.destroy();
         }
         m_buffs = new Dictionary();
         RoleControl.getInstance().updateOtherPlayerFace(m_roleData.id,0);
         this.recheckLockHP();
      }
      
      public function destroy() : void
      {
         clear();
         m_buffs = null;
         m_roleData = null;
         TweenControl.getInstance().removeTween(this);
      }
      
      public function resetBuffEffects() : void
      {
         var _loc3_:IBuff = null;
         var _loc1_:Array = reorderBuffs();
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_ = _loc1_[_loc2_];
            if(!(_loc3_ is IClientBuff))
            {
               _loc3_.resetBuffEffects();
            }
            _loc2_++;
         }
      }
      
      public function clearBuffWhenSwitchMap() : void
      {
         var _loc3_:IBuff = null;
         var _loc2_:Array = reorderBuffs();
         var _loc1_:int = _loc2_.length - 1;
         while(_loc1_ > 0)
         {
            _loc3_ = _loc2_[_loc1_];
            if(_loc3_.data.scope == 1)
            {
               removeBuff(_loc3_.id);
            }
            _loc1_--;
         }
      }
      
      private function reorderBuffs() : Array
      {
         var _loc2_:IBuff = null;
         var _loc1_:Array = [];
         for each(_loc2_ in m_buffs)
         {
            _loc1_.push(_loc2_);
         }
         _loc1_.sortOn("addTimeIndex",16,1);
         return _loc1_;
      }
      
      override public function toString() : String
      {
         var _loc2_:IBuff = null;
         var _loc1_:String = "";
         for each(_loc2_ in m_buffs)
         {
            if(_loc2_.id)
            {
               _loc1_ = _loc1_ + ":::::::" + _loc2_.id.toString();
            }
            if(_loc2_.data)
            {
               _loc1_ = _loc1_ + " ---type: " + _loc2_.data.type;
            }
         }
         return _loc1_;
      }
      
      public function blockDir() : BuffDirection
      {
         var _loc2_:int = 0;
         var _loc1_:IBuff = null;
         for each(_loc1_ in m_buffs)
         {
            if(_loc1_.blockDir())
            {
               return _loc1_.blockDir();
            }
         }
         return null;
      }
      
      public function get addTimeIndex() : int
      {
         return -1;
      }
      
      public function set addTimeIndex(param1:int) : void
      {
      }
      
      public function resetBuffAlpha() : Number
      {
         var _loc3_:Number = NaN;
         var _loc1_:Number = 1;
         for each(var _loc2_:IBuff in m_buffs)
         {
            _loc3_ = Number(_loc2_.resetBuffAlpha());
            if(_loc3_ < _loc1_)
            {
               _loc1_ = _loc3_;
            }
         }
         return _loc1_;
      }
      
      public function resetBuffScale() : Point
      {
         var _loc1_:Point = null;
         var _loc3_:Point = new Point(1,1);
         for each(var _loc2_:IBuff in m_buffs)
         {
            _loc1_ = _loc2_.resetBuffScale();
            if(_loc1_)
            {
               _loc3_.x = _loc1_.x;
               _loc3_.y = _loc1_.y;
            }
         }
         return _loc3_;
      }
      
      public function resetBuffFilter() : void
      {
      }
      
      public function lockHPAdd() : Point
      {
         return this.m_currentLockHPAdd;
      }
      
      public function lockHPMinus() : Point
      {
         return this.m_currentLockHPMinus;
      }
      
      public function lockMPAdd() : Point
      {
         return this.m_currentLockMPAdd;
      }
      
      public function lockMPMinus() : Point
      {
         return this.m_currentLockMPMinus;
      }
      
      public function recheckLockHP() : void
      {
         var _loc2_:Point = new Point(1,0);
         var _loc4_:Point = new Point(1,0);
         var _loc1_:Point = new Point(1,0);
         var _loc3_:Point = new Point(1,0);
         for each(var _loc5_:IBuff in m_buffs)
         {
            if(_loc5_ is BuffLockHPMP)
            {
               if(_loc2_.x > _loc5_.lockHPAdd().x)
               {
                  _loc2_.x = _loc5_.lockHPAdd().x;
               }
               if(_loc2_.y < _loc5_.lockHPAdd().y)
               {
                  _loc2_.y = _loc5_.lockHPAdd().y;
               }
               if(_loc4_.x > _loc5_.lockHPMinus().x)
               {
                  _loc4_.x = _loc5_.lockHPMinus().x;
               }
               if(_loc4_.y < _loc5_.lockHPMinus().y)
               {
                  _loc4_.y = _loc5_.lockHPMinus().y;
               }
               if(_loc1_.x > _loc5_.lockMPAdd().x)
               {
                  _loc1_.x = _loc5_.lockMPAdd().x;
               }
               if(_loc1_.y < _loc5_.lockMPAdd().y)
               {
                  _loc1_.y = _loc5_.lockMPAdd().y;
               }
               if(_loc3_.x > _loc5_.lockMPMinus().x)
               {
                  _loc3_.x = _loc5_.lockMPMinus().x;
               }
               if(_loc3_.y < _loc5_.lockMPMinus().y)
               {
                  _loc3_.y = _loc5_.lockMPMinus().y;
               }
            }
         }
         this.m_currentLockHPAdd = _loc2_;
         this.m_currentLockHPMinus = _loc4_;
         this.m_currentLockMPAdd = _loc1_;
         this.m_currentLockMPMinus = _loc3_;
      }
      
      public function get hurtEffectAct() : int
      {
         return m_hurtEffectAct;
      }
      
      public function checkHurtEffect() : void
      {
         m_hurtEffectAct = 0;
         for each(var _loc1_:IBuff in m_buffs)
         {
            if(_loc1_.hurtEffectAct > 0)
            {
               m_hurtEffectAct = _loc1_.hurtEffectAct;
               return;
            }
         }
      }
      
      public function get skillLessCost() : Array
      {
         var _loc3_:SoulSlotXmlData = null;
         var _loc1_:IBuffSkillLessCost = null;
         var _loc6_:Array = [];
         var _loc4_:int = int(GameData.me.soulID);
         var _loc2_:Boolean = false;
         if(_loc4_ != 0)
         {
            _loc3_ = SoulModel.getInstance().getAttrKeyBox().getValue(_loc4_);
            _loc2_ = _loc3_.mpMode == 1 || _loc3_.mpMode == 2;
         }
         for each(var _loc5_ in m_buffs)
         {
            if(_loc5_ is IBuffSkillLessCost)
            {
               _loc1_ = _loc5_ as IBuffSkillLessCost;
               if(_loc1_.skillLessCost && _loc1_.skillLessCost.length > 0)
               {
                  i = 0;
                  while(i < 4)
                  {
                     if(_loc1_.skillLessCost[i] != null)
                     {
                        _loc6_[i] = _loc1_.skillLessCost[i];
                     }
                     i = Number(i) + 1;
                  }
               }
            }
         }
         if(_loc2_)
         {
            _loc6_[0] = null;
            _loc6_[10] = 1;
         }
         if(_loc6_[1] != null)
         {
            _loc6_[1] *= (100 - GameData.g_SkillCd) / 100;
         }
         else if(GameData.g_SkillCd > 0)
         {
            _loc6_[1] = 1 * ((100 - GameData.g_SkillCd) / 100);
         }
         return _loc6_;
      }
      
      public function get isHide() : Boolean
      {
         var _loc2_:IBuffHide = null;
         for each(var _loc1_ in m_buffs)
         {
            if(_loc1_ is IBuffHide)
            {
               _loc2_ = _loc1_ as IBuffHide;
               if(_loc2_.isHide)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function get hasHideBuff() : Boolean
      {
         var _loc2_:IBuffHide = null;
         for each(var _loc1_ in m_buffs)
         {
            if(_loc1_ is IBuffHide)
            {
               _loc2_ = _loc1_ as IBuffHide;
               if(_loc2_.hasHideBuff)
               {
                  return true;
               }
            }
         }
         return false;
      }
   }
}

