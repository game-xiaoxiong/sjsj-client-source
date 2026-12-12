package ui.evaluate
{
   public class TeamEvaluateData extends EvaluateData
   {
      
      private var m_teammateDataVec:Vector.<TeammateEvaluate>;
      
      private var m_maxArr:Array;
      
      private var m_totalArr:Array;
      
      private var m_indexArr:Array;
      
      private var m_MVPArr:Array;
      
      private var m_damageArr:Array;
      
      public function TeamEvaluateData(param1:Array, param2:Boolean, param3:Boolean, param4:Boolean)
      {
         super(param1,param2,param3,param4);
      }
      
      public function getSportsScore(param1:int, param2:int, param3:int) : void
      {
      }
      
      public function set teammateDataVec(param1:Vector.<TeammateEvaluate>) : void
      {
         var _loc2_:TeammateEvaluate = null;
         this.m_teammateDataVec = param1;
         m_maxArr = [0,0,0];
         m_totalArr = [0,0];
         m_MVPArr = [0,0,0];
         m_damageArr = [0,0,0];
         var _loc3_:int = 0;
         for each(_loc2_ in m_teammateDataVec)
         {
            m_totalArr[0] += _loc2_.monsterDamage;
            m_totalArr[1] += _loc2_.bossDamage;
            m_damageArr[_loc3_] = _loc2_.monsterDamage + _loc2_.bossDamage;
            if(_loc2_.monsterDamage > m_maxArr[0])
            {
               m_maxArr[0] = _loc2_.monsterDamage;
            }
            if(_loc2_.bossDamage > m_maxArr[1])
            {
               m_maxArr[1] = _loc2_.bossDamage;
            }
            if(_loc2_.hitnum > m_maxArr[2])
            {
               m_maxArr[2] = _loc2_.hitnum;
            }
            _loc3_++;
         }
         m_teammateDataVec.sort(compareByAllDamage);
      }
      
      private function compareByAllDamage(param1:TeammateEvaluate, param2:TeammateEvaluate) : int
      {
         return param2.bossDamage + param2.monsterDamage - param1.bossDamage - param1.monsterDamage;
      }
      
      public function getTotalByIndex(param1:int) : int
      {
         if(!this.m_totalArr)
         {
            this.m_totalArr = [0,0];
         }
         return this.m_totalArr[param1];
      }
      
      public function getMaxByIndex(param1:int) : int
      {
         if(!this.m_maxArr)
         {
            this.m_maxArr = [0,0,0];
         }
         return this.m_maxArr[param1];
      }
      
      public function getIsMax(param1:int, param2:int) : Boolean
      {
         if(this.m_teammateDataVec.length <= 1)
         {
            return false;
         }
         var _loc3_:TeammateEvaluate = this.getTeammateData(param1);
         if(!_loc3_)
         {
            return false;
         }
         switch(param2)
         {
            case 0:
               if(_loc3_.monsterDamage == this.getMaxByIndex(param2) && _loc3_.monsterDamage != 0)
               {
                  return true;
               }
            case 1:
               if(_loc3_.bossDamage == this.getMaxByIndex(param2) && _loc3_.bossDamage != 0)
               {
                  return true;
               }
            case 2:
               if(_loc3_.hitnum == this.getMaxByIndex(param2) && _loc3_.hitnum != 0)
               {
                  return true;
               }
         }
         return false;
      }
      
      public function getIsMVP(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         if(this.m_teammateDataVec.length <= 1)
         {
            return false;
         }
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            if(this.getIsMax(param1,_loc3_))
            {
               _loc2_++;
            }
            _loc3_++;
         }
         if(_loc2_ >= 2)
         {
            return true;
         }
         return false;
      }
      
      public function getTeammateData(param1:int) : TeammateEvaluate
      {
         if(!this.m_teammateDataVec || this.m_teammateDataVec.length <= param1)
         {
            return null;
         }
         return this.m_teammateDataVec[param1];
      }
   }
}

