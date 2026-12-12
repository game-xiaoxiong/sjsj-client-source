package data.gp
{
   import cfg.Global;
   import utils.HashMap;
   
   public class GPCardData
   {
      
      private var m_cardHashMap:HashMap;
      
      public function GPCardData()
      {
         super();
         this.m_cardHashMap = new HashMap();
         this.initCFG();
      }
      
      private function initCFG() : void
      {
         var _loc3_:XML = null;
         var _loc4_:OneGPCardData = null;
         var _loc1_:XML = Global.g_ResourcesManager.getResXML("propVipOpen");
         if(_loc1_ == null)
         {
            throw new Error("propVipOpen配置表为空！");
         }
         var _loc2_:XMLList = _loc1_..item;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new OneGPCardData();
            _loc4_.readXml(_loc3_);
            this.m_cardHashMap.put(_loc4_.index,_loc4_);
         }
      }
      
      public function getGPCardData(param1:int) : OneGPCardData
      {
         return this.m_cardHashMap.getValue(param1);
      }
   }
}

