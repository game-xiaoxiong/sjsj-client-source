package control.buff.server
{
   import control.buff.AbsBuff;
   import data.BuffData;
   import data.FitRateData;
   import data.MonsterData;
   import data.PlayerData;
   
   public class BuffChangePropertyForever extends AbsBuff
   {
      
      public function BuffChangePropertyForever(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         setColor();
         setEffectAction();
         setStroke();
      }
      
      private function setProperty(param1:int = 1) : void
      {
         var _loc4_:PlayerData = m_roleData as PlayerData;
         var _loc3_:MonsterData = m_roleData as MonsterData;
         var _loc2_:int = int(m_data.effectValue);
         switch(int(m_data.effectPropertyID))
         {
            case 0:
               m_roleData.HP += _loc2_ * param1;
               break;
            case 1:
               m_roleData.MP += _loc2_ * param1;
               break;
            case 2:
               m_roleData.maxHP += _loc2_ * param1;
               break;
            case 3:
               m_roleData.maxMP += _loc2_ * param1;
         }
         if(_loc4_)
         {
            switch(int(m_data.effectPropertyID) - 4)
            {
               case 0:
               case 1:
                  break;
               case 2:
                  _loc4_.magicAttack += _loc2_ * param1;
                  break;
               case 3:
                  _loc4_.physicsAttack += _loc2_ * param1;
                  break;
               case 4:
                  _loc4_.physicsRecovery += _loc2_ * param1;
                  break;
               case 5:
                  _loc4_.magicRecovery += _loc2_ * param1;
                  break;
               case 6:
                  _loc4_.strictfp += _loc2_ * param1;
                  break;
               case 7:
                  _loc4_.jouk += _loc2_ * param1;
                  break;
               case 8:
                  _loc4_.knowing += _loc2_ * param1;
                  break;
               case 9:
                  _loc4_.speed += _loc2_ * param1;
                  break;
               case 14:
                  _loc4_.strength += _loc2_ * param1;
                  _loc4_.physicsAttack += FitRateData.getStr_PhyAttack(_loc2_) * param1;
                  break;
               case 15:
                  _loc4_.intelligence += _loc2_ * param1;
                  _loc4_.magicAttack += FitRateData.getInt_MpAttack(_loc2_) * param1;
                  break;
               case 16:
                  _loc4_.stamina += _loc2_ * param1;
                  _loc4_.maxHP += FitRateData.getSta_HP(_loc2_) * param1;
                  break;
               case 17:
                  _loc4_.dexterous += _loc2_ * param1;
                  _loc4_.knowing += FitRateData.getDex_CriticalRate(_loc2_) * param1;
                  break;
               case 18:
                  _loc4_.agile += _loc2_ * param1;
                  _loc4_.strictfp += FitRateData.getAgi_NicetyRate(_loc2_) * param1;
            }
         }
         if(_loc4_)
         {
            switch(int(m_data.effectPropertyID) - 14)
            {
               case 0:
                  _loc4_.waterEff += _loc2_ * param1;
                  break;
               case 1:
                  _loc4_.fireEff += _loc2_ * param1;
                  break;
               case 2:
                  _loc4_.thunderEff += _loc2_ * param1;
                  break;
               case 3:
                  _loc4_.poisonEff += _loc2_ * param1;
            }
         }
         else if(_loc3_)
         {
            switch(int(m_data.effectPropertyID) - 14)
            {
               case 0:
                  _loc3_.waterEff += _loc2_ * param1;
                  break;
               case 1:
                  _loc3_.fireEff += _loc2_ * param1;
                  break;
               case 2:
                  _loc3_.thunderEff += _loc2_ * param1;
                  break;
               case 3:
                  _loc3_.poisonEff += _loc2_ * param1;
            }
         }
      }
   }
}

