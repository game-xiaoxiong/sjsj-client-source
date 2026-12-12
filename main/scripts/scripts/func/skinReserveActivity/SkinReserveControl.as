package func.skinReserveActivity
{
   import cfg.Global;
   import func.specialReward.SpecialRewardControl;
   
   public class SkinReserveControl
   {
      
      private static var m_instance:SkinReserveControl;
      
      private var m_panel:SkinReservePanel;
      
      private var m_xml:Object;
      
      public var m_curStage:int;
      
      public var m_isBook:int;
      
      public var m_isBought:int;
      
      public var m_bookNum:int;
      
      public var m_bookId:int;
      
      public function SkinReserveControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         initData();
      }
      
      public static function get getInstance() : SkinReserveControl
      {
         if(m_instance == null)
         {
            m_instance = new SkinReserveControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new SkinReservePanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         SpecialRewardControl.getInstance().updateCount(43,0);
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function updatePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.update();
         }
      }
      
      private function initData() : void
      {
         m_xml = Global.g_ResourcesManager.getResXMLObject("propOrderDiscount");
      }
      
      public function getTaskXMLByID(param1:int) : Object
      {
         var _loc3_:int = 0;
         for each(var _loc2_:Object in m_xml)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_.Id);
               if(_loc3_ == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getTaskXMLStr(param1:int, param2:String) : String
      {
         var _loc3_:Object = getTaskXMLByID(param1);
         if(_loc3_ == null)
         {
            return "";
         }
         return _loc3_[param2];
      }
      
      public function getBookNum() : Array
      {
         var _loc2_:* = null;
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            _loc2_.push(getTaskXMLStr(_loc1_,"OrderNumber"));
            _loc1_++;
         }
         return _loc2_;
      }
      
      public function receiveDataNew(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         m_curStage = param1;
         m_isBook = param2;
         m_isBought = param3;
         m_bookNum = param4;
         m_bookId = param5;
         updatePanel();
      }
   }
}

