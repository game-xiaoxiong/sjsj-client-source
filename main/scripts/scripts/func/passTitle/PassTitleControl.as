package func.passTitle
{
   import func.ZhouYuActivity.ZhouYuActivitySend;
   import func.passTitle.data.PassTitleData;
   import func.passTitle.protocal.PassTitleSend;
   import utils.HashMap;
   
   public class PassTitleControl
   {
      
      public static const PAGE_OWNTITLE:int = 1;
      
      public static const PAGE_SHOWTITLE:int = 2;
      
      public static const PAGE_OVERTITLE:int = 3;
      
      public static const PAGE_ACTIVITYTITLE:int = 4;
      
      private static var g_instance:PassTitleControl;
      
      public static var selectType:int;
      
      public var m_titleId1:int;
      
      public var m_titleId2:int;
      
      public var m_titleTimeHash:HashMap;
      
      private var m_ownTitleArray:Array;
      
      private var m_overTitleArray:Array;
      
      private var m_activityTitleArray:Array;
      
      private var m_selectNation:int;
      
      private var m_selectTitleId:int;
      
      private var m_selectTitleTage:int;
      
      private var m_panel:PassTitlePanel;
      
      private var _result1:int = 1;
      
      private var _result2:int = 1;
      
      private var _result3:int = 1;
      
      public var pos1:int;
      
      public var pos2:int;
      
      public var _downState:Boolean = false;
      
      public var m_limitTitleList:Array;
      
      public function PassTitleControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_titleTimeHash = new HashMap();
      }
      
      public static function getInstance() : PassTitleControl
      {
         if(!g_instance)
         {
            g_instance = new PassTitleControl();
         }
         return g_instance;
      }
      
      public function get ownTitleArray() : Array
      {
         return m_ownTitleArray;
      }
      
      public function set ownTitleArray(param1:Array) : void
      {
         m_ownTitleArray = param1;
      }
      
      public function get overTitleArray() : Array
      {
         return m_overTitleArray;
      }
      
      public function set overTitleArray(param1:Array) : void
      {
         m_overTitleArray = param1;
      }
      
      public function get activityTitleArray() : Array
      {
         return m_activityTitleArray;
      }
      
      public function set activityTitleArray(param1:Array) : void
      {
         m_activityTitleArray = param1;
      }
      
      public function get selectNation() : int
      {
         return m_selectNation;
      }
      
      public function set selectNation(param1:int) : void
      {
         m_selectNation = param1;
      }
      
      public function get selectTitleId() : int
      {
         return m_selectTitleId;
      }
      
      public function set selectTitleId(param1:int) : void
      {
         m_selectTitleId = param1;
      }
      
      public function get selectTitleTage() : int
      {
         return m_selectTitleTage;
      }
      
      public function set selectTitleTage(param1:int) : void
      {
         m_selectTitleTage = param1;
      }
      
      public function openPanel(param1:int = 1) : void
      {
         if(!m_panel)
         {
            m_panel = new PassTitlePanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         ZhouYuActivitySend.requestSpecialMallData();
         PassTitleSend.requestPassTittleData();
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
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function closeTage(param1:int) : void
      {
         m_panel.closeTabBarTage(param1);
      }
      
      public function setGroupIndex(param1:int, param2:int) : int
      {
         switch(param1 - 1)
         {
            case 0:
               _result1 = param2;
               m_panel.updateOwnCurPage();
               break;
            case 1:
               _result2 = param2;
               m_panel.updateShowCurPage();
               break;
            case 2:
               _result3 = param2;
               m_panel.updateOverCurPage();
         }
         return undefined;
      }
      
      public function getGroupIndex(param1:*) : int
      {
         var _loc2_:int = 1;
         switch(param1)
         {
            case 1:
               _loc2_ = _result1;
               break;
            case 2:
               _loc2_ = _result2;
               break;
            case 3:
               _loc2_ = _result3;
         }
         return _loc2_;
      }
      
      public function isShowSelect(param1:int, param2:Boolean) : void
      {
         m_panel.updateSelectBool(param1,param2);
      }
      
      public function checkPositionTitleId(param1:int, param2:int) : Boolean
      {
         if(param2 == pos1 || param2 == pos2)
         {
            return false;
         }
         if(param1 == 1)
         {
            pos1 = param2;
         }
         else if(param1 == 2)
         {
            pos2 = param2;
         }
         return true;
      }
      
      public function destoryPositionTitleId(param1:int) : void
      {
         if(param1 == 1)
         {
            pos1 = 0;
         }
         else if(param1 == 2)
         {
            pos2 = 0;
         }
      }
      
      public function updateSelectItem() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateSelect();
         }
      }
      
      public function ifHaveWuShuangTitleBySoulId(param1:*) : Boolean
      {
         var _loc6_:int = 0;
         var _loc2_:PassTitleData = null;
         var _loc4_:String = null;
         var _loc8_:Array = null;
         var _loc5_:Boolean = false;
         var _loc7_:int = 0;
         var _loc3_:Array = PassTitleData.getOwnTitleData();
         if(_loc3_.length > 0)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               _loc2_ = _loc3_[_loc6_];
               _loc4_ = _loc2_.wuShuangSoulId;
               _loc8_ = _loc4_.split(",");
               _loc5_ = _loc2_.titleId == this.pos1 || _loc2_.titleId == this.pos2;
               _loc7_ = 0;
               while(_loc7_ < _loc8_.length)
               {
                  if(int(_loc8_[_loc7_]) == param1 && _loc5_)
                  {
                     return true;
                  }
                  _loc7_++;
               }
               _loc6_++;
            }
         }
         return false;
      }
      
      public function ifWuShuangForTitleId(param1:*) : Boolean
      {
         var _loc5_:int = 0;
         var _loc2_:PassTitleData = null;
         var _loc4_:String = null;
         var _loc7_:Array = null;
         var _loc6_:int = 0;
         var _loc3_:Array = PassTitleData.getOwnTitleData();
         if(_loc3_.length > 0)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc2_ = _loc3_[_loc5_];
               _loc4_ = _loc2_.wuShuangSoulId;
               _loc7_ = _loc4_.split(",");
               _loc6_ = 0;
               while(_loc6_ < _loc7_.length)
               {
                  if(param1 == _loc2_.titleId && _loc7_[_loc6_] != "")
                  {
                     return true;
                  }
                  _loc6_++;
               }
               _loc5_++;
            }
         }
         return false;
      }
      
      public function updateWuShuangBgState(param1:Boolean) : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateWuShuangBgState(param1);
         }
      }
      
      public function setDowmState(param1:Boolean) : void
      {
         _downState = param1;
      }
      
      public function getTitleLeftTimeHash(param1:int) : int
      {
         return int(m_titleTimeHash.getValue(param1));
      }
   }
}

