package cfg
{
   import control.AbsSceneManager;
   import control.ICatchCat;
   import control.ICatchItem;
   import control.IQuickKeyControl;
   import control.IShopControl;
   import control.ISpecialRewardControl;
   import control.ISportsAnnounceControl;
   import control.load.IResourceHolder;
   import control.render.IRenderContainerControl;
   import flash.display.Stage;
   import flash.events.EventDispatcher;
   import ui.prompt.IPromptControl;
   
   public class Global
   {
      
      public static var g_ResourcesManager:IResourceHolder;
      
      public static var g_NetEvents:EventDispatcher;
      
      public static var g_LocalEvents:EventDispatcher;
      
      public static var g_SceneManager:AbsSceneManager;
      
      public static var g_RenderContainerControl:IRenderContainerControl;
      
      public static var g_Stage:Stage;
      
      public static var m_NetEventManager:Object;
      
      public static var m_LocalEventManager:Object;
      
      public static var g_CatchCatModule:ICatchCat;
      
      public static var g_CatchItemModule:ICatchItem;
      
      public static var g_QuickKeyControl:IQuickKeyControl;
      
      public static var g_ShopControl:IShopControl;
      
      public static var g_SpecialRewardControl:ISpecialRewardControl;
      
      public static var g_sportsAnnounceControl:ISportsAnnounceControl;
      
      public static var g_promptControl:IPromptControl;
      
      public static var g_commandModule:ICommandModule;
      
      public static var g_sceneMonsterCount:int = 0;
      
      public static var g_hasMoveMeByTween:Boolean = false;
      
      public function Global()
      {
         super();
      }
   }
}

