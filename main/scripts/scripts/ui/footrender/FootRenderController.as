package ui.footrender
{
   import cfg.Global;
   
   public class FootRenderController
   {
      
      private static var m_instance:FootRenderController;
      
      private var m_xmlInfo:Object;
      
      public function FootRenderController()
      {
         super();
         m_xmlInfo = Global.g_ResourcesManager.getResXMLObject("propFootRender");
      }
      
      public static function get instance() : FootRenderController
      {
         if(m_instance == null)
         {
            m_instance = new FootRenderController();
         }
         return m_instance;
      }
      
      public function getFootIconNameById(param1:int) : String
      {
         var _loc2_:* = null;
         var _loc4_:int = 0;
         for each(var _loc3_:Object in m_xmlInfo)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = int(_loc3_.ID);
               if(_loc4_ == param1)
               {
                  return String(_loc3_.Icon);
               }
            }
         }
         return "";
      }
      
      public function getFootIconPositionById(param1:int) : Array
      {
         var _loc3_:int = 0;
         var _loc6_:String = null;
         var _loc4_:Array = null;
         var _loc5_:Array = [];
         for each(var _loc2_:Object in m_xmlInfo)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_.ID);
               if(_loc3_ == param1)
               {
                  _loc6_ = String(_loc2_.PicPosition);
                  if(_loc6_ != "")
                  {
                     _loc4_ = _loc6_.split(",");
                     _loc5_.push(int(_loc4_[0]));
                     _loc5_.push(int(_loc4_[1]));
                  }
               }
            }
         }
         return _loc5_;
      }
   }
}

