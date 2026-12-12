package ui.soul.foundSoul
{
   import cfg.Global;
   
   public class FoundSoulControl
   {
      
      private static var m_instance:FoundSoulControl;
      
      private static const NORMAL_ITEM:int = 521001;
      
      private static const FOUND_SOUL_MAX_STAR:int = 3;
      
      private static const FOUND_SOUL_MAX_POINT:int = 7;
      
      private var m_panel:FoundSoulPanel;
      
      private var m_foundSoulConfList:Array;
      
      public function FoundSoulControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initFoundSoulCFG();
      }
      
      public static function getInstance() : FoundSoulControl
      {
         if(!m_instance)
         {
            m_instance = new FoundSoulControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new FoundSoulPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function initFoundSoulCFG() : void
      {
         var _loc1_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:Object = Global.g_ResourcesManager.getResXMLObject("propSoulCastingLevel");
         if(!_loc3_)
         {
            throw new Error("propSoulCastingLevel 配置不存在");
         }
         m_foundSoulConfList = [];
         for each(_loc1_ in _loc3_)
         {
            if(_loc1_ && !(_loc1_ is String))
            {
               _loc2_ = int(_loc1_["id"]);
               m_foundSoulConfList[_loc2_ - 1] = _loc1_;
            }
         }
      }
      
      public function getFoundSoulById(param1:int) : Object
      {
         return m_foundSoulConfList[param1 - 1];
      }
      
      public function getFoundSoulConfList() : Array
      {
         return m_foundSoulConfList;
      }
   }
}

