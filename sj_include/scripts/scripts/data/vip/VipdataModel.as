package data.vip
{
   import cfg.Global;
   
   public class VipdataModel
   {
      
      private static var m_instance:VipdataModel;
      
      private var m_vipLevelArr:Array;
      
      public function VipdataModel()
      {
         super();
         if(Boolean(m_instance))
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : VipdataModel
      {
         if(!m_instance)
         {
            m_instance = new VipdataModel();
         }
         return m_instance;
      }
      
      public function getLevelData() : Array
      {
         if(!this.m_vipLevelArr)
         {
            this.m_vipLevelArr = new Array();
            this.creatLevelData();
         }
         return this.m_vipLevelArr;
      }
      
      private function creatLevelData() : void
      {
         var _loc3_:VipLevelData = null;
         var _loc1_:XML = Global.g_ResourcesManager.getResXML("propVipLevel");
         var _loc2_:XMLList = _loc1_..item;
         for each(_loc1_ in _loc2_)
         {
            _loc3_ = new VipLevelData();
            _loc3_.powerLv = _loc1_.@VipLv;
            _loc3_.power = _loc1_.@Power;
            _loc3_.revivalCount = _loc1_.@RevivalCount;
            _loc3_.rewardCount = _loc1_.@RewardCount;
            this.m_vipLevelArr.push(_loc3_);
         }
      }
   }
}

