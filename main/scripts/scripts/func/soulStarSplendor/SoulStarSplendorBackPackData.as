package func.soulStarSplendor
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.utils.Dictionary;
   
   public class SoulStarSplendorBackPackData
   {
      
      private static var g_instance:SoulStarSplendorBackPackData;
      
      private var m_materialCountDic:Dictionary;
      
      private var m_materialCountData:Array;
      
      public function SoulStarSplendorBackPackData()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_materialCountDic = new Dictionary();
         m_materialCountData = [];
      }
      
      public static function getInstance() : SoulStarSplendorBackPackData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new SoulStarSplendorBackPackData();
         return g_instance;
      }
      
      public function receiveMaterial(param1:int, param2:int) : void
      {
         if(m_materialCountDic[param1] == null)
         {
            m_materialCountDic[param1] = 0;
         }
         m_materialCountDic[param1] = param2;
         createArrData(param1,param2);
      }
      
      public function get materialCountData() : Array
      {
         return m_materialCountData;
      }
      
      public function set materialCountData(param1:Array) : void
      {
         m_materialCountData = param1;
      }
      
      public function materialCountDataList() : Array
      {
         var _loc3_:PropBaseData = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         var _loc5_:Array = m_materialCountData;
         if(_loc5_)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc5_.length)
            {
               _loc2_ = getItemCount(_loc5_[_loc4_]);
               if(_loc2_ > 0)
               {
                  _loc3_ = GameData.g_propList.getProp(_loc5_[_loc4_]);
                  _loc3_.curHeapNum = getItemCount(_loc5_[_loc4_]);
                  _loc1_.push(_loc3_);
               }
               _loc4_++;
            }
         }
         return _loc1_;
      }
      
      public function resetMaterialCountDic() : void
      {
         m_materialCountDic = new Dictionary();
      }
      
      public function getItemCount(param1:int) : int
      {
         if(m_materialCountDic[param1] == null)
         {
            return 0;
         }
         return m_materialCountDic[param1];
      }
      
      public function checkEnough(param1:PropBaseData) : Boolean
      {
         if(getItemCount(param1.itemId) >= param1.curHeapNum)
         {
            return true;
         }
         return false;
      }
      
      private function createArrData(param1:int, param2:int) : void
      {
         if(m_materialCountData == null)
         {
            m_materialCountData = [];
            if(param2 != 0)
            {
               m_materialCountData.push(param1);
            }
         }
         else if(m_materialCountData.indexOf(param1) == -1 && param2 > 0)
         {
            m_materialCountData.push(param1);
         }
         else if(m_materialCountData.indexOf(param1) != -1 && param2 <= 0)
         {
            m_materialCountData.splice(m_materialCountData.indexOf(param1),1);
         }
      }
   }
}

