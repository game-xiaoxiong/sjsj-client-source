package func.orbment.skill
{
   import cfg.Global;
   
   public class OrbmentSkillConfig
   {
      
      private static var g_instance:OrbmentSkillConfig;
      
      private var m_skillArr:Array;
      
      private var m_skillGroup:Array;
      
      private var m_skillViewArr:Array;
      
      public function OrbmentSkillConfig()
      {
         super();
         initSkill();
      }
      
      public static function getInstance() : OrbmentSkillConfig
      {
         if(g_instance == null)
         {
            g_instance = new OrbmentSkillConfig();
         }
         return g_instance;
      }
      
      private function initSkill() : void
      {
         var _loc3_:Object = null;
         var _loc1_:OneOrbmentSkill = null;
         var _loc4_:int = 0;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propOrbmentSkill");
         this.m_skillArr = [];
         this.m_skillGroup = [];
         m_skillViewArr = [];
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc1_ = new OneOrbmentSkill(_loc3_);
               this.m_skillArr[_loc1_.id] = _loc1_;
               if(_loc1_.id > 100000000)
               {
                  trace("技能ID是额外技能");
               }
               else
               {
                  _loc4_ = _loc1_.id / 100;
                  if(m_skillGroup[_loc4_])
                  {
                     m_skillGroup[_loc4_][int(_loc1_.id % 100)] = _loc1_;
                  }
                  else
                  {
                     m_skillGroup[_loc4_] = [];
                     m_skillGroup[_loc4_][int(_loc1_.id % 100)] = _loc1_;
                  }
                  if(int(_loc1_.id % 100) == 1)
                  {
                     this.m_skillViewArr.push(_loc1_);
                  }
               }
            }
         }
      }
      
      public function checkIsOrbmentSkill(param1:int) : Boolean
      {
         if(!m_skillArr)
         {
            this.initSkill();
         }
         if(m_skillArr[param1])
         {
            return true;
         }
         if(Math.floor(param1 / 100) == 2720010 || Math.floor(param1 / 100) == 2660010)
         {
            return true;
         }
         if(m_skillArr[Math.floor(param1 / 10)])
         {
            return true;
         }
         return false;
      }
      
      public function canShowSkill(param1:Array) : Array
      {
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:OneOrbmentSkill = null;
         if(!this.m_skillGroup)
         {
            this.initSkill();
         }
         var _loc2_:Array = [];
         for each(_loc5_ in m_skillGroup)
         {
            _loc4_ = int(_loc5_.length);
            while(_loc4_ > 0)
            {
               if(_loc5_[_loc4_])
               {
                  _loc3_ = _loc5_[_loc4_] as OneOrbmentSkill;
                  if(_loc3_.checkCanLearn(param1))
                  {
                     _loc2_.push(_loc3_);
                     break;
                  }
               }
               _loc4_--;
            }
         }
         return _loc2_;
      }
      
      public function canLearnSkill(param1:Array) : Array
      {
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:OneOrbmentSkill = null;
         if(!this.m_skillGroup)
         {
            this.initSkill();
         }
         var _loc2_:Array = [];
         for each(_loc5_ in m_skillGroup)
         {
            _loc4_ = int(_loc5_.length);
            while(_loc4_ > 0)
            {
               _loc3_ = null;
               if(_loc5_[_loc4_])
               {
                  _loc3_ = _loc5_[_loc4_] as OneOrbmentSkill;
                  if(_loc3_.checkCanLearn(param1))
                  {
                     _loc2_.push(_loc3_);
                     break;
                  }
               }
               if(_loc4_ == 1 && _loc3_)
               {
                  _loc2_.push(_loc3_);
               }
               _loc4_--;
            }
         }
         _loc2_.sort(compare);
         return _loc2_;
      }
      
      private function compare(param1:OneOrbmentSkill, param2:OneOrbmentSkill) : int
      {
         if(param1.canLearn && !param2.canLearn)
         {
            return -1;
         }
         if(!param1.canLearn && param2.canLearn)
         {
            return 1;
         }
         return param1.id - param2.id;
      }
      
      public function checkBestSkill(param1:Array, param2:Array, param3:int, param4:int = 0) : Array
      {
         var _loc10_:Array = null;
         var _loc9_:int = 0;
         var _loc6_:OneOrbmentSkill = null;
         var _loc12_:int = 0;
         var _loc5_:Boolean = false;
         var _loc11_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         if(!this.m_skillGroup)
         {
            this.initSkill();
         }
         loop3:
         while(true)
         {
            if(param3 > 100000000)
            {
               trace("技能ID是额外技能");
               break;
            }
            _loc11_ = param3 / 100;
            _loc10_ = m_skillGroup[_loc11_];
            if(_loc10_)
            {
               _loc9_ = int(_loc10_.length);
               while(true)
               {
                  if(_loc9_ <= 0)
                  {
                     break loop3;
                  }
                  if(_loc10_[_loc9_])
                  {
                     _loc6_ = _loc10_[_loc9_] as OneOrbmentSkill;
                     if(_loc6_.checkCanLearn(param2))
                     {
                        _loc12_ = _loc6_.id;
                        if(!_loc6_.checkCanLearn(param1))
                        {
                           _loc5_ = true;
                        }
                        if(_loc12_ != 0 && _loc5_)
                        {
                           return [_loc12_,_loc5_];
                        }
                        if(_loc12_ != 0)
                        {
                           break loop3;
                        }
                     }
                  }
                  _loc9_--;
               }
            }
            break;
         }
         for each(_loc10_ in m_skillGroup)
         {
            _loc9_ = int(_loc10_.length);
            while(_loc9_ > 0)
            {
               if(_loc10_[_loc9_])
               {
                  _loc6_ = _loc10_[_loc9_] as OneOrbmentSkill;
                  if((_loc6_.totalAttr > _loc7_ || !_loc5_) && _loc6_.checkCanLearn(param2))
                  {
                     if(_loc6_.totalAttr > _loc7_)
                     {
                        _loc8_ = _loc6_.id;
                        _loc7_ = _loc6_.totalAttr;
                     }
                     if(!_loc5_ && !_loc6_.checkCanLearn(param1))
                     {
                        _loc5_ = true;
                     }
                  }
               }
               _loc9_--;
            }
         }
         if(_loc12_ == 0)
         {
            _loc12_ = _loc8_;
         }
         if(param4 == 8101)
         {
            if(_loc12_ > 0 && _loc12_ == 26100101)
            {
               _loc12_ = 27000101;
            }
         }
         return [_loc12_,_loc5_];
      }
      
      public function getOneOrbmentSkillById(param1:int) : OneOrbmentSkill
      {
         return this.m_skillArr[param1];
      }
      
      public function getSkillViewArr() : Array
      {
         if(!this.m_skillViewArr)
         {
            this.initSkill();
         }
         return this.m_skillViewArr;
      }
   }
}

