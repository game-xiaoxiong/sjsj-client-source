package func.tiangou
{
   import func.tiangou.skyChange.SkyChange;
   
   public class TiangouModule
   {
      
      private static var g_skyChange:SkyChange;
      
      private static var g_instance:TiangouModule;
      
      public function TiangouModule()
      {
         super();
         if(g_instance)
         {
            throw new Error("天狗模块是单例");
         }
         g_instance = this;
         init();
      }
      
      public static function get skyChange() : SkyChange
      {
         if(!g_skyChange)
         {
            g_skyChange = new SkyChange();
         }
         return g_skyChange;
      }
      
      public static function getInstance() : TiangouModule
      {
         if(!g_instance)
         {
            new TiangouModule();
         }
         return g_instance;
      }
      
      private function init() : void
      {
      }
   }
}

