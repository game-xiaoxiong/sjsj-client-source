package debuge
{
   import Loading.LoadingConf;
   import cfg.Global;
   import cfg.staticCFG;
   import data.versionData.Version;
   import flash.geom.Point;
   import ui.PopUpControl;
   import ui.login.PanelChangeServer;
   import utils.FPS;
   
   public class DebugeManage
   {
      
      private static var s_DebugeView:DebugeView;
      
      public static var g_testPlayerNum:int;
      
      public static var g_testEnemyNum:int;
      
      public static var g_DebugeViewPos:Point;
      
      public static var g_fpsPos:Point;
      
      private static var s_FPS:FPS;
      
      private static var m_changeServerPanel:PanelChangeServer;
      
      private static var s_position:DebugPosition;
      
      public function DebugeManage()
      {
         super();
      }
      
      public static function setDebugPara(param1:Object) : void
      {
      }
      
      public static function isDebugPanelVisible() : Boolean
      {
         return s_position && s_position.visible;
      }
      
      public static function showPositionPanel() : void
      {
         if(LoadingConf.g_insideVer || !LoadingConf.g_releaseVer || Version.getVersionName() == "?v=null")
         {
            if(!s_position)
            {
               s_position = new DebugPosition();
               Global.g_SceneManager.addChildToScene(s_position,10);
            }
            s_position.visible = !s_position.visible;
         }
      }
      
      public static function showCommandPanel() : void
      {
      }
      
      public static function setDebugeView() : void
      {
         if(staticCFG.debugMode == 0)
         {
            return;
         }
         if(!s_DebugeView)
         {
            s_DebugeView = new DebugeView();
            if(g_DebugeViewPos)
            {
               s_DebugeView.x = g_DebugeViewPos.x;
               s_DebugeView.y = g_DebugeViewPos.y;
            }
            else
            {
               s_DebugeView.x = 1000 - s_DebugeView.width;
            }
            Global.g_Stage.addChild(s_DebugeView);
         }
         else
         {
            g_DebugeViewPos = new Point(s_DebugeView.x,s_DebugeView.y);
            Global.g_Stage.removeChild(s_DebugeView);
            s_DebugeView.close();
            s_DebugeView = null;
         }
      }
      
      public static function setFPS() : void
      {
         if(!s_FPS)
         {
            s_FPS = new FPS(Version.getVersionStr());
            s_FPS.setGC(false);
            s_FPS.x = (1000 - s_FPS.width) / 2;
            s_FPS.y = 0;
            s_FPS.visible = true;
            Global.g_SceneManager.addChildToScene(s_FPS,10);
         }
         else
         {
            s_FPS.visible = !s_FPS.visible;
         }
      }
      
      public static function changeServer() : void
      {
         if(staticCFG.debugMode == 0)
         {
            return;
         }
         if(m_changeServerPanel == null)
         {
            m_changeServerPanel = new PanelChangeServer();
            m_changeServerPanel.setActualSize(250,350);
            m_changeServerPanel.move(160,0);
         }
         if(m_changeServerPanel.isPopUp == false)
         {
            PopUpControl.addPopUp(m_changeServerPanel);
         }
      }
      
      public static function updateAIdata(param1:Object) : void
      {
         if(s_position == null)
         {
            return;
         }
         s_position.updateAIdata(param1);
      }
   }
}

