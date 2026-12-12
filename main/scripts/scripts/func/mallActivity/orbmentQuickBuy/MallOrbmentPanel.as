package func.mallActivity.orbmentQuickBuy
{
   import cfg.Global;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.orbment.OrbmentModule;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class MallOrbmentPanel extends F_window
   {
      
      private const PROP_ID_1:Array = [137,139,141,143,145,147,149,162];
      
      private const PROP_ID_2:Array = [136,138,140,142,144,146,148,161];
      
      private const ORBMENT_ID:Array = [1000,2000,3000,4000,5000,6000,7000];
      
      private var m_textOrbment:Vector.<F_label>;
      
      private var m_initlized:Boolean;
      
      public function MallOrbmentPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["Orbment_QuickBuy"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         updateOrbment();
         invalidateDisplayList();
      }
      
      public function updateOrbment() : void
      {
         var _loc1_:int = 0;
         if(!m_initlized)
         {
            return;
         }
         var _loc2_:OrbmentModule = OrbmentModule.getInstance();
         _loc1_ = 0;
         while(_loc1_ < ORBMENT_ID.length)
         {
            m_textOrbment[_loc1_].text = String(_loc2_.getItemNum(ORBMENT_ID[_loc1_]));
            _loc1_++;
         }
      }
      
      override protected function createChildren() : void
      {
         var _loc2_:int = 0;
         var _loc3_:MallOrbmentItem = null;
         var _loc1_:MallData = null;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Mall_Orbment_QuickBuy") as MovieClip;
         m_textOrbment = new Vector.<F_label>();
         _loc2_ = 1;
         while(_loc2_ <= ORBMENT_ID.length)
         {
            m_textOrbment.push(new F_label(m_mainView["fla_textOwn" + _loc2_] as TextField));
            _loc2_++;
         }
         var _loc4_:MallDataControl = MallDataControl.getInstance();
         _loc2_ = 0;
         while(_loc2_ < PROP_ID_1.length)
         {
            _loc3_ = new MallOrbmentItem(m_mainView["fla_mcItem" + _loc2_] as MovieClip);
            _loc1_ = _loc4_.getMallDataByIndex(PROP_ID_1[_loc2_]);
            _loc3_.setData(_loc1_);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < PROP_ID_2.length)
         {
            _loc3_ = new MallOrbmentItem(m_mainView["fla_mcItem" + (_loc2_ + 8)] as MovieClip);
            _loc1_ = _loc4_.getMallDataByIndex(PROP_ID_2[_loc2_]);
            _loc3_.setData(_loc1_);
            _loc2_++;
         }
         m_initlized = true;
         super.createChildren();
         updateOrbment();
      }
   }
}

