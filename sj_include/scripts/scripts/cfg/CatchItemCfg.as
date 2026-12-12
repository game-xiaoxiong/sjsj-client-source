package cfg
{
   import flash.utils.Dictionary;
   
   public class CatchItemCfg
   {
      
      private static var g_instance:CatchItemCfg;
      
      public static const TYPE_DRAGON:int = 1;
      
      public static const CATCH_DRAGON_CITY:int = 1;
      
      public static const CATCH_DRAGON_NATION:int = 2;
      
      public static const CATCH_DRAGON_VILLAGE:int = 3;
      
      public static const CATCH_DRAGON_SUIT:int = 4;
      
      public static const CATCH_DRAGON_SOUL:int = 5;
      
      public static const TYPE_SEAL:int = 2;
      
      public static const TYPE_JIAN:int = 3;
      
      public static const TYPE_CLUE:int = 4;
      
      public static const CATCH_CLUE_MAIN:int = 1;
      
      private var m_resNameDic:Dictionary;
      
      public function CatchItemCfg()
      {
         super();
         if(Boolean(g_instance))
         {
            throw Error("单例");
         }
         this.m_resNameDic = new Dictionary();
         this.m_resNameDic[TYPE_DRAGON] = new Dictionary();
         this.m_resNameDic[TYPE_DRAGON][CatchItemCfg.CATCH_DRAGON_CITY] = "CatchDragonRes_City";
         this.m_resNameDic[TYPE_DRAGON][CatchItemCfg.CATCH_DRAGON_NATION] = "CatchDragonRes_Nation";
         this.m_resNameDic[TYPE_DRAGON][CatchItemCfg.CATCH_DRAGON_SOUL] = "CatchDragonRes_Soul";
         this.m_resNameDic[TYPE_DRAGON][CatchItemCfg.CATCH_DRAGON_SUIT] = "CatchDragonRes_Suit";
         this.m_resNameDic[TYPE_DRAGON][CatchItemCfg.CATCH_DRAGON_VILLAGE] = "CatchDragonRes_Village";
         this.m_resNameDic[TYPE_CLUE][CatchItemCfg.CATCH_CLUE_MAIN] = "FindYourSister_CatchItem_Mc";
      }
      
      public static function getInstance() : CatchItemCfg
      {
         if(Boolean(g_instance))
         {
            return g_instance;
         }
         g_instance = new CatchItemCfg();
         return g_instance;
      }
      
      public function getResName(param1:int, param2:int) : String
      {
         return this.m_resNameDic[param1][param2];
      }
   }
}

