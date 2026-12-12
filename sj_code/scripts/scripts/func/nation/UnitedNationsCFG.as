package func.nation
{
   import data.GameData;
   import data.soul.SoulSlotXmlData;
   
   public class UnitedNationsCFG
   {
      
      public static const SMALL_ICON:Array = ["","icon_nationwei50","icon_nationshu50","icon_nationwu50","icon_nationqun50"];
      
      public static const BIG_ICON:Array = ["","icon_nationwei130","icon_nationshu130","icon_nationwu130","icon_nationqun130"];
      
      public static const CUR_NATION:int = 1;
      
      public static const TODAY_POP:int = 2;
      
      public static const TOTAL_POP:int = 3;
      
      public static const QUIT_TIMESTAMP:int = 4;
      
      public static const LOTTERY_NUM:int = 5;
      
      public static const CONTRIBUTE_FINISH_COUNT:int = 6;
      
      public static const ACCUMULATE_GLORY:int = 7;
      
      public static const LAST_ACCUMULATE_GLORY:int = 8;
      
      public static const IN_GLORY_RANK:int = 9;
      
      public static const RANK_REWARD_STATUS:int = 10;
      
      public static const CURRENT_MAX_HONOR:int = 11;
      
      public static const LAST_MAX_HONOR:int = 12;
      
      public static const NATION_WEI:int = 1;
      
      public static const NATION_SHU:int = 2;
      
      public static const NATION_WU:int = 3;
      
      public static const NATION_QUN:int = 4;
      
      public static const NATION_COUNT:int = 4;
      
      public function UnitedNationsCFG()
      {
         super();
      }
      
      public static function getSoulCountry(param1:int) : int
      {
         var _loc2_:int = 0;
         var _loc3_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(param1);
         if(Boolean(_loc3_))
         {
            return _loc3_.country;
         }
         return 0;
      }
   }
}

