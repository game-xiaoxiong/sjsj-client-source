package newFunc.DrigBottle
{
   import cfg.Global;
   import event.LocalEvent;
   
   public class DrigBottleControl
   {
      
      private static var m_instance:DrigBottleControl;
      
      private var m_panel:DrigBottlePanel;
      
      private var g_descArr:Array;
      
      public function DrigBottleControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
         Global.g_LocalEvents.addEventListener("DRIG_BOTTLE_OPEN",onUpdateData);
      }
      
      public static function getInstance() : DrigBottleControl
      {
         if(!m_instance)
         {
            m_instance = new DrigBottleControl();
         }
         return m_instance;
      }
      
      private function onUpdateData(param1:LocalEvent) : void
      {
         var _loc2_:Array = param1.Parameter;
         this.openPanel(_loc2_[0],_loc2_[1],_loc2_[3],_loc2_[4],_loc2_[5]);
      }
      
      public function openPanel(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         if(!m_panel)
         {
            m_panel = new DrigBottlePanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         m_panel.setData(param1,param2,param3,param4,param5);
      }
      
      public function closePanel() : void
      {
         if(m_panel)
         {
            m_panel.hide();
         }
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propDriftBottle");
         g_descArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_descArr.push(_loc2_);
            }
         }
      }
      
      public function getMsgById(param1:int) : String
      {
         var _loc3_:int = 0;
         var _loc4_:String = "";
         if(!g_descArr)
         {
            initConfig();
         }
         for each(var _loc2_:Object in g_descArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(param1 == _loc3_)
               {
                  _loc4_ = _loc2_["Msg"];
               }
            }
         }
         return _loc4_;
      }
   }
}

