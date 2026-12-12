package func.kingdom.kingdomTopButton
{
   import flash.utils.Dictionary;
   
   public class KingdomTopButtonControl
   {
      
      public static const TOP_EXPLORE:int = 1;
      
      public static const TOP_EXCHANGE:int = 2;
      
      public static const TOP_REWARDPACK:int = 3;
      
      public static const TOP_LUCKY:int = 4;
      
      public static const TOP_DREAM_DELIVER:int = 5;
      
      public static const TOP_WEDDING_SNOW:int = 6;
      
      private static var g_instance:KingdomTopButtonControl;
      
      private var m_topButtonHolder:KingdomTopButtonHolder;
      
      private var m_dic:Dictionary;
      
      public function KingdomTopButtonControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_dic = new Dictionary();
      }
      
      public static function getInstance() : KingdomTopButtonControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new KingdomTopButtonControl();
         return g_instance;
      }
      
      public function get topButtonHolder() : KingdomTopButtonHolder
      {
         return m_topButtonHolder;
      }
      
      public function set topButtonHolder(param1:KingdomTopButtonHolder) : void
      {
         m_topButtonHolder = param1;
      }
      
      public function pushInDic(param1:KingdomTopButton) : void
      {
         m_dic[param1.uiIndex] = param1;
      }
      
      public function updateTopButton(param1:int = -1) : void
      {
         if(param1 == -1)
         {
            m_topButtonHolder.abs_update();
            return;
         }
         if(m_dic[param1])
         {
            (m_dic[param1] as KingdomTopButton).readyToUpdate();
         }
         m_topButtonHolder.resetButtonPos();
      }
   }
}

