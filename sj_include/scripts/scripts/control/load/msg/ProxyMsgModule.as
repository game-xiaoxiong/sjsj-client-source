package control.load.msg
{
   import module.IModule;
   
   public class ProxyMsgModule extends AbsProxyMsg
   {
      
      private var m_module:IModule;
      
      public function ProxyMsgModule()
      {
         super();
         m_resourceType = AbsProxyMsg.RESOURCE_TYPE_MODULE;
         m_timeoutTime = 60000;
      }
      
      override public function complete(param1:Object) : Boolean
      {
         if(Boolean(param1))
         {
            this.m_module = param1.content as IModule;
         }
         if(this.m_module == null)
         {
            throw Error("repeat");
         }
         return super.complete(param1);
      }
      
      public function getContent() : IModule
      {
         return this.m_module;
      }
   }
}

