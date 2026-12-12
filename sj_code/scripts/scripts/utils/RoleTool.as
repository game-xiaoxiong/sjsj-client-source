package utils
{
   import cfg.RoleBaseStateCFG;
   import data.IroleData;
   
   public final class RoleTool
   {
      
      public function RoleTool()
      {
         super();
      }
      
      public static function isRoleOnGround(param1:IroleData) : Boolean
      {
         if(param1.h == 0)
         {
            return true;
         }
         if(param1.actID == RoleBaseStateCFG.RIDING_STAND)
         {
            return true;
         }
         return false;
      }
   }
}

