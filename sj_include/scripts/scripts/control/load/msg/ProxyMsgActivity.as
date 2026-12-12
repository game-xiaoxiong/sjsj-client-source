package control.load.msg
{
   import cfg.Global;
   
   public class ProxyMsgActivity extends ProxyMsgSwf
   {
      
      public function ProxyMsgActivity()
      {
         super();
         m_resourceType = AbsProxyMsg.RESOURCE_TYPE_ACTIVITY;
      }
      
      override public function complete(param1:Object) : Boolean
      {
         Global.g_ResourcesManager.onSwfLoadingCompleted(m_name);
         return super.complete(param1);
      }
   }
}

