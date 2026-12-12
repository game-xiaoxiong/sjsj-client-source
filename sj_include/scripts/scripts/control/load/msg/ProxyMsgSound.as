package control.load.msg
{
   import cfg.Global;
   import flash.media.Sound;
   
   public class ProxyMsgSound extends AbsProxyMsg
   {
      
      public function ProxyMsgSound()
      {
         super();
         m_resourceType = AbsProxyMsg.RESOURCE_TYPE_SOUND;
         isTimeoutReload = true;
         m_timeoutTime = 60000;
      }
      
      override public function complete(param1:Object) : Boolean
      {
         Global.g_ResourcesManager.putSound(m_param,param1 as Sound);
         return super.complete(param1);
      }
   }
}

