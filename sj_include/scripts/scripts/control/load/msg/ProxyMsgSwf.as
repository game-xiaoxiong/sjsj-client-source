package control.load.msg
{
   import Loading.LoadingConf;
   import flash.utils.Dictionary;
   
   public class ProxyMsgSwf extends AbsProxyMsg
   {
      
      public function ProxyMsgSwf()
      {
         super();
         m_resourceType = AbsProxyMsg.RESOURCE_TYPE_SWF;
         m_timeoutTime = 60000;
      }
      
      override public function complete(param1:Object) : Boolean
      {
         var _loc2_:String = null;
         var _loc3_:Dictionary = (param1.content as Object).resourceDic;
         for(_loc2_ in _loc3_)
         {
            LoadingConf.g_resManager.putRes(_loc2_,_loc3_[_loc2_]);
         }
         return super.complete(param1);
      }
   }
}

