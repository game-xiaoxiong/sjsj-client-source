package newFunc.animalCamp
{
   import cfg.Global;
   
   public class AnimalCampControl
   {
      
      private static var m_instance:AnimalCampControl;
      
      public static var checkChi1:Boolean;
      
      public static var checkChi2:Boolean;
      
      public static var setIndex:int;
      
      private var m_exchangePanel:AnimalCampExchange;
      
      public var weekData:Object;
      
      private var endTime:int = 0;
      
      public var freeSignCount:int;
      
      public var signCost:int;
      
      public var AbilityList:Array;
      
      private var _list:Array;
      
      public var checkEggList:Array;
      
      public function AnimalCampControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         initCFG();
         initCFGEggAbility();
      }
      
      public static function getInstance() : AnimalCampControl
      {
         if(!m_instance)
         {
            m_instance = new AnimalCampControl();
         }
         return m_instance;
      }
      
      public function openExchange() : void
      {
         if(!m_exchangePanel)
         {
            m_exchangePanel = new AnimalCampExchange();
         }
         if(!m_exchangePanel.isPopUp)
         {
            m_exchangePanel.show();
         }
         m_exchangePanel.update();
      }
      
      public function updateExchange() : void
      {
         if(m_exchangePanel)
         {
            m_exchangePanel.update();
         }
      }
      
      private function initCFG() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propWeekCard");
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               endTime = _loc2_["EndTime"];
               weekData = _loc2_;
            }
         }
      }
      
      private function initCFGEggAbility() : void
      {
         _list = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propBeastEggAbility");
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _list.push(_loc2_);
            }
         }
      }
      
      public function getEggidById(param1:int) : Object
      {
         var _loc2_:int = 0;
         if(!_list)
         {
            initCFGEggAbility();
         }
         _loc2_ = 0;
         while(_loc2_ < _list.length)
         {
            if(param1 == _list[_loc2_]["Id"])
            {
               return _list[_loc2_];
            }
            _loc2_++;
         }
         return undefined;
      }
   }
}

