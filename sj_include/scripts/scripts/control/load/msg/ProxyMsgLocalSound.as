package control.load.msg
{
   import cfg.Global;
   
   public class ProxyMsgLocalSound extends AbsProxyMsg
   {
      
      public function ProxyMsgLocalSound()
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

