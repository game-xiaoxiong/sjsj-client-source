package func.mallActivity.fashionActivity
{
   import cfg.Global;
   import func.mallActivity.fashionActivity.data.MallFashionActivityData;
   import func.mallActivity.fashionActivity.panel.MallFashionActivityPanel1;
   import utils.StringUtil;
   
   public class MallFashionActivityControl
   {
      
      private static var g_instance:MallFashionActivityControl;
      
      private var m_configList:Array;
      
      private var m_timeDesc:String;
      
      private var m_partForSale:Array;
      
      private var m_panel:MallFashionActivityPanel1;
      
      private var m_panel2:MallFashionActivityPanel1;
      
      public function MallFashionActivityControl()
      {
         super();
      }
      
      public static function getInstance() : MallFashionActivityControl
      {
         if(!g_instance)
         {
            g_instance = new MallFashionActivityControl();
         }
         return g_instance;
      }
      
      private function initConfig() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MallFashionActivityData = null;
         m_configList = [];
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propSaleFashion");
         for each(var _loc4_:Object in _loc2_)
         {
            if(!(_loc4_ is String))
            {
               _loc3_ = int(_loc4_["index"]);
               if(_loc3_ != 0)
               {
                  if(_loc3_ == 1)
                  {
                     m_timeDesc = _loc4_["timeDesc"];
                     m_partForSale = StringUtil.extractStringToIntArray(_loc4_["partForSale"]);
                  }
                  _loc1_ = new MallFashionActivityData();
                  _loc1_.readCFG(_loc4_);
                  m_configList[_loc3_] = _loc1_;
               }
            }
         }
         if(!m_partForSale)
         {
            m_partForSale = [];
            m_timeDesc = "";
         }
      }
      
      public function getActivityDataByIndex(param1:int) : MallFashionActivityData
      {
         if(!m_configList)
         {
            initConfig();
         }
         return m_configList[param1];
      }
      
      public function getPartForSaleList() : Array
      {
         if(!m_partForSale)
         {
            initConfig();
         }
         return m_partForSale;
      }
      
      public function getTimeDesc() : String
      {
         if(!m_timeDesc)
         {
            initConfig();
         }
         return m_timeDesc;
      }
      
      public function openActivityPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new MallFashionActivityPanel1();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         else
         {
            m_panel.updateAllPage();
         }
      }
      
      public function openActivityPanel1() : void
      {
         if(!m_panel2)
         {
            m_panel2 = new MallFashionActivityPanel1();
         }
         if(!m_panel2.isPopUp)
         {
            m_panel2.show();
         }
         else
         {
            m_panel2.updateAllPage();
         }
      }
   }
}

