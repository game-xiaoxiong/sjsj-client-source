package func.mallActivity.tryFashion
{
   import control.mall.MallData;
   
   public class MallTryConfirmControl
   {
      
      private static var g_instance:MallTryConfirmControl;
      
      public var m_mark:Array;
      
      private var m_data:Vector.<MallData>;
      
      private var m_panel:MallTryConfirmPanel;
      
      public function MallTryConfirmControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("MallTryConfrimControl是单例");
         }
         m_data = new Vector.<MallData>();
         m_mark = [];
         m_panel = new MallTryConfirmPanel();
         initData();
      }
      
      public static function getInstance() : MallTryConfirmControl
      {
         if(g_instance == null)
         {
            g_instance = new MallTryConfirmControl();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MallData = MallTryFashionControl.getInstance().suit;
         if(_loc1_ != null)
         {
            m_data.push(_loc1_);
            m_mark.push(true);
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < 8)
         {
            _loc1_ = MallTryFashionControl.getInstance().getTryFashionDataByIndex(_loc2_);
            if(_loc1_ != null)
            {
               m_data.push(_loc1_);
               m_mark.push(true);
            }
            _loc2_++;
         }
      }
      
      public function getDataByIndex(param1:int) : MallData
      {
         if(param1 < m_data.length)
         {
            return m_data[param1] as MallData;
         }
         return null;
      }
      
      public function getData() : Vector.<MallData>
      {
         return m_data;
      }
      
      public function cancelOrBuyItem(param1:int, param2:Boolean) : void
      {
         m_panel.cancelOrBuyItem(param1,param2);
      }
      
      public function openPanel() : void
      {
         if(!m_panel.isPopUp)
         {
            m_panel.show();
            m_panel.move(400,100);
         }
      }
      
      public function openPanelAtMall() : void
      {
         m_data.length = 0;
         m_mark.length = 0;
         initData();
         m_panel.setData(m_data);
         this.openPanel();
      }
      
      public function openPanelToBuy(param1:Vector.<MallData>) : void
      {
         m_panel.setData(param1);
         this.openPanel();
      }
      
      public function closePanel() : void
      {
         if(m_panel != null && Boolean(m_panel.isPopUp))
         {
            m_panel.show();
         }
      }
   }
}

