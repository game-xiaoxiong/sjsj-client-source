package control.load.msg
{
   import cfg.Global;
   
   public class ProxyMsgLocalResource extends AbsProxyMsg
   {
      
      public function ProxyMsgLocalResource()
      {
         super();
         m_resourceType = AbsProxyMsg.RESOURCE_LOCAL_SOUND;
         m_timeoutTime = 60000;
      }
      
      override public function complete(param1:Object) : Boolean
      {
         Global.g_ResourcesManager.putLocalResource(m_param,param1);
         return super.complete(param1);
      }
   }
}

