package newFunc.becomeStronger
{
   import cfg.Global;
   
   public class BecomeStrongerControl
   {
      
      private static var m_instance:BecomeStrongerControl;
      
      private var m_panel:BecomeStrongerPanel;
      
      private var m_data1:Array;
      
      private var m_data2:Array;
      
      public function BecomeStrongerControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : BecomeStrongerControl
      {
         if(!m_instance)
         {
            m_instance = new BecomeStrongerControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new BecomeStrongerPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
      }
      
      public function closePanel() : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.hide();
         }
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propBecomeStronger");
         m_data1 = [];
         m_data2 = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               if(int(_loc2_["type"]) == 1)
               {
                  m_data1.push(_loc2_);
               }
               else
               {
                  m_data2.push(_loc2_);
               }
            }
         }
      }
      
      public function getStrongerData(param1:int) : Array
      {
         if(!this.m_data1)
         {
            this.initConfig();
         }
         if(param1 == 1)
         {
            return m_data1;
         }
         return m_data2;
      }
   }
}

