package data.gp
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class GPData
   {
      
      private static var m_instance:GPData;
      
      public static const GP_LEVEL_COUNT:int = 13;
      
      private var m_levelDataVec:Dictionary;
      
      public function GPData()
      {
         super();
         this.m_levelDataVec = new Dictionary();
         this.readXML();
      }
      
      public static function getInstance() : GPData
      {
         if(!m_instance)
         {
            m_instance = new GPData();
         }
         return m_instance;
      }
      
      private function readXML() : void
      {
         var _loc3_:XML = null;
         var _loc1_:XML = Global.g_ResourcesManager.getResXML("propVipLevel");
         if(_loc1_ == null)
         {
            throw new Error("propVipLevel为空");
         }
         var _loc2_:XMLList = _loc1_..item;
         for each(_loc3_ in _loc2_)
         {
            this.parseToLevelData(_loc3_);
         }
      }
      
      private function parseToLevelData(param1:XML) : void
      {
         var _loc2_:int = int(param1.attribute("VipLv"));
         var _loc3_:GPLevelData = new GPLevelData(param1);
         this.m_levelDataVec[_loc2_] = _loc3_;
      }
      
      public function getGPLevelData(param1:int) : GPLevelData
      {
         if(param1 >= GP_LEVEL_COUNT && param1 != 101)
         {
            return null;
         }
         return this.m_levelDataVec[param1];
      }
      
      public function getGPIcon(param1:int) : String
      {
         if(Boolean(this.m_levelDataVec[param1]))
         {
            return this.m_levelDataVec[param1].GPIcon;
         }
         return null;
      }
   }
}

