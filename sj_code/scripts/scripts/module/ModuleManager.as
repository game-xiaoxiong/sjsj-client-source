package module
{
   import cfg.Global;
   import control.load.IProxyMsg;
   import control.load.IResetResourceWithProgress;
   import control.load.msg.ProxyMsgModule;
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   import flash.utils.getQualifiedClassName;
   
   public class ModuleManager extends EventDispatcher implements IResetResourceWithProgress
   {
      
      private static var m_instance:ModuleManager;
      
      public static const FROM_DONT_CARE:int = 0;
      
      public static const FROM_MISSION:int = 1;
      
      private var m_module:Dictionary;
      
      private var m_loadingList:Dictionary;
      
      private var m_currModule:AbsModule;
      
      public function ModuleManager()
      {
         super();
         if(Boolean(m_instance))
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : ModuleManager
      {
         if(!m_instance)
         {
            m_instance = new ModuleManager();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         this.m_module = new Dictionary();
         this.m_loadingList = new Dictionary();
      }
      
      public function getModule(param1:*) : IModule
      {
         var _loc2_:String = null;
         if(!(param1 is String))
         {
            _loc2_ = getQualifiedClassName(param1);
         }
         else
         {
            _loc2_ = param1;
         }
         return this.m_module[_loc2_];
      }
      
      public function loadModule(param1:String) : void
      {
         this.m_currModule = this.m_module[param1];
         if(!this.m_currModule && this.m_loadingList[param1] == null)
         {
            this.m_loadingList[param1] = true;
            Global.g_ResourcesManager.loadingModule(param1,this);
         }
      }
      
      public function openPanel(param1:String, param2:int = 0) : void
      {
         this.m_currModule = this.m_module[param1];
         if(Boolean(this.m_currModule))
         {
            this.m_currModule.openPanel();
         }
         else
         {
            Global.g_ResourcesManager.loadingModule(param1,this);
         }
      }
      
      public function isOpen(param1:String) : Boolean
      {
         this.m_currModule = this.m_module[param1];
         if(!this.m_currModule)
         {
            if(Boolean(this.m_loadingList[param1]))
            {
               return true;
            }
            return false;
         }
         return this.m_currModule.isOpen();
      }
      
      public function openOrClosePanel(param1:String) : void
      {
         this.m_currModule = this.m_module[param1];
         if(Boolean(this.m_currModule))
         {
            this.m_currModule.openOrClosePanel();
         }
         else
         {
            Global.g_ResourcesManager.loadingModule(param1,this);
         }
      }
      
      public function closePanel(param1:String) : void
      {
         this.m_currModule = this.m_module[param1];
         if(Boolean(this.m_currModule))
         {
            this.m_currModule.closePanel();
         }
      }
      
      public function pushModule(param1:*, param2:IModule) : Boolean
      {
         var _loc3_:String = null;
         if(!(param1 is String))
         {
            _loc3_ = getQualifiedClassName(param1);
         }
         else
         {
            _loc3_ = param1;
         }
         if(Boolean(this.m_module[_loc3_]))
         {
            return false;
         }
         this.m_module[_loc3_] = param2;
         return true;
      }
      
      public function onProgress(param1:Number) : void
      {
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         var _loc2_:ProxyMsgModule = param1 as ProxyMsgModule;
         this.m_currModule = _loc2_.getContent() as AbsModule;
         if(this.pushModule(_loc2_.name,this.m_currModule))
         {
            this.m_currModule.init();
         }
      }
   }
}

