package newFunc.soulStory
{
   import cfg.Global;
   import utils.StringUtil;
   
   public class SoulStoryControl
   {
      
      private static var m_instance:SoulStoryControl;
      
      private var m_panel:SoulStoryPanel;
      
      public var m_soulStory:SoulStoryData;
      
      private var g_storyArr:Array;
      
      public function SoulStoryControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         initData();
      }
      
      public static function getInstance() : SoulStoryControl
      {
         if(!m_instance)
         {
            m_instance = new SoulStoryControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new SoulStoryPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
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
      
      public function initData() : void
      {
         var _loc4_:Array = null;
         var _loc1_:SoulStoryData = null;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propSoulStory");
         g_storyArr = [];
         for each(var _loc3_:Object in _loc2_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = [];
               _loc1_ = new SoulStoryData();
               _loc1_.soulId = int(_loc3_["soulId"]);
               _loc1_.soulName = _loc3_["soulName"];
               _loc1_.storyStep = StringUtil.extractStringToIntArray(_loc3_["storyStep"]);
               _loc1_.point = StringUtil.extractStringToIntArray(_loc3_["point"]);
               _loc1_.camp = _loc3_["camp"];
               _loc1_.relation = _loc3_["relation"];
               _loc1_.hobby = _loc3_["hobby"];
               _loc1_.story = _loc3_["story1"];
               _loc1_.headPic = _loc3_["HeadPic"];
               _loc4_.push(_loc3_["story2"],_loc3_["story3"],_loc3_["story4"],_loc3_["story5"]);
               _loc1_.storyArr = _loc4_;
               g_storyArr.push(_loc1_);
            }
         }
      }
      
      public function getStoryDataById(param1:int) : SoulStoryData
      {
         if(!g_storyArr)
         {
            initData();
         }
         for each(var _loc2_:SoulStoryData in g_storyArr)
         {
            if(_loc2_.soulId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
   }
}

