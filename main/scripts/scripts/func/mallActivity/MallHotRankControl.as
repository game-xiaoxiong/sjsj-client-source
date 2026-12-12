package func.mallActivity
{
   import cfg.Global;
   import flash.display.MovieClip;
   
   public class MallHotRankControl
   {
      
      private static var g_instance:MallHotRankControl;
      
      private var m_hotRank:MallHotRankPanel;
      
      private var m_data:Array;
      
      public function MallHotRankControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("MallHotRankControl是单例");
         }
         initData();
      }
      
      public static function getInstance() : MallHotRankControl
      {
         if(g_instance == null)
         {
            g_instance = new MallHotRankControl();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         var _loc3_:Object = null;
         var _loc5_:Array = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propExchange");
         m_data = [];
         for each(_loc3_ in _loc1_)
         {
            if(_loc3_ && !(_loc3_ is String) && _loc3_.id == "8003")
            {
               _loc5_ = _loc3_["rewardItems"].split(",");
               _loc4_ = int(_loc5_.length);
               _loc2_ = 0;
               while(_loc2_ < _loc4_)
               {
                  m_data[_loc2_] = int(_loc5_[_loc2_]);
                  _loc2_++;
               }
               break;
            }
         }
      }
      
      public function getDataByIndex(param1:int) : int
      {
         if(param1 > m_data.length)
         {
            return -1;
         }
         return int(m_data[param1]);
      }
      
      public function initPanel(param1:MovieClip) : void
      {
         m_hotRank = new MallHotRankPanel(param1);
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_hotRank.visible = param1;
      }
   }
}

