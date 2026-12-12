package control.load.msg
{
   import Loading.LoadingConf;
   import flash.display.Sprite;
   
   public class ProxyMsgMiniGame extends AbsProxyMsg
   {
      
      private var m_content:Sprite;
      
      public function ProxyMsgMiniGame()
      {
         super();
         m_resourceType = AbsProxyMsg.RESOURCE_TYPE_MINIGAME;
         m_timeoutTime = 60000;
      }
      
      override public function complete(param1:Object) : Boolean
      {
         if(Boolean(param1))
         {
            this.m_content = param1.content as Sprite;
         }
         var _loc2_:Class = param1.content["getClassByName"]("Bej3Preloader");
         LoadingConf.g_resManager.putRes("miniGame",_loc2_);
         if(this.m_content == null)
         {
            throw Error("repeat");
         }
         return super.complete(param1);
      }
      
      public function getContent() : Sprite
      {
         return this.m_content;
      }
   }
}

