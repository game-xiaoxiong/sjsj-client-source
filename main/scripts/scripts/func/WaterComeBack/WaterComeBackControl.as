package func.WaterComeBack
{
   import cookie.CacheData;
   import flash.display.DisplayObject;
   import flash.utils.Dictionary;
   import ui.newGuide.NewGuideControl;
   
   public class WaterComeBackControl
   {
      
      private static var g_instance:WaterComeBackControl;
      
      private var m_adventurePanel:WaterComeBackContainer;
      
      private var m_towerPanel:TowerComeBack;
      
      private var m_quesTipArr:Dictionary = new Dictionary();
      
      public function WaterComeBackControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_adventurePanel = new WaterComeBackContainer();
         m_towerPanel = new TowerComeBack();
      }
      
      public static function getInstance() : WaterComeBackControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new WaterComeBackControl();
         return g_instance;
      }
      
      public function pushQuesTip(param1:int, param2:DisplayObject) : void
      {
         m_quesTipArr[param1] = param2;
      }
      
      public function setDispVisible(param1:int, param2:Boolean) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = NewGuideControl.getInstance().checkIsNewPlayer();
         switch(param1 - 2)
         {
            case 0:
               _loc3_ = CacheData.getInstance().getCache("ADVENTURE_COMEBACK") == 0;
               break;
            case 2:
               _loc3_ = false;
         }
         m_quesTipArr[param1].visible = false;
      }
      
      public function openPanel(param1:int = 2) : void
      {
         switch(param1 - 2)
         {
            case 0:
         }
      }
   }
}

