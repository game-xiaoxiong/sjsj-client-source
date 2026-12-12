package func.mallActivity
{
   import cfg.Global;
   import func.mallActivity.tryFashion.MallRandomDataControl;
   
   public class MallPageDataControl
   {
      
      private static var g_instance:MallPageDataControl;
      
      private var m_pageItemArr:Array;
      
      private var m_dataArray:Array;
      
      public function MallPageDataControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("MallPageDataControl是单例");
         }
         initData();
      }
      
      public static function getInstance() : MallPageDataControl
      {
         if(g_instance == null)
         {
            g_instance = new MallPageDataControl();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         var _loc2_:Object = null;
         var _loc3_:MallPageItemData = null;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propMallPage");
         m_pageItemArr = [];
         m_dataArray = [];
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new MallPageItemData(_loc2_);
               m_pageItemArr[_loc3_.mainIndex * 10 + _loc3_.subIndex] = _loc3_;
               MallRandomDataControl.getInstance().pushData(_loc3_);
               m_dataArray.push(_loc2_.items);
            }
         }
      }
      
      public function getPageData(param1:int, param2:int) : MallPageItemData
      {
         return m_pageItemArr[param1 * 10 + param2];
      }
      
      public function getAllData() : Array
      {
         var _loc1_:int = 0;
         var _loc2_:Array = [];
         _loc1_ = 0;
         while(_loc1_ < m_dataArray.length)
         {
            _loc2_.push((m_dataArray[_loc1_] as String).split(","));
            _loc1_++;
         }
         return _loc2_;
      }
   }
}

