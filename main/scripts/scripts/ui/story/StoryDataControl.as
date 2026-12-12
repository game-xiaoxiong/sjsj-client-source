package ui.story
{
   import cfg.Global;
   
   public class StoryDataControl
   {
      
      private static var m_instance:StoryDataControl;
      
      private var m_cfgXml:XML;
      
      private var m_animationXml:XML;
      
      public function StoryDataControl()
      {
         super();
         if(m_instance)
         {
            throw new Error("StoryDataControl是单例");
         }
         init();
      }
      
      public static function getInstance() : StoryDataControl
      {
         if(!m_instance)
         {
            m_instance = new StoryDataControl();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         m_cfgXml = Global.g_ResourcesManager.getResXML("story");
         if(!m_cfgXml)
         {
            throw new Error("StoryDataControl: story.xml 缺失！！！");
         }
         m_animationXml = Global.g_ResourcesManager.getResXML("StoryAnimation");
         if(!m_animationXml)
         {
            throw new Error("StoryDataControl: StoryAnimation.xml 缺失！！！");
         }
      }
      
      public function getPanelXml(param1:int) : XML
      {
         var _loc2_:XML = null;
         return m_cfgXml.panel.item.(@panelId == param1)[0];
      }
      
      public function getStoryXml(param1:int) : XML
      {
         var _loc2_:XML = null;
         return m_cfgXml.story.item.(@storyId == param1)[0];
      }
      
      public function getAnimation(param1:int) : XML
      {
         var _loc2_:XML = null;
         return m_animationXml.item.(@id == param1)[0];
      }
      
      public function getPanelInfo(param1:int) : XML
      {
         var _loc2_:XML = null;
         return m_cfgXml.panelInfo.item.(@id == param1)[0];
      }
      
      public function resetXML() : void
      {
         init();
      }
      
      public function saveXML(param1:XML) : void
      {
         m_animationXml.appendChild(param1);
      }
   }
}

