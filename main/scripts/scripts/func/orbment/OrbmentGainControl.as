package func.orbment
{
   import module.AbsModule;
   import ui.PopUpControl;
   
   public class OrbmentGainControl extends AbsModule
   {
      
      private static var g_instance:OrbmentGainControl;
      
      public var gainData:Vector.<OrbmentGainItemData>;
      
      private var m_data:OrbmentGainItemData;
      
      private var m_panel:OrbmentGainPanel;
      
      private var m_tobeOpen:Boolean;
      
      public function OrbmentGainControl()
      {
         super();
         if(g_instance != null)
         {
            throw new Error("OrbmentGainControl是单例!");
         }
         gainData = new Vector.<OrbmentGainItemData>();
         initData();
      }
      
      public static function getInstance() : OrbmentGainControl
      {
         if(g_instance == null)
         {
            g_instance = new OrbmentGainControl();
         }
         return g_instance;
      }
      
      public function initData() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = int(gainData.length);
         _loc1_ = _loc2_;
         while(_loc1_ < 7)
         {
            m_data = new OrbmentGainItemData();
            gainData.push(m_data);
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_data = gainData[_loc1_];
            m_data.gain = 0;
            m_data.itemId = (_loc1_ + 1) * 1000;
            m_data.own = OrbmentModule.getInstance().getItemNum(m_data.itemId);
            _loc1_++;
         }
      }
      
      public function setData(param1:int, param2:int) : void
      {
         for each(m_data in gainData)
         {
            if(m_data.itemId == param1)
            {
               m_data.gain = param2;
               m_data.own = OrbmentModule.getInstance().getItemNum(param1);
               break;
            }
         }
      }
      
      public function PopToTop() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            PopUpControl.switchWindowToTop(m_panel);
         }
      }
      
      override public function openPanel() : void
      {
         if(this.m_isComplete)
         {
            if(!m_panel.isPopUp)
            {
               m_panel.show();
               m_panel.move(180,60);
            }
         }
         else
         {
            this.m_tobeOpen = true;
            if(!this.m_isLoading)
            {
               this.startLoading();
            }
         }
      }
      
      private function initName() : void
      {
         m_panel = new OrbmentGainPanel();
      }
      
      private function startLoading() : void
      {
         this.loadSwf("OrbmentGained",true);
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         initName();
         if(this.m_tobeOpen)
         {
            this.openPanel();
         }
      }
   }
}

