package func.mallActivity
{
   import cfg.Global;
   
   public class MallActivityDataControl
   {
      
      private static var g_instance:MallActivityDataControl;
      
      private var m_rewardArr:Array;
      
      private var m_count:int;
      
      public function MallActivityDataControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("MallActivityDataControl是单例");
         }
         initData();
      }
      
      public static function getInstance() : MallActivityDataControl
      {
         if(g_instance == null)
         {
            g_instance = new MallActivityDataControl();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         var _loc3_:Object = null;
         var _loc1_:MallActivityRewardData = null;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propMallActivity");
         this.m_rewardArr = [];
         m_count = 0;
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc1_ = new MallActivityRewardData(_loc3_);
               this.m_rewardArr[_loc1_.id] = _loc1_;
               m_count = m_count + 1;
            }
         }
      }
      
      public function getRewardData(param1:int) : MallActivityRewardData
      {
         return this.m_rewardArr[param1];
      }
      
      public function get rewardCount() : int
      {
         return this.m_count;
      }
   }
}

