package utils
{
   import data.IroleData;
   import data.MonsterData;
   import data.PlayerData;
   
   public class PropertyUtils
   {
      
      public function PropertyUtils()
      {
         super();
      }
      
      public static function setProperty(param1:IroleData, param2:int, param3:int) : void
      {
         var _loc5_:PlayerData = param1 as PlayerData;
         var _loc4_:MonsterData = param1 as MonsterData;
         switch(param2)
         {
            case 0:
               param1.HP = param3;
               break;
            case 1:
               param1.MP = param3;
               break;
            case 2:
               param1.maxHP = param3;
               break;
            case 3:
               param1.maxMP = param3;
         }
         if(_loc5_)
         {
            switch(param2)
            {
               case 4:
               case 5:
                  break;
               case 6:
                  _loc5_.magicAttack = param3;
                  break;
               case 7:
                  _loc5_.physicsAttack = param3;
                  break;
               case 8:
                  _loc5_.physicsRecovery = param3;
                  break;
               case 9:
                  _loc5_.magicRecovery = param3;
                  break;
               case 10:
                  _loc5_.strictfp = param3;
                  break;
               case 11:
                  _loc5_.jouk = param3;
                  break;
               case 12:
                  _loc5_.knowing = param3;
                  break;
               case 13:
                  _loc5_.speed = param3;
                  break;
               case 43:
                  _loc5_.suitBodyId = param3;
                  break;
               case 44:
                  _loc5_.suitWeaponId = param3;
            }
         }
         if(_loc5_)
         {
            switch(param2 - 14)
            {
               case 0:
                  _loc5_.waterEff = param3;
                  break;
               case 1:
                  _loc5_.fireEff = param3;
                  break;
               case 2:
                  _loc5_.thunderEff = param3;
                  break;
               case 3:
                  _loc5_.poisonEff = param3;
            }
         }
         else if(_loc4_)
         {
            switch(param2 - 14)
            {
               case 0:
                  _loc4_.waterEff = param3;
                  break;
               case 1:
                  _loc4_.fireEff = param3;
                  break;
               case 2:
                  _loc4_.thunderEff = param3;
                  break;
               case 3:
                  _loc4_.poisonEff = param3;
            }
         }
      }
   }
}

