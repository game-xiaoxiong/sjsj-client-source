package func.mallActivity.tryFashion
{
   import cfg.constCFG;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import func.mallActivity.MallPageItemData;
   
   public class MallRandomDataControl
   {
      
      private static var g_instance:MallRandomDataControl;
      
      private var m_data:Array;
      
      public function MallRandomDataControl()
      {
         var _loc1_:int = 0;
         super();
         if(g_instance != null)
         {
            throw new Error("MallRandomDataControl是单例！");
         }
         m_data = [];
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_data[constCFG.Suit_Id_Map[_loc1_]] = [];
            _loc1_++;
         }
      }
      
      public static function getInstance() : MallRandomDataControl
      {
         if(g_instance == null)
         {
            g_instance = new MallRandomDataControl();
         }
         return g_instance;
      }
      
      public function pushData(param1:MallPageItemData) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MallData = null;
         var _loc5_:Array = param1.itemList;
         var _loc4_:int = int(_loc5_.length);
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc2_ = MallDataControl.getInstance().getMallDataByIndex(_loc5_[_loc3_]);
            if(_loc2_ != null && _loc2_.prop != null && _loc2_.prop.ItemKind1 == 1 && _loc2_.prop.ItemKind2 != 16)
            {
               (m_data[_loc2_.prop.ItemKind2] as Array).push(_loc2_);
            }
            _loc3_++;
         }
      }
      
      public function getRandomDataByType(param1:int) : MallData
      {
         var _loc2_:Array = m_data[param1] as Array;
         return _loc2_[int(Math.random() * _loc2_.length)];
      }
   }
}

